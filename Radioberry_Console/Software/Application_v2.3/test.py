# Änderungsindex | 14.12.2026 | OE9SAU
# - Simulation für 16 Tasten, schnelle Eingabefolgen, CAT-Timeout
#   und CPU-Verbrauch im Leerlauf ergänzt.
# - CAT-Antwortformate von piHPSDR Rel-2.3 und alle NB-Stufen abgedeckt.

import os, socket, subprocess, time

server = socket.socket()
server.setsockopt(socket.SOL_SOCKET,socket.SO_REUSEADDR,1)
server.bind(('127.0.0.1',19090))
server.listen()
server.settimeout(2)
master, slave = os.openpty()
p = subprocess.Popen(['./rbc_comm',os.ttyname(slave)])

def accept():
    global conn
    conn = server.accept()[0]
    conn.settimeout(2)
    conn.setsockopt(socket.IPPROTO_TCP,socket.TCP_NODELAY,1)

def expect(cmd):
    buf = b''
    while not buf.endswith(b';'):
        c = conn.recv(1)
        assert c, buf
        buf += c
    assert buf.decode() == cmd+';', (buf,cmd)

def check(seq):
    for item in seq.split():
        cmd,sep,val = item.partition('=')
        expect(cmd)
        if sep:
            if cmd == 'ZZFI':
                conn.sendall(b'FA00007100000;ZZ')
                time.sleep(.005)
                conn.sendall(('FI'+val+';').encode())
            else:
                conn.sendall((cmd+val+';').encode())

try:
    accept()
    check('ZZAG=050 ZZAR=-005 RA=4800')
    time.sleep(.05)
    def ticks():
        return sum(map(int,open(f'/proc/{p.pid}/stat').read().split()[13:15]))
    start = ticks()
    time.sleep(1)
    print('Idle CPU ticks in 1s:',ticks()-start)
    os.write(master,b'xxKM')
    time.sleep(.02)
    os.write(master,b'01')
    expect('ZZNN')
    os.write(master,b''.join(('KM%02d\r\n'%i).encode() for i in range(2,17)))
    time.sleep(.05)
    conn.sendall(b'ZZNN0;')
    check('ZZNN1 NB=0 NB1 ZZAC=02 ZZAC03 ZZBU ZZNT=1 ZZNT0 NR=1 NR2 ZZAC=02 ZZAC01 ZZBD ZZVS1 ZZVS0 ZZFI=03 ZZFI02 ZZMD=03 ZZMD04 LK=00 LK11 ZZVS2 ZZFI=03 ZZFI04 ZZMD=03 ZZMD02')
    os.write(master,b'KM02KM02')
    check('NB=1 NB2 NB=2 NB0')
    os.write(master,b'KM04KM08'*500)
    check('ZZBU ZZBD '*500)
    os.write(master,b'KM06KM04')
    expect('NR')
    start = time.monotonic()
    old = conn
    accept()
    expect('ZZBU')
    print('Recovery ms:',round(1000*(time.monotonic()-start)))
    assert old.recv(1)==b''
    os.write(master,b'KM06EARIEALEEBLEECLEEDLEEERI')
    check('NR=2 NR0 ZZAF01 ZZAE01 ZZAG051 ZZAR-004 RA49 ZZRD')
    print('PASS')
finally:
    p.terminate()
    p.wait()
