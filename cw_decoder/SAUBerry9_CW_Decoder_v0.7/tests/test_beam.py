#!/usr/bin/env python3
"""Regression tests of the combined DSP + beam search."""
from test_decoder import decode,signal
def main():
    text="CQ CQ DE OE9SAU OE9SAU PSE K CQ CQ DE OE9SAU 73"
    cases=[(f"{w} WPM",signal(text,wpm=w,pitch=624,noise=.025,interferer=.1),text)
           for w in (12,18,24,30,35,45)]
    cases += [("CW offset 712 Hz",signal(text,wpm=22,pitch=712,noise=.015),text),
              ("silence",signal("",start=1,tail=3),""),
              ("broadband noise",signal("",noise=.02,start=2,tail=5),"")]
    for msg, wpm, pitch in (
        ("CQ CQ DE OE9SAU K",8,600),
        ("CQ CQ DE OE9SAU K",50,600),
        ("GM KLAUS TNX FER QSO MERRY XMAS 73 DE OE9SAU",22,624),
        ("CQ DE HB9CDH/P DF2IC G6PZ PSE K",24,712),
    ):
        cases.append((f"Text {wpm} WPM / {pitch} Hz",signal(msg,wpm=wpm,pitch=pitch,noise=.015),msg))
    errors=0
    for name,pcm,expected in cases:
        got,_,elapsed=decode(pcm,"--beam","--bandwidth","100")
        print(("PASS" if got==expected else "FAIL"), name, repr(got),f"({elapsed:.3f}s)")
        errors+=got!=expected
    print(f"{len(cases)-errors}/{len(cases)} hybrid checks passed")
    return bool(errors)
if __name__=="__main__":
    raise SystemExit(main())
