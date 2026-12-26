#!/usr/bin/env python3
"""Regression against the operator's actual noise capture (not bundled).
Run with path to CW_NOISE_TEST.raw and optional CQ_TEST_162654.raw.
S16LE 48 kHz mono. Uses standard library only."""
import argparse
from pathlib import Path
from test_decoder import decode, signal

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("noise",type=Path)
    parser.add_argument("--cw",type=Path,help="known CW sample; compare output with/without noise tail")
    args=parser.parse_args()
    noise=args.noise.read_bytes()
    if len(noise)<48000*2 or len(noise)%2:
        parser.error("Expected uncompressed mono S16LE 48 kHz recording")
    msg="CQ CQ DE OE9SAU K"
    msg_pcm=signal(msg,wpm=24,amp=.22,noise=.006,pitch=600)
    et_pcm=signal("E T E T",wpm=24,amp=.22,noise=.006,pitch=600)
    cases=[
        ("Original noise only",noise,""),
        ("Repeat noise twice",noise*2,""),
        ("Noise before known synthetic CW",noise+msg_pcm,msg),
        ("Noise after known synthetic CW",msg_pcm+noise,msg),
        ("Noise before/after CW, actual E/T afterwards",noise+msg_pcm+noise+et_pcm,msg+" E T E T"),
    ]
    if args.cw:
        raw=args.cw.read_bytes()
        ref=decode(raw,"--bandwidth","100")[0]
        if not ref.strip():
            parser.error("The chosen CW sample did not produce text")
        cases.append(("No extra text after real CW",raw+noise*2,ref))
    errors=0
    for name,pcm,want in cases:
        got,_,elapsed=decode(pcm,"--bandwidth","100")
        print(f"{'PASS' if got==want else 'FAIL'} {name}: {got!r} ({elapsed:.3f}s)")
        if got!=want:
            errors+=1
            print(f"  expected: {want!r}")
    print(f"{len(cases)-errors}/{len(cases)} recorded-noise checks passed")
    return bool(errors)

if __name__=="__main__":
    raise SystemExit(main())
