import io
import unittest
from unittest.mock import Mock
import log_can


class TestLogger(unittest.TestCase):
    def test_capture(self):
        port = Mock(in_waiting=1)
        port.read.side_effect = [b'\r']*3+[b'T12345',b'6782AABB\rt1231FF\r',KeyboardInterrupt()]
        output = io.StringIO()
        with self.assertRaises(KeyboardInterrupt):
            log_can.capture(port,output,10,250000)
        self.assertIn('T,12345678,2,AABB',output.getvalue())
        self.assertIn('t,123,1,FF',output.getvalue())
        self.assertEqual([c.args[0] for c in port.write.call_args_list],
                         [b'C\r',b'S5\r',b'L\r',b'C\r'])

    def test_rh02_silent_only(self):
        port = Mock()
        port.read.side_effect = [b'#\r', b'#\r', b'#1']
        with self.assertRaises(RuntimeError):
            log_can.capture(port, io.StringIO(), 1, 250000, rh02=True)
        self.assertEqual([c.args[0] for c in port.write.call_args_list],
                         [b'C\r', b'MF\r', b'S5\r', b'OS\r', b'C\r'])

    def test_no_active_fallback(self):
        port = Mock()
        port.read.side_effect = [b'\r',b'\r',b'\x07']
        with self.assertRaises(RuntimeError):
            log_can.capture(port,io.StringIO(),1,250000)
        self.assertEqual(port.write.call_args.args[0], b'C\r')
