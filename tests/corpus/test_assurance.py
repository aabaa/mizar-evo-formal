"""#26 reporting controls. No test here executes or accepts a semantic proof."""
import importlib.util
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

spec = importlib.util.spec_from_file_location('test01_runner', Path(__file__).with_name('run.py'))
runner = importlib.util.module_from_spec(spec)
spec.loader.exec_module(runner)


class AssuranceReporting(unittest.TestCase):
    def report(self, status, observations=()):
        report = {'status': status, 'source_observations': list(observations),
                  'proved': True, 'production_comparison': 'Validated'}
        raw = json.dumps(report).encode()
        return runner.assurance_report(report, raw), raw

    def test_success_failure_and_missing_parser_never_promote_assurance(self):
        # Even alleged success fields are not evidence; this path cannot consume them.
        for status in ('completed-with-deferrals', 'failed', 'blocked-parser'):
            with self.subTest(status=status):
                report, raw = self.report(status)
                self.assertEqual(report['test01_sha256'], runner.digest(raw))
                self.assertEqual(report['test01_status'], status)
                self.assertEqual(report['strict_guarantee'], 'blocked')
                self.assertEqual(report['conditional_translation_demonstration'], 'blocked')
                self.assertIsNone(report['validated_pair'])
                self.assertFalse(report['proved'])
                self.assertTrue(all(c['status'] == 'blocked' for c in report['components'].values()))

    def test_observations_keep_identity_and_time_without_semantic_credit(self):
        observation = dict(id='S03', source_sha256='exact-source-digest', seconds=0.25,
                           started_at='2026-12-19T21:00:00+09:00',
                           ended_at='2026-12-19T21:00:00.250000+09:00',
                           observation={'syntax': {'disposition': 'adapted'}})
        report, _ = self.report('completed-with-deferrals', [observation])
        self.assertEqual(report['source_observations'][0]['source_sha256'], observation['source_sha256'])
        self.assertEqual(report['source_observations'][0]['started_at'], observation['started_at'])
        self.assertEqual(report['source_observations'][0]['seconds'], 0.25)
        self.assertEqual(report['components']['source_dependencies_reference']['status'], 'blocked')
        # An absent semantic measurement is never inferred as a zero cost or coverage.
        for measurement in (*report['cost'].values(), *report['coverage'].values()):
            self.assertIsNone(measurement['value'])
            self.assertEqual(measurement['status'], '未計測')
            self.assertTrue(measurement['reason'])

    def test_sidecar_cannot_overwrite_its_observation_report(self):
        with tempfile.TemporaryDirectory() as directory:
            target = Path(directory) / 'observations.json'
            target.write_bytes(b'previous observations')
            result = subprocess.run([sys.executable, str(Path(__file__).with_name('run.py')),
                                     '--report', str(target), '--assurance-report', str(target)],
                                    capture_output=True)
            self.assertEqual(result.returncode, 2)
            self.assertIn(b'must differ', result.stderr)
            self.assertEqual(target.read_bytes(), b'previous observations')


if __name__ == '__main__':
    unittest.main()
