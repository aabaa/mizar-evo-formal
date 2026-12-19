"""#26 reporting controls. No test here executes or accepts a semantic proof."""
import importlib.util
from contextlib import redirect_stderr
import hashlib
import io
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch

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
        for alias in ('same-path', 'symlink', 'hardlink', 'dangling-symlink'):
            with self.subTest(alias=alias), tempfile.TemporaryDirectory() as directory:
                target = Path(directory) / 'observations.json'
                sidecar = Path(directory) / 'assurance.json'
                previous = b'previous observations'
                if alias != 'dangling-symlink':
                    target.write_bytes(previous)
                if alias == 'same-path':
                    sidecar = target
                elif alias == 'hardlink':
                    sidecar.hardlink_to(target)
                else:
                    sidecar.symlink_to(target)
                # Both argument orders must refuse before running any corpus case.
                for raw, assurance in ((target, sidecar), (sidecar, target)):
                    result = subprocess.run(
                        [sys.executable, '-B', str(Path(__file__).with_name('run.py')),
                         '--report', str(raw), '--assurance-report', str(assurance)],
                        capture_output=True)
                    self.assertEqual(result.returncode, 2)
                    self.assertIn(b'must differ', result.stderr)
                    self.assertNotIn(b'Ran ', result.stderr)
                    if alias == 'dangling-symlink':
                        self.assertFalse(target.exists())
                        self.assertTrue(sidecar.is_symlink())
                    else:
                        self.assertEqual(target.read_bytes(), previous)
                        self.assertEqual(sidecar.read_bytes(), previous)

    def test_distinct_outputs_preserve_raw_format_and_digest(self):
        for existing in ((False, False), (True, True), (True, False), (False, True)):
            with self.subTest(existing=existing), tempfile.TemporaryDirectory() as directory:
                raw = Path(directory) / 'observations.json'
                sidecar = Path(directory) / 'assurance.json'
                for path, exists in zip((raw, sidecar), existing):
                    if exists:
                        path.write_bytes(b'previous output')
                exercised = []
                suite = unittest.TestSuite([unittest.FunctionTestCase(
                    lambda: exercised.append('reporting-boundary'),
                    description='reporting-boundary')])
                # Isolate report I/O: retained corpus evidence stands (NO-RETEST).
                manifest = {'base': 'reporting-unit-only', 'files': {},
                            'source': [], 'deferred': []}
                with (patch.object(sys, 'argv', ['run.py', '--report', str(raw),
                                               '--assurance-report', str(sidecar)]),
                      patch.object(runner, 'load_corpus', return_value=(manifest, {'cases': []})),
                      patch.object(runner.unittest.defaultTestLoader, 'discover', return_value=suite),
                      redirect_stderr(io.StringIO())):
                    self.assertEqual(runner.main(), 0)
                self.assertEqual(exercised, ['reporting-boundary'])
                raw_bytes = raw.read_bytes()
                report = json.loads(raw_bytes)
                assurance = json.loads(sidecar.read_bytes())
                self.assertEqual(report['format'], 'test01/observations-v1')
                self.assertEqual(report['tests_considered'], 1)
                self.assertEqual(report['executed'], 1)
                self.assertEqual(report['deferred'], 0)
                self.assertEqual([(r['case'], r['status']) for r in report['tests']],
                                 [('reporting-boundary', 'passed')])
                self.assertFalse(report['proved'])
                self.assertEqual(assurance['format'], 'assure04/blocked-demonstration-v1')
                self.assertEqual(assurance['test01_sha256'], hashlib.sha256(raw_bytes).hexdigest())
                self.assertEqual(assurance['strict_guarantee'], 'blocked')
                self.assertEqual(assurance['conditional_translation_demonstration'], 'blocked')
                self.assertIsNone(assurance['validated_pair'])
                self.assertFalse(assurance['proved'])


if __name__ == '__main__':
    unittest.main()
