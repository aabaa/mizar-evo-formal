"""Host transport controls; subprocesses here are OS fixtures, not Mizar runtimes."""
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch

from host.wrapper import (BoundaryError, atomic_write, capture, digest, inspect_wire,
                          json_bytes, observe, read_exact, strict_json, unavailable)


class ByteTransport(unittest.TestCase):
    def test_exact_bytes_and_explicit_dependencies(self):
        with tempfile.TemporaryDirectory() as d:
            root = Path(d)
            data = bytes(range(256)) + b'\xef\xbb\xbf\r\n\x00' + ':: 雪\n'.encode()
            paths = [root / 'source', root / 'dependency']
            for i, p in enumerate(paths):
                p.write_bytes(data + bytes([i]))
            got = capture(paths)
            for p, entry in zip(paths, got['files']):
                self.assertEqual(bytes.fromhex(entry['bytes_hex']), p.read_bytes())
                self.assertEqual(entry['sha256'], digest(p.read_bytes()))
            out = root / 'out'
            atomic_write(out, read_exact(paths[0]))
            self.assertEqual(out.read_bytes(), paths[0].read_bytes())
            self.assertEqual(capture([])['files'], [])
            with self.assertRaises(OSError):
                capture([root / 'missing'])
            with self.assertRaises(BoundaryError):
                capture(paths, len(data))

    def test_atomic_failure_retains_published_bytes(self):
        with tempfile.TemporaryDirectory() as d:
            p = Path(d) / 'result'
            p.write_bytes(b'previous')
            with patch('host.wrapper.os.replace', side_effect=OSError('write failure')):
                with self.assertRaises(OSError):
                    atomic_write(p, b'new')
            self.assertEqual(p.read_bytes(), b'previous')
            self.assertEqual(list(Path(d).iterdir()), [p])
            with self.assertRaises(OSError):
                atomic_write(Path(d) / 'missing' / 'result', b'new')

    def test_observe_binary_roundtrip(self):
        data = bytes(range(256)) * 1000
        command = [sys.executable, '-c', 'import sys; x=sys.stdin.buffer.read(); sys.stdout.buffer.write(x); sys.stderr.buffer.write(bytes([255,0]))']
        r = observe(command, data)
        self.assertEqual(r['observation'], 'completed')
        self.assertEqual(bytes.fromhex(r['stdout_hex']), data)
        self.assertEqual(bytes.fromhex(r['stderr_hex']), b'\xff\0')
        self.assertNotIn('result', r)

    def test_failures_timeout_limits_and_partial_bytes(self):
        cases = [
            ('import sys; sys.stdout.buffer.write(b"partial"); sys.exit(7)', 'failed', {}),
            ('import os,signal; os.kill(os.getpid(),signal.SIGTERM)', 'failed', {}),
            ('import time; print("partial",flush=True); time.sleep(10)', 'incomplete', {'timeout': .15}),
            ('import sys; sys.stdout.buffer.write(b"x"*100000)', 'incomplete', {'limit': 32}),
        ]
        for code, expected, options in cases:
            with self.subTest(code=code):
                r = observe([sys.executable, '-c', code], b'', **options)
                self.assertEqual(r['observation'], expected)
                self.assertNotIn('result', r)
                self.assertLessEqual(len(bytes.fromhex(r['stdout_hex'])) + len(bytes.fromhex(r['stderr_hex'])), options.get('limit', 8*1024*1024))
        early = observe([sys.executable, '-c', 'pass'], b'x' * (1024*1024))
        self.assertEqual(early['observation'], 'failed')
        r = observe(['/nonexistent/host01-tool'], b'')
        self.assertEqual(r['observation'], 'unavailable')
        r = observe([sys.executable, '-c', 'pass'], b'x' * 4, limit=3)
        self.assertEqual(r['observation'], 'incomplete')
        # Exit zero, empty stdout is merely an OS observation, never a semantic return.
        self.assertEqual(observe([sys.executable, '-c', 'pass'], b'')['observation'], 'completed')

    def test_descendant_holding_pipe_times_out(self):
        code = 'import os,time; p=os.fork(); time.sleep(10) if p==0 else None'
        r = observe([sys.executable, '-c', code], b'', timeout=.15)
        self.assertEqual(r['observation'], 'incomplete')

    def test_strict_wire_has_no_usable_codec(self):
        value = dict(wire='tr01/v1', kind='translate', codec='invented/v1', payload_hex='00')
        for kind in ('translate', 'check-translation', 'translation-result', 'check-result'):
            v = {**value, 'kind': kind}
            with self.assertRaisesRegex(BoundaryError, 'no reviewed runtime codec'):
                inspect_wire(json_bytes(v), kind)
        invalid = [b'\xff', b'{', b'{}{}', b'{"wire":"a","wire":"b"}', b'NaN', b'\xef\xbb\xbf{}']
        for data in invalid:
            with self.subTest(data=data), self.assertRaises(BoundaryError):
                strict_json(data)
        for update in ({'payload_hex': '0'}, {'payload_hex': 'FF'}, {'payload_hex': ' 00'},
                       {'codec': 1}, {'wire': 'tr01/v2'}, {'kind': 'check-result'}, {'extra': ''}):
            with self.subTest(update=update), self.assertRaises(BoundaryError):
                inspect_wire(json_bytes({**value, **update}), 'translate')
        with self.assertRaises(BoundaryError):
            inspect_wire(json_bytes({k:v for k,v in value.items() if k != 'codec'}), 'translate')

    def test_parser_free_pair_and_unavailable_routes(self):
        # Deliberately opaque hand fixture bytes, not a fabricated production schema.
        with tempfile.TemporaryDirectory() as d:
            p, r = Path(d) / 'P.hand', Path(d) / 'R.hand'
            p.write_bytes(b'hand P: [p & q]')
            r.write_bytes(b'hand R: [p]')
            inputs = capture([p, r])
            for route in ('translate', 'check-translation', 'production-export'):
                got = unavailable(route, inputs)
                self.assertEqual(got['observation'], 'unavailable')
                self.assertEqual(got['inputs'], inputs)
                self.assertNotIn('result', got)
            result = Path(d) / 'observation'
            cmd = [sys.executable, '-m', 'host.wrapper', 'check-translation', str(p), str(r), '--output', str(result)]
            self.assertEqual(subprocess.run(cmd, capture_output=True).returncode, 2)
            got = json.loads(result.read_bytes())
            self.assertEqual(got['inputs']['files'], inputs['files'])
            self.assertEqual(got['observation'], 'unavailable')


if __name__ == '__main__':
    unittest.main()
