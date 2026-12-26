#!/usr/bin/env python3
"""Deterministic synthetic test signals. No hardware/network required."""
from pathlib import Path
import array
import math
import os
import random
import subprocess
import sys
import time

ROOT=Path(__file__).resolve().parents[1]
TABLE=dict(zip("ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789",
    ".- -... -.-. -.. . ..-. --. .... .. .--- -.- .-.. -- -. --- .--. --.- .-. ... - ..- ...- .-- -..- -.-- --.. ----- .---- ..--- ...-- ....- ..... -.... --... ---.. ----.".split()))
TABLE.update({"/":"-..-.", "?":"..--..", "=":"-...-"})

def signal(text, wpm=22, rate=48000, pitch=600, noise=0, amp=.22, fading=False, jitter=0, seed=7, start=.45, tail=1.5, noise_bw=0, interferer=0, letter_units=3, word_units=7, element_gap_units=1):
    rng=random.Random(seed)
    bits=[]
    def seg(on, units):
        scale=1+rng.uniform(-jitter,jitter) if jitter else 1
        bits.append((on,round(rate*1.2/wpm*units*scale)))
    bits.append((False,int(start*rate)))
    words=text.split()
    for wi,word in enumerate(words):
        for ci,letter in enumerate(word):
            for si,symbol in enumerate(TABLE[letter]):
                seg(True,1 if symbol=="." else 3)
                if si<len(TABLE[letter])-1:seg(False,element_gap_units)
            if ci<len(word)-1:seg(False,letter_units)
        if wi<len(words)-1:seg(False,word_units)
    bits.append((False,int(tail*rate)))
    out=array.array("h")
    phase=0
    delta=2*math.pi*pitch/rate
    t=0
    ramp=max(1,int(rate*.004))
    # Audio bandpass noise, normalized to approximately the requested RMS.
    omega=2*math.pi*600/rate
    alpha=math.sin(omega)/(2*(600/noise_bw)) if noise_bw else 0
    b0=alpha/(1+alpha); b2=-b0
    a1=-2*math.cos(omega)/(1+alpha); a2=(1-alpha)/(1+alpha)
    z1=z2=0.
    noise_scale=1/math.sqrt(max(b0,1e-10)) if noise_bw else 1.
    for on, n in bits:
        for i in range(n):
            key=min(1.,i/ramp,(n-i-1)/ramp) if on else 0
            gain=(.62+.38*math.cos(2*math.pi*.55*t/rate)) if fading else 1.
            x=amp*key*gain*math.sin(phase)
            if noise:
                ns=rng.gauss(0,noise)*noise_scale
                if noise_bw:
                    y=b0*ns+z1
                    z1=-a1*y+z2; z2=b2*ns-a2*y
                    ns=y
                x+=ns
            if interferer:
                x+=interferer*math.sin(2*math.pi*950*t/rate)
            out.append(round(32767*max(-1,min(1,x))))
            phase=(phase+delta)%(2*math.pi)
            t+=1
    if sys.byteorder!="little":out.byteswap()
    return out.tobytes()

def disrupted_signal(text, milliseconds):
    """Short fade in a dash and short extra tone in a spacing.
       Inject only after initial speed acquisition, preserving known text."""
    rate=48000
    unit=round(rate*1.2/24)
    samples=array.array("h")
    samples.frombytes(signal(text,wpm=24,noise=.004))
    if sys.byteorder!="little": samples.byteswap()
    pos=int(.45*rate)
    events=[]
    words=text.split()
    for wi,word in enumerate(words):
        for ci,letter in enumerate(word):
            for si,symbol in enumerate(TABLE[letter]):
                duration=unit*(1 if symbol=="." else 3)
                events.append((True,pos,duration)); pos+=duration
                if si<len(TABLE[letter])-1:
                    events.append((False,pos,unit)); pos+=unit
            if ci<len(word)-1:
                events.append((False,pos,3*unit)); pos+=3*unit
        if wi<len(words)-1:
            events.append((False,pos,7*unit)); pos+=7*unit
    selected=[e for e in events if e[1]>2*rate and e[2]==3*unit]
    count=int(rate*milliseconds/1000)
    for on,pos,duration in selected[::2]:
        start=pos+duration//2-count//2
        for i in range(count):
            if on:
                samples[start+i]=0
            else:
                edge=min(1.,i/96,(count-1-i)/96)
                samples[start+i]=int(7209*math.sin(2*math.pi*600*(start+i)/rate)*edge)
    if sys.byteorder!="little": samples.byteswap()
    return samples.tobytes()

