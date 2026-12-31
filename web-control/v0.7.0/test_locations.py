import tempfile,time,unittest
from unittest.mock import patch
from pathlib import Path
from locations import Locations,NODES

class TestLocations(unittest.TestCase):
    def test_offline_restart(self):
        with tempfile.TemporaryDirectory() as d:
            path=Path(d)/'cache.json'
            cfg=dict(call='OE9SAU',watch='IK5WOB',home='JN47',online='yes',grids='')
            geo=Locations(path)
            def source(url):
                if url==NODES:return '<tr><td>HG8A</td><td></td><td>JN96RK</td></tr>'
                return '<meta content="Amateur radio station IK5WOB – Locator JN53GQ.">'
            with patch('locations.download',side_effect=source) as mock:
                geo.lookup([],cfg,True)
                for _ in range(100):
                    if not geo.busy:break
                    time.sleep(.01)
                geo=Locations(path)
                rows=[dict(call=call,station='HG8A') for call in ('IK5WOB','OE9SAU','UNKNOWN')]
                geo.lookup(rows,dict(cfg,online='no'),True)
                self.assertEqual(mock.call_count,2)
                self.assertEqual([r['txGrid'] for r in rows],['JN53GQ','JN47',''])
                self.assertEqual(rows[0]['rxGrid'],'JN96RK')

    def test_all_spots(self):
        with tempfile.TemporaryDirectory() as d:
            geo=Locations(Path(d)/'cache.json')
            geo.data.update(nodes={'HG8A':'JN96RK'},updated=time.time())
            cfg=dict(call='OE9SAU',watch='',home='JN47',online='yes',grids='')
            rows=[dict(call=c,station='HG8A') for c in ('IK5WOB','IK5WOB','DL1ABC')]
            def source(url):
                return '<meta content="Amateur radio station '+url.split('/')[-1]+' – Locator JN53GQ.">'
            with patch('locations.download',side_effect=source) as mock:
                geo.lookup(rows,cfg,True)
                mock.assert_not_called()
                for _ in range(3):
                    geo.retry.clear()
                    geo.lookup(rows,cfg,True,True)
                    for _ in range(100):
                        if not geo.busy:break
                        time.sleep(.01)
                self.assertEqual(mock.call_count,2)
                self.assertTrue(all(r['txGrid'] and r['rxGrid'] for r in rows))

    def test_description_formats(self):
        from locations import profile
        for desc,expected in [('Martin, JN47TF, Austria.','JN47TF'),
                              ('Martin, Austria. Locator JN47tf.','JN47TF'),
                              ('Martin, Austria.','')]:
            page=f'<meta name="description" content="Amateur radio station OE9SAU – {desc}">'
            self.assertEqual(profile(page,'OE9SAU'),expected)
            self.assertEqual(profile(page,'OE9XYZ'),'')

    def test_migration(self):
        with tempfile.TemporaryDirectory() as d:
            path=Path(d)/'cache.json'
            path.write_text('{"nodes":{},"profiles":{"OE9SAU":[1,""],"IK5WOB":[2,"JN53GQ"]}}')
            self.assertEqual(Locations(path).data['profiles'],{'IK5WOB':[2,'JN53GQ']})
