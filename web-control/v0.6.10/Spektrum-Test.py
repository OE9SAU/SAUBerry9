"""SAUBerry9 v0.6.0. UDP test without CAT or radio commands."""
import sys, ipaddress, time, socket, struct, random, math, threading, webbrowser
from pathlib import Path

def local(value):
    ip=ipaddress.IPv4Address(value)
    if not any(ip in ipaddress.ip_network(n) for n in ('192.168.0.0/16','10.0.0.0/8','172.16.0.0/12','127.0.0.0/8')):
        raise ValueError('Private IPv4-Adresse verwenden')
    return str(ip)

def send(ip):
    with socket.socket(socket.AF_INET,socket.SOCK_DGRAM) as sock:
        print('UDP-Testdaten an',ip,'Port 19091. Ende mit Strg+C.',flush=True)
        while True:
            start=time.monotonic()
            bins=bytearray(random.randrange(65,84) for _ in range(768))
            for pos in (110,384,655,int(384+220*math.sin(start*1.35))):
                for dx in range(-10,11):
                    bins[pos+dx]=max(bins[pos+dx],int(74+78/(1+(dx/2)**2)))
            sock.sendto(struct.pack('!4sII',b'SB9W',14036000,48000)+bins,(ip,19091))
            time.sleep(max(0,1/15-time.monotonic()+start))

def run(ip):
    import bridge
    from http.server import ThreadingHTTPServer
    bridge.spectrum.start(ip)
    if bridge.spectrum.error:raise SystemExit('UDP 19091: '+bridge.spectrum.error+' – Web Control zuerst beenden.')
    loop=ip=='127.0.0.1'
    if loop:threading.Thread(target=send,args=(ip,),daemon=True).start()
    html=Path(__file__).with_name('SAUBerry9.html').read_text(encoding='utf-8')
    js=html[html.index('const historyCanvas='):html.index('function catDisplay()')]
    js=js[:js.index('zoom.onchange=')]+js[js.index('setInterval(async()=>',js.index('function levelRange()')):]
    js=html[html.index('function waterColor('):html.index("$('peak').onchange")]+js
    js=js.replace('frame=x;',  'frames++;frame=x;')
    title='Lokaler Test · künstliche Signale' if loop else 'Netzwerktest · Quelle '+ip
    page="""<!doctype html><html lang="de"><meta charset="utf-8"><title>SAUBerry9 UDP-Test</title>
<style>body{background:#0b1420;color:#e8f1fe;font:16px system-ui;margin:6vh auto;width:min(94vw,1150px)}canvas{width:100%;border:1px solid #48596d;border-radius:10px}p{color:#abc0d6}h2{color:#72ebca}</style>
<h1>SAUBerry9 · Spektrumtest v0.6.0</h1><p>"""+title+""" · UDP 19091 · Ohne CAT und Audio</p>
<h2 id="info">Warte auf Daten …</h2><canvas width="1748" height="800"></canvas>
<p>Skala in kHz · 768 Messpunkte · 780 Byte pro Paket</p>
<script>let live=true,reading=false,udpError='',frame=null,last=0,frames=0,f=14060000
const e=null,rx={udp:19091},session=1,ready=true,peaks=null
const testControls={zoom:{value:1},autoCenter:{checked:true},autoLevel:{checked:true},wfSpeed:{value:15},peak:{checked:false}}
const $=id=>testControls[id]||{},drawSpots=()=>{}
const clamp=(v,m)=>Math.max(0,Math.min(v,m))
"""+js+"""
const c=document.querySelector('canvas').getContext('2d')
c.scale(2,2)
setInterval(()=>{
 if(frame)f=frame.low+frame.width/2
 spectrumPlot(c,0,400)
},65)
let then=performance.now()
setInterval(()=>{
 const now=performance.now()
 document.querySelector('#info').textContent=frame&&now-last<1200?
 'Empfang aktiv · '+Math.round(frames*1000/(now-then))+' Bilder/s · '+frame.width/1000+' kHz':
 (udpError||'Kein UDP-Signal')
 frames=0;then=now
},1000)</script></html>"""
    class Handler(bridge.Handler):
        def do_POST(self):self.send_error(405)
        def do_GET(self):
            if self.path=='/' and self.headers.get('Host')==bridge.host:
                return self.reply(page.encode(),'text/html; charset=utf-8')
            super().do_GET()
    with ThreadingHTTPServer(('127.0.0.1',0),Handler) as server:
        bridge.host='127.0.0.1:'+str(server.server_port)
        url='http://'+bridge.host
        print(url,flush=True)
        webbrowser.open(url)
        server.serve_forever()

if __name__=='__main__':
    try:
        if len(sys.argv)==2: send(local(sys.argv[1]))
        else:
            ip=input('Lokaler Test: Enter drücken. Für Netzwerktest Pi-IP eingeben: ').strip()
            run(local(ip or '127.0.0.1'))
    except KeyboardInterrupt:pass
