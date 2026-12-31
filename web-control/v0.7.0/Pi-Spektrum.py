"""SAUBerry9 Web Control v0.4. Run in a copy of the piHPSDR source tree."""
from pathlib import Path
import sys
state=r"""
/* SAUBerry9 SB9W04 - one RX1 subscription, renewed via TCP CAT */
static GMutex sb_lock;
static int sb_owner = -1;
static gint64 sb_expiry, sb_due, sb_period;
static struct sockaddr_in sb_target;

static void sb_drop(int fd) {
  g_mutex_lock(&sb_lock);
  if (fd == sb_owner) sb_owner = -1;
  g_mutex_unlock(&sb_lock);
}

static int sb_request(int fd, const char *cmd) {
  struct sockaddr_in dst = {0};
  socklen_t len = sizeof(dst);
  if (getpeername(fd,(struct sockaddr *)&dst,&len) || dst.sin_family != AF_INET) return 0;
  if (!strcmp(cmd,"ZZQ40;")) { sb_drop(fd); return 1; }
  unsigned a,b,c,d,port,fps;
  if (strlen(cmd)!=24 || strncmp(cmd,"ZZQ4",4) || cmd[23]!=';' ||
      strspn(cmd+4,"0123456789")!=19 ||
      sscanf(cmd+4,"%3u%3u%3u%3u%5u%2u",&a,&b,&c,&d,&port,&fps)!=6 ||
      a>255 || b>255 || c>255 || d>255 || port<1024 || port>65535 || fps<1 || fps>30) return 0;
  if (a|b|c|d) {
    if (!(a==10 || (a==172 && b>=16 && b<=31) || (a==192 && b==168)) || d==255) return 0;
    dst.sin_addr.s_addr=htonl((a<<24)|(b<<16)|(c<<8)|d);
  } else {
    unsigned ip=ntohl(dst.sin_addr.s_addr);
    if ((ip>>24)!=10 && (ip>>24)!=127 && (ip>>20)!=0xac1 && (ip>>16)!=0xc0a8) return 0;
  }
  dst.sin_port=htons(port);
  gint64 now=g_get_monotonic_time();
  g_mutex_lock(&sb_lock);
  if (sb_owner!=-1 && sb_owner!=fd && now<sb_expiry) {
    g_mutex_unlock(&sb_lock);
    return 2;
  }
  if (sb_owner!=fd || now>=sb_expiry) sb_due=0;
  sb_target=dst;
  sb_period=(1000000+fps-1)/fps;
  sb_owner=fd;
  sb_expiry=now+5000000;
  g_mutex_unlock(&sb_lock);
  return 1;
}

int sb9_destination(struct sockaddr_in *dst) {
  gint64 now=g_get_monotonic_time();
  g_mutex_lock(&sb_lock);
  int ok=sb_owner!=-1 && now<sb_expiry && now>=sb_due;
  if (ok) { *dst=sb_target; sb_due=now+sb_period; }
  g_mutex_unlock(&sb_lock);
  return ok;
}
"""
command="""
  if (!strncmp(command,"ZZQ4",4)) {
    int status=sb_request(client->fd,command);
    snprintf(reply,sizeof(reply),"ZZQ4%d;",status);
    send_resp(client->fd,reply);
    return TRUE;
  }
"""
stream="""
  /* SB9W04 RX1 */
  if (rx->id == 0 && !radio_is_remote && pan >= 0 && mywidth > 0 &&
      pan + mywidth <= rx->pixels && HzPerPixel > 0) {
    extern int sb9_destination(struct sockaddr_in *);
    static int sb_fd = -1;
    struct sockaddr_in dst;
    if (sb9_destination(&dst)) {
      if (sb_fd < 0) sb_fd = socket(AF_INET, SOCK_DGRAM, 0);
      if (sb_fd >= 0) {
        unsigned char frame[12+768] = {'S','B','9','W'};
        uint32_t first = htonl((uint32_t)min_display);
        uint32_t span = htonl((uint32_t)(mywidth * HzPerPixel + 0.5));
        memcpy(frame+4, &first, 4);
        memcpy(frame+8, &span, 4);
        for (int j=0; j<768; ++j) {
          int start=j*mywidth/768, end=(j+1)*mywidth/768;
          double peak=-200;
          for (int k=start; k<end || k==start; ++k) {
            double db=samples[pan+k]+soffset;
            if (db>peak) peak=db;
          }
          frame[12+j]=(unsigned char)(peak>=55 ? 255 : peak+200.5);
        }
        sendto(sb_fd, frame, sizeof(frame), MSG_DONTWAIT, (struct sockaddr *)&dst, sizeof(dst));
      }
    }
  }
"""

base=Path('src') if Path('src/rigctl.c').exists() else Path('.')
rig,rx=[base/name for name in ('rigctl.c','rx_panadapter.c')]
args=sys.argv[1:]
if args not in ([],['--check'],['--remove']):
    sys.exit('python3 Pi-Spektrum.py [--check | --remove]')
def require(ok,msg):
    if not ok: sys.exit(msg)
def before(s,anchor,block):
    require(s.count(anchor)==1,'Anker fehlt oder mehrdeutig: '+anchor)
    return s.replace(anchor,block+anchor)
for p in (rig,rx):
    require(p.is_file() and not p.is_symlink(),'Quelldatei prüfen: '+str(p))
r,x=rig.read_text(),rx.read_text()
if args==['--remove']:
    for block in (state,command,'sb_drop(client->fd);\n    ','sb_drop(tcp_client[id].fd);\n      '):
        require(r.count(block)==1,'CAT-Patch fehlt oder verändert')
        r=r.replace(block,'')
    require(x.count(stream)==1,'RX-Patch fehlt oder verändert')
    x=x.replace(stream,'')
else:
    require('ZZQ4' not in r and 'sb9_destination' not in r,'CAT-Patch bereits vorhanden')
    if 'SB9W v0.2' in x:
        orig,patched=[rx.with_suffix('.c.v02-'+k) for k in ('original','patched')]
        require(orig.exists() and patched.exists() and patched.read_text()==x,'Alten Patch zuerst mit dem alten Skript entfernen')
        x=orig.read_text()
    require('SB9W' not in x and all(k in x for k in ('min_display','HzPerPixel','soffset','arpa/inet.h','radio_is_remote','mywidth')),'RX-Version prüfen')
    require('arpa/inet.h' in r and 'gboolean parse_extended_cmd' in r,'CAT-Version prüfen')
    r=before(r,'#define MAXDATASIZE ',state)
    pos=r.index('gboolean parse_extended_cmd')
    idx=r.index('  switch (command[2]) {',pos)
    r=r[:idx]+command+r[idx:]
    for fd,indent in [('client->fd','    '),('tcp_client[id].fd','      ')]:
        r=before(r,'close('+fd+');','sb_drop('+fd+');\n'+indent)
    x=before(x,'  samples[pan] = -200.0;',stream)
    if args:
        print('Anker passen. Keine Änderung.')
        sys.exit()
    for p in (rig,rx):
        backup=p.with_suffix('.c.v04-original')
        require(not backup.exists() or backup.read_bytes()==p.read_bytes(),'Abweichende Sicherung: '+str(backup))
    for p in (rig,rx):
        p.with_suffix('.c.v04-original').write_bytes(p.read_bytes())
old=rig.read_bytes(),rx.read_bytes()
try:
    rig.write_text(r)
    rx.write_text(x)
except BaseException:
    rig.write_bytes(old[0])
    rx.write_bytes(old[1])
    raise
print('Änderung abgeschlossen. piHPSDR neu kompilieren.')