def decode(pcm, *args):
    start=time.monotonic()
    engine=os.environ.get("SAUBERRY9_TEST_ENGINE","--classic")
    search=["--wide"] if os.environ.get("SAUBERRY9_TEST_WIDE","1")=="1" else []
    p=subprocess.run([str(ROOT/"cwdecoder"),engine,*search,*args,"--stats"],
                    input=pcm,capture_output=True,check=True)
    return p.stdout.decode().strip(),p.stderr.decode().splitlines()[-1],time.monotonic()-start

def main():
    msg="CQ CQ DE OE9SAU K"
    cases=[(f"clean {w} WPM",msg,dict(wpm=w),[]) for w in (8,12,20,30,40,50)]
    cases += [
        ("offset +35 Hz",msg,dict(wpm=26,pitch=635),[]),
        ("offset -45 Hz",msg,dict(wpm=24,pitch=555),[]),
        ("wide acquisition 420 Hz",msg,dict(wpm=24,pitch=420,noise=.008),[]),
        ("wide acquisition 773 Hz",msg,dict(wpm=17,pitch=773,noise=.008),["--bandwidth","100"]),
        ("wide acquisition 885 Hz",msg,dict(wpm=32,pitch=885,noise=.008),["--bandwidth","100"]),
        ("wide acquisition fast CW 773 Hz",msg,dict(wpm=50,pitch=773,noise=.008),[]),
        ("weak 773 Hz with noise",msg,dict(wpm=24,pitch=773,amp=.04,noise=.025),[]),
        ("manual 773 Hz",msg,dict(wpm=20,pitch=773),["--pitch","773","--afc-range","0"]),
        ("slow hand-key extended intra-element gaps",msg,dict(wpm=24,pitch=773,element_gap_units=1.5,letter_units=3.5,word_units=7.5,noise=.006),["--bandwidth","100"]),
        ("automatic gate fixed-pitch noise only","",dict(wpm=20,noise=.02,noise_bw=300,start=2,tail=5),["--pitch","600"]),
        ("weak CW + AWGN",msg,dict(wpm=24,amp=.04,noise=.025),[]),
        ("QSB, AWGN, timing variation",msg,dict(wpm=23,amp=.18,noise=.02,fading=True,jitter=.08),[]),
        ("band-limited noise",msg,dict(wpm=24,amp=.16,noise=.014,noise_bw=300),[]),
        ("adjacent steady tone",msg,dict(wpm=24,amp=.11,interferer=.16,noise=.012),[]),
        ("band-limited noise only","",dict(wpm=20,noise=.02,noise_bw=300,start=2,tail=5),[]),
        ("22050 Hz capture",msg,dict(wpm=25,rate=22050),["--rate","22050"]),
        ("fixed 20 WPM",msg,dict(wpm=20),["--wpm","20"]),
        ("fixed pitch",msg,dict(wpm=24,pitch=625),["--pitch","625","--afc-range","0"]),
        ("compressed character/word spacing",msg,dict(wpm=24,letter_units=1.75,word_units=4.5,noise=.006),[]),
        ("very tight 1.5 dit letters",msg,dict(wpm=24,letter_units=1.5,word_units=4.6,noise=.006),[]),
        ("irregular tight Christmas greeting","MERRY XMAS ES HNY 73 DE OE9SAU",dict(wpm=24,letter_units=1.6,word_units=4.6,noise=.006,jitter=.08),[]),
        ("tight repeated callsign","CQ CQ DE LZ2PP LZ2PP K",dict(wpm=24,letter_units=1.55,word_units=4.6,noise=.006,jitter=.08),["--bandwidth","100"]),
        ("fast tight spacing",msg,dict(wpm=35,letter_units=1.55,word_units=4.6,noise=.006,jitter=.07),["--bandwidth","100"]),
        ("irregular hand-key timing","MERRY XMAS ES HNY 73 DE OE9SAU", dict(wpm=26,letter_units=1.8,word_units=5.0,noise=.012,jitter=.12),[]),
        ("short message","73",dict(wpm=20),[]),
        ("silence","",dict(wpm=20,start=1,tail=3),[]),
        ("noise only","",dict(wpm=20,noise=.02,start=2,tail=5),[]),
    ]
    failed=0
    for name,want,kwargs,opts in cases:
        got,diag,elapsed=decode(signal(want,**kwargs),*opts)
        ok=got==want
        failed+=not ok
        print(f"{'PASS' if ok else 'FAIL'} {name}: {got!r} ({elapsed:.3f}s)",flush=True)
        if not ok: print("   expected:",want, " | ",diag,flush=True)
    # Simulate the pitch change between two stations without a 3-s reset.
    pcm=signal("CQ DE OE9SAU",wpm=24,pitch=624,tail=.32) + signal("CFM TNX QTH",wpm=24,pitch=609,start=.18,letter_units=1.75,word_units=4.5)
    got,diag,elapsed=decode(pcm,"--bandwidth","100","--snr-db","13")
    wanted="CQ DE OE9SAU CFM TNX QTH"
    import re
    tone=float(re.search(r"TONE=([0-9.]+)Hz",diag).group(1))
    ok=got==wanted and abs(tone-609)<5
    failed+=not ok
    print(f"{'PASS' if ok else 'FAIL'} two stations / AFC: {got!r} (tone {tone:.1f} Hz)",flush=True)
    pcm=signal("CQ CQ SP6JOE",wpm=17,pitch=773,tail=.5)+signal("CQ DE OE9SAU K",wpm=25,pitch=571,start=.3,noise=.008)
    got,diag,elapsed=decode(pcm,"--bandwidth","100")
    wanted="CQ CQ SP6JOE CQ DE OE9SAU K"
    tone=float(re.search(r"TONE=([0-9.]+)Hz",diag).group(1))
    ok=got==wanted and abs(tone-571)<5
    failed+=not ok
    print(f"{'PASS' if ok else 'FAIL'} wide retune 773 -> 571 Hz: {got!r} (tone {tone:.1f} Hz)",flush=True)
    # True short characters after a long quiet interval must survive squelch.
    pcm=signal("CQ CQ",wpm=24,noise=.006,pitch=600,tail=.3)+signal("",wpm=24,noise=.02,noise_bw=300,start=2,tail=3)+signal("E T E T",wpm=24,noise=.006,pitch=600)
    got,diag,elapsed=decode(pcm,"--bandwidth","100")
    wanted="CQ CQ E T E T"
    ok=got==wanted
    failed+=not ok
    print(f"{'PASS' if ok else 'FAIL'} real E/T after noise pause: {got!r}",flush=True)
    raw_words="BKDE DL7QU 73ESGL CFMTNX OE9SAU HB9CDH/P CQ QTH UNKNOWN"
    wanted="BK DE DL7QU 73 ES GL CFM TNX OE9SAU HB9CDH/P CQ QTH UNKNOWN"
    pcm=signal(raw_words,wpm=24)
    raw,_,_=decode(pcm)
    formatted,_,_=decode(pcm,"--words")
    ok=raw==raw_words and formatted==wanted and raw.replace(" ","")==formatted.replace(" ","")
    failed+=not ok
    print(f"{'PASS' if ok else 'FAIL'} safe abbreviation spacing: {formatted!r}",flush=True)
    for ms in (12,16):
        got,diag,elapsed=decode(disrupted_signal(msg,ms),"--bandwidth","100")
        ok=got==msg
        failed+=not ok
        print(f"{'PASS' if ok else 'FAIL'} {ms} ms dropouts/false marks: {got!r}",flush=True)
    total=len(cases)+6
    print(f"{total-failed}/{total} cases passed",flush=True)
    return bool(failed)

if __name__=="__main__":sys.exit(main())
