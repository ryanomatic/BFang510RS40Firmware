import tempfile
import unittest
from pathlib import Path

from compare_rides import compare, HEADER


class Comparison(unittest.TestCase):
    def setUp(self):
        root = tempfile.TemporaryDirectory()
        self.addCleanup(root.cleanup)
        self.path = Path(root.name) / 'ride.csv'
        self.path.with_suffix('.json').write_text('{"firmware":"Alpha"}')

    def rows(self, extra, label=None):
        self.path.write_text('elapsed_ns,event,type,id_hex,dlc,payload_hex,x,y,z\n'
                             '0,START,,,,,,,\n1,CAN,T,02F83206,4,0B000000,,,\n'
                             '2,CAN,T,02F83201,8,6400FA002C130000,,,\n' + extra)
        return [dict(zip(HEADER, row)) for row in compare(self.path, label)]

    def test_units_and_label(self):
        r, = self.rows('3,CAN,T,02F83200,8,00000000EE020000,,,\n4,END,,,,,3,0,0\n')
        self.assertEqual((r['firmware'],r['quality'],r['mode']), ('Alpha','clean','1'))
        self.assertEqual((r['mean_A'],r['min_V'],r['peak_kmh'],r['peak_raw']), (2.5,49.08,1,750))

    def test_stale_and_partial(self):
        a,b = self.rows('500000000,CAN,T,02F83201,8,000000002C130000,,,\n','Beta')
        self.assertEqual((a['firmware'],b['mode'],b['quality']), ('Beta','unknown','partial'))
