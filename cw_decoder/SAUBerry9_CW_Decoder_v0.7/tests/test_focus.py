#!/usr/bin/env python3
"""Focused receiver tests, no hardware or network required."""
import array, itertools, math, os, sys
os.environ["SAUBERRY9_TEST_WIDE"]="0"
from test_decoder import signal,decode

def main():
    msg="CQ CQ DE DL4YHF DL4YHF PSE K"
    cases=[(f"{w} WPM, {f} Hz",signal(msg,wpm=w,pitch=f,noise=.015),msg)
           for w in (8,12,20,30,40,50) for f in (600,624)]
    cases += [(f"edge {f} Hz",signal(msg,wpm=22,pitch=f,noise=.006),msg)
              for f in (540,660)]
    cases += [(f"off target {f} Hz",signal(msg,wpm=22,pitch=f,noise=.006),"")
              for f in (475,500,700,712,850,950)]
    a="CQ CQ DE OE9SAU K"; b="CQ CQ DE DL4YHF K"
    cases += [(f"retune with {delay} s gap",signal(a,pitch=550,tail=delay,noise=.006)+
               signal(b,pitch=655,wpm=30,noise=.006),a+" "+b)
              for delay in (.4,1.8,2.2)]
    for duration in (.5,1.2,3.):
        rate=48000; n=int(rate*duration)
        sweep=array.array("h",(int(.3*32767*math.sin(2*math.pi*(450*i/rate+0.5*350*(i/rate)**2/duration))) for i in range(n)))
        if sys.byteorder!="little": sweep.byteswap()
        cases.append((f"unkeyed tuning sweep {duration}s",bytes(rate)+sweep.tobytes()+bytes(4*rate),""))
    errors=0
    for name,pcm,want in cases:
        got,_,elapsed=decode(pcm,"--beam","--bandwidth","100")
        correct=got==want
        print("PASS" if correct else "FAIL",name,repr(got),f"({elapsed:.3f}s)",flush=True)
        errors+=not correct
    # Strong adjoining keyed station, deliberately outside the focus window.
    # Require correct target callsigns, no competing callsign; not exact text.
    a=array.array("h"); a.frombytes(signal(msg,wpm=22,pitch=600,amp=.22,noise=.006))
    b=array.array("h"); b.frombytes(signal("CQ CQ DE G6PZ G6PZ PSE K",wpm=24,pitch=800,amp=.35,noise=0))
    if sys.byteorder!="little": a.byteswap(); b.byteswap()
    pcm=array.array("h",(max(-32768,min(32767,i+j)) for i,j in itertools.zip_longest(a,b,fillvalue=0)))
    if sys.byteorder!="little": pcm.byteswap()
    got,_,elapsed=decode(pcm.tobytes(),"--beam","--bandwidth","100")
    correct=got.count("DL4YHF")==2 and "G6PZ" not in got
    print("PASS" if correct else "FAIL","target identification with strong adjacent station",repr(got),flush=True)
    errors+=not correct
    print(f"{len(cases)+1-errors}/{len(cases)+1} focused checks passed")
    return bool(errors)
if __name__=="__main__":
    raise SystemExit(main())
