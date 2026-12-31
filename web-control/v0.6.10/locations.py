"""Public RBN node grids and selected HamQTH profile, cached locally."""
import json,re,time,threading
from urllib.error import HTTPError
from urllib.request import Request,urlopen

NODES='https://www.reversebeacon.net/cont_includes/status.php?t=skt'
GRID=r'[A-R]{2}[0-9]{2}(?:[A-X]{2})?'
CALL=r'[A-Z0-9]{3,18}'

def download(url):
    with urlopen(Request(url,headers={'User-Agent':'SAUBerry9/0.6.10'}),timeout=8) as response:
        return response.read(4000000).decode('utf8','replace')

def nodes(html):
    result={}
    for row in re.split(r'<tr\b',html,flags=re.I):
        cells=re.findall(r'<td\b[^>]*>(.*?)</td>',row,re.S|re.I)
        if len(cells)<3:continue
        call,grid=[re.sub('<[^>]*>','',cells[i]).strip().upper() for i in (0,2)]
        if re.fullmatch(r'[A-Z0-9/.-]{3,18}',call) and re.fullmatch(GRID,grid):
            result.setdefault(call,grid)
    return result

def profile(html,call):
    desc=re.search(r'<meta\b[^>]*\bcontent="Amateur radio station '+re.escape(call)+r'\s([^"]*)"',html,re.I)
    if not desc:return ''
    explicit=re.search(r'\bLocator\s*:?\s*('+GRID+r')\b',desc[1],re.I)
    if explicit:return explicit[1].upper()
    for part in desc[1].split(',')[1:]:
        value=part.strip().rstrip('.').upper()
        if re.fullmatch(GRID,value):return value
    return ''

class Locations:
    def __init__(self,path):
        self.path=path
        self.lock=threading.Lock()
        self.busy=False
        self.message=''
        self.retry={}
        try:
            self.data=json.loads(path.read_text(encoding='utf8'))
            for k in ('nodes','profiles'):
                if not isinstance(self.data[k],dict):raise ValueError
            if self.data.get('parser')!=2:
                self.data['profiles']={k:v for k,v in self.data['profiles'].items()
                                       if isinstance(v,list) and len(v)==2 and v[1]}
        except (ValueError,TypeError,KeyError,OSError):
            self.data=dict(nodes={},profiles={},updated=0)
        self.data["parser"]=2

    def lookup(self,rows,cfg,active,show_all=False):
        manual=dict(line.split() for line in cfg['grids'].splitlines() if line.strip())
        if cfg['home'] and cfg['call']:manual[cfg['call']]=cfg['home']
        call=cfg['watch'] or cfg['call']
        if call in manual or not re.fullmatch(CALL,call):call=''
        with self.lock:
            now=time.time()
            data=self.data
            if active and cfg['online']=='yes' and not self.busy:
                refresh=now-data.get('updated',0)>86400 and now>self.retry.get('nodes',0)
                candidates=[call]
                if show_all:
                    candidates.extend(row['call'] for row in rows)
                pending=[c for c in dict.fromkeys(candidates)
                         if c not in manual and re.fullmatch(CALL,c)
                         and now-data['profiles'].get(c,[0])[0]>604800
                         and now>self.retry.get(c,0)]
                query=bool(pending) and now>self.retry.get('profile',0)
                if query:call=pending[0]
                if refresh or query:
                    self.busy=True
                    threading.Thread(target=self.update,args=(refresh,call if query else ''),daemon=True).start()
            for row in rows:
                tx,rx=row['call'],row['station']
                row['txGrid']=manual.get(tx) or data['profiles'].get(tx,[0,''])[1]
                row['rxGrid']=manual.get(rx) or data['nodes'].get(rx,'')
            if not active or cfg['online']!='yes':return ''
            if self.busy:return 'Standorte werden geladen …'
            if self.message:return self.message
            selected=cfg['watch'] or cfg['call']
            cached=data['profiles'].get(selected)
            if selected not in manual and cached and not cached[1]:
                return selected+' · Locator unbekannt'
            return ''

    def update(self,refresh,call):
        errors=[]
        try:
            if refresh:
                try:
                    result=nodes(download(NODES))
                    if not result:raise ValueError
                    with self.lock:
                        self.data.update(nodes=result,updated=time.time())
                except (OSError,ValueError):
                    self.retry['nodes']=time.time()+900
                    errors.append('RBN-Liste nicht verfügbar')
            if call:
                try:
                    try:
                        grid=profile(download('https://www.hamqth.com/'+call),call)
                    except HTTPError as exc:
                        if exc.code!=404:raise
                        grid=''
                    with self.lock:
                        self.data['profiles'][call]=[time.time()-(0 if grid else 518400),grid]
                except (OSError,ValueError):
                    errors.append('HamQTH nicht erreichbar · '+call)
                    self.retry[call]=time.time()+900
                self.retry['profile']=time.time()+(60 if self.retry.get(call,0)>time.time() else 2)
            temp=self.path.with_suffix('.tmp')
            temp.write_text(json.dumps(self.data),encoding='utf8')
            temp.replace(self.path)
        except OSError:
            errors.append('Cache nicht gespeichert')
        finally:
            with self.lock:
                self.message=' · '.join(errors)
                self.busy=False
