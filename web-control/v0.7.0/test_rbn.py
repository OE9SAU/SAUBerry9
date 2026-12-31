import unittest
from dxcluster import parse,skimmer_report

class Reports(unittest.TestCase):
    def test_self(self):
        for call,station,comment,snr in [
            ('OE9SAU','T1-#','CW 18 dB 24 WPM CQ 1422Z',18),
            ('OE9SAU','T2-#','FT8 -14 dB 1421Z',-14),
            ('OE9SAU','T2-#','RTTY 0 dB 1421Z',0),
            ('OE9SAU/P','T1-#','CW 15 dB',None),
            ('OE9XYZ','T1-#','CW 15 dB OE9SAU',None),
            ('OE9SAU','T1','CW 15 dB',15),
            ('OE9SAU','T1-#','CW 23 WPM',None)]:
            line=f'DX de {station}: 14060.0 {call} {comment}'
            report=skimmer_report(parse(line),line,'OE9SAU')
            self.assertEqual(report and report['snr'],snr)
if __name__=='__main__':unittest.main()
