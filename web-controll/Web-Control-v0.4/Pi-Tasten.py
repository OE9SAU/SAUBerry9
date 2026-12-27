"""SAUBerry9 Web Control v0.2, three independent CAT switches."""
from pathlib import Path
import sys
path=Path("src/rigctl.c") if Path("src/rigctl.c").exists() else Path("rigctl.c")
s=path.read_text()
block="""
/* SAUBerry9 Web Control v0.2 F1-F3 */
  if (!strncmp(command,"ZZQ",3) && command[3]>='0' && command[3]<='3') {
    static int keys[3]={0,0,0};
    if (command[3]=='0') {
      if (command[4]!=';') return FALSE;
      snprintf(reply,sizeof(reply),"ZZQ0%d;",keys[0]|(keys[1]<<1)|(keys[2]<<2));
      send_resp(client->fd,reply);
      return TRUE;
    }
    int i=command[3]-'1';
    if (command[4]==';') {
      snprintf(reply,sizeof(reply),"ZZQ%c%d;",command[3],keys[i]);
      send_resp(client->fd,reply);
    } else if ((command[4]=='0'||command[4]=='1') && command[5]==';') {
      keys[i]=command[4]-'0';
    } else return FALSE;
    return TRUE;
  }
/* end SAUBerry9 F1-F3 */
"""
if sys.argv[1:]==["--remove"]:
    if s.count(block)!=1:sys.exit("Patch fehlt oder wurde verändert")
    out=s.replace(block,"")
elif not sys.argv[1:]:
    if any(x in s for x in ("SAUBerry9 Web Control v0.2 F1","ZZQ0","ZZQ1","ZZQ2","ZZQ3")):sys.exit("Patch oder CAT-Kennung bereits vorhanden")
    pos=s.index("  switch (command[2]) {",s.index("gboolean parse_extended_cmd"))
    out=s[:pos]+block+s[pos:]
else:sys.exit("python3 Pi-Tasten.py [--remove]")
path.write_text(out)
print("F1–F3 bearbeitet. piHPSDR neu kompilieren.")
