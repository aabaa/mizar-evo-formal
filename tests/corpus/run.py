"""TEST-01 corpus runner: syntax observations and explicitly deferred semantics.

Run from the repository root: python3 tests/corpus/run.py --report /tmp/test01.json
No semantic fixture notation is interpreted here. #19 owns that implementation.
"""
from __future__ import annotations

import argparse
from datetime import datetime
import hashlib
import json
import os
from pathlib import Path
import sys
import time
import unittest

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))

from host.wrapper import SPEC, digest, parse_source, strict_json  # noqa: E402

HERE = Path(__file__).resolve().parent


def assurance_report(report, report_bytes):
    """Describe this syntax-only run; never consume a semantic success result.

    This reporting path has no Tracer/Checker codec or production exporter.
    A passed TEST-01 run cannot discharge any of the three assurance components.
    The digest locates the observations, and is not invocation authentication.
    """
    def unmeasured(reason):
        return {'value': None, 'status': '未計測', 'reason': reason}

    return {
        'format': 'assure04/blocked-demonstration-v1',
        'issue': 'https://github.com/aabaa/mizar-evo-formal/issues/26',
        'specification': SPEC,
        'fragment': 'INIT-02/v1 S0; TR-05/v1 identity alignment',
        'test01_sha256': digest(report_bytes),
        'test01_status': report['status'],
        'scope': 'author corpus observations; no semantic result consumption',
        'components': {
            'source_dependencies_reference': {
                'status': 'blocked',
                'reason': '#15 Faithful/source-to-export-to-AST and #56 Tracer refinement '
                          'are undischarged; independent core/static/dependency '
                          'authentication and reference sufficiency remain required',
            },
            'production_to_reference': {
                'status': 'blocked',
                'reason': 'H1 runtime/codec and H2 complete actual production export '
                          'are unavailable through HOST-01; no generated R, tv_check '
                          'invocation or whole-request/result association',
            },
            'production_stage_validity': {
                'status': 'blocked',
                'reason': 'no independently checked actual production evidence at '
                          'each S_i/B_i or separately established Kernel guarantee; '
                          '#25 soundness/refinement and exact evidence association remain open',
            },
        },
        'strict_guarantee': 'blocked',
        'conditional_translation_demonstration': 'blocked',
        'validated_pair': None,
        'source_observations': [
            {key: row[key] for key in ('id', 'source_sha256', 'seconds', 'started_at', 'ended_at')}
            for row in report['source_observations']
        ],
        'cost': {
            phase: unmeasured(reason) for phase, reason in {
                'reference_generation_replay': 'H1; no independent reference execution',
                'admission_alignment': 'H1/H2; no complete comparison request',
                'row_rules': 'H1/H2; no actual P/R rows',
                'basis_checking': 'H1/H2; no returned basis',
                'production_proof_atp': 'no production proof search invoked',
                'production_evidence': 'no actual evidence replay invoked',
                'end_to_end': 'composition not executed',
                'peak_memory': 'memory instrumentation not enabled',
                'cold_warm_incremental': 'no semantic workload or repeated semantic runs',
            }.items()
        },
        'coverage': {
            item: unmeasured('no actual complete semantic P/R request')
            for item in ('production_rows', 'reference_rows', 'formulas', 'dependencies')
        },
        'proved': False,
    }


def load_corpus():
    """Check fixture integrity, never AST validity, FOL truth or sufficiency."""
    manifest = strict_json((HERE / 'manifest.json').read_bytes())
    if manifest['specification'] != SPEC or manifest['format'] != 'test01/corpus-v1':
        raise ValueError('unreviewed corpus revision')
    for name, expected in manifest['files'].items():
        path = (ROOT / name).resolve()
        if not path.is_relative_to(ROOT) or digest(path.read_bytes()) != expected:
            raise ValueError(f'fixture identity mismatch: {name}')
    pairs = strict_json((HERE / 'pairs.json').read_bytes())
    if pairs['specification'] != SPEC:
        raise ValueError('unreviewed pair specification')
    cases = manifest['source'] + manifest['deferred'] + pairs['cases']
    ids = [case['id'] for case in cases]
    if len(ids) != len(set(ids)):
        raise ValueError('duplicate corpus case ID')
    for case in cases:
        if not case['reason'] or not case['authority']:
            raise ValueError(f'missing independent rationale: {case["id"]}')
    for case in manifest['source']:
        if case['expected'] not in {'adapted', 'syntax-error', 'unsupported'}:
            raise ValueError('invalid syntax expectation')
        if ('source_hex' in case) == ('path' in case):
            raise ValueError('source requires exactly one byte input')
        if 'path' in case and case['path'] not in manifest['files']:
            raise ValueError('unbound source file')
        if 'hand_table' in case and case['hand_table'] not in manifest['files']:
            raise ValueError('unbound hand table')
    for case in pairs['cases']:
        if not case['expected'] or not all(isinstance(case[side], list) for side in ('P', 'R')):
            raise ValueError('missing paired design')
    return manifest, pairs


class Observations(unittest.TextTestResult):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.rows = []

    def startTest(self, test):
        self.started = time.monotonic()
        super().startTest(test)

    def record(self, test, status, detail=''):
        name = test.shortDescription() if isinstance(test, unittest.FunctionTestCase) else test.id()
        self.rows.append({'case': name, 'status': status, 'detail': detail,
                          'seconds': time.monotonic() - self.started})

    def addSuccess(self, test):
        self.record(test, 'passed')
        super().addSuccess(test)

    def addSkip(self, test, reason):
        self.record(test, 'deferred', reason)
        super().addSkip(test, reason)

    def addFailure(self, test, err):
        self.record(test, 'failed', self._exc_info_to_string(err, test))
        super().addFailure(test, err)

    def addError(self, test, err):
        self.record(test, 'error', self._exc_info_to_string(err, test))
        super().addError(test, err)

    def addSubTest(self, test, subtest, err):
        if err is not None:
            self.record(subtest, 'failed', self._exc_info_to_string(err, test))
        super().addSubTest(test, subtest, err)


def source_test(case, launcher, sha256, observations):
    def check():
        if not launcher or not sha256:
            raise unittest.SkipTest('real pinned launcher/hash unavailable; syntax not executed')
        source = (ROOT / case['path']).read_bytes() if 'path' in case else bytes.fromhex(case['source_hex'])
        started_at = datetime.now().astimezone().isoformat()
        started = time.monotonic()
        result = parse_source(source, Path(launcher), sha256)
        observation = {'id': case['id'], 'expected': case['expected'],
                       'source_sha256': digest(source), 'seconds': time.monotonic() - started,
                       'started_at': started_at, 'ended_at': datetime.now().astimezone().isoformat(),
                       'observation': result}
        observations.append(observation)
        if result['observation'] != 'completed':
            raise AssertionError(f'process {result["observation"]}: no syntax result')
        syntax = result['syntax']
        observation['classification'] = ('agreement' if syntax['disposition'] == case['expected']
                                         else 'unclassified-difference')
        if syntax['disposition'] != case['expected']:
            raise AssertionError(f'{case["id"]}: expected {case["expected"]}, got {syntax["disposition"]}; '
                                 'retain the expectation and classify the difference')
        if syntax['disposition'] != 'adapted':
            if 'input' in syntax:
                raise AssertionError('refusal published an adapted input')
            return
        view = syntax['input']
        if bytes.fromhex(view['source_bytes_hex']) != source:
            raise AssertionError('source bytes changed')
        # Literal manually authored table projection only. Identities/snapshot/
        # origins are different on the hand and external paths, by construction.
        if 'hand_table' in case:
            hand = strict_json((ROOT / case['hand_table']).read_bytes())
            for field in ('source_bytes_hex', 'tokens', 'nodes'):
                if view[field] != hand[field]:
                    raise AssertionError(f'independent hand table differs: {field}')
        if 'items' in case:
            actual = [[view['nodes'][i]['kind'], view['nodes'][i]['range']]
                      for i in view['nodes'][-1]['children']]
            if actual != case['items']:
                raise AssertionError(f'item order/span differs: {actual}')
    return unittest.FunctionTestCase(check, description=case['id'])


def deferred_test(case, blocker):
    def check():
        raise unittest.SkipTest(f'{case["id"]}: {blocker}; expectation: {case["expected"]}')
    return unittest.FunctionTestCase(check, description=case['id'])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--launcher', default=os.environ.get('HOST01_LAUNCHER'))
    parser.add_argument('--launcher-sha256', default=os.environ.get('HOST01_LAUNCHER_SHA256'))
    parser.add_argument('--report', type=Path, required=True)
    parser.add_argument('--assurance-report', type=Path,
                        help='write the #26 three-component blocked-assurance sidecar')
    parser.add_argument('--require-parser', action='store_true',
                        help='exit 2 if real parser tests cannot run')
    args = parser.parse_args()
    if args.assurance_report:
        if (args.assurance_report.resolve() == args.report.resolve()
                or (args.assurance_report.exists() and args.report.exists()
                    and args.assurance_report.samefile(args.report))):
            parser.error('--assurance-report must differ from --report')
    manifest, pairs = load_corpus()
    # Keep the retained #18 real-export mutations and transport negatives intact.
    if args.launcher:
        os.environ['HOST01_LAUNCHER'] = args.launcher
    if args.launcher_sha256:
        os.environ['HOST01_LAUNCHER_SHA256'] = args.launcher_sha256
    observations = []
    suite = unittest.TestSuite()
    suite.addTests(unittest.defaultTestLoader.discover(str(ROOT / 'tests/host')))
    suite.addTests(source_test(c, args.launcher, args.launcher_sha256, observations)
                   for c in manifest['source'])
    suite.addTests(deferred_test(c, c['blocker']) for c in manifest['deferred'])
    suite.addTests(deferred_test(c, 'H1 runtime/codec and #19 checker unavailable; H2 actual P unavailable')
                   for c in pairs['cases'])
    result = unittest.TextTestRunner(verbosity=2, resultclass=Observations).run(suite)
    parser_missing = args.require_parser and not (args.launcher and args.launcher_sha256)
    status = 'failed' if not result.wasSuccessful() else (
        'blocked-parser' if parser_missing else 'completed-with-deferrals')
    report = {'format': 'test01/observations-v1', 'specification': SPEC,
              'base_revision': manifest['base'],
              'fixture_sha256': {p.name: hashlib.sha256(p.read_bytes()).hexdigest()
                                 for p in (HERE / 'manifest.json', HERE / 'pairs.json',
                                           HERE / 'run.py', HERE / 'resolved.md',
                                           HERE / 'layers.md')},
              'retained_file_sha256': manifest['files'],
              'status': status, 'tests_considered': result.testsRun,
              'executed': result.testsRun - len(result.skipped), 'deferred': len(result.skipped),
              'tests': result.rows, 'source_observations': observations,
              'semantic_execution': 'deferred', 'production_comparison': 'blocked-H2',
              'comparison_cost': None, 'comparison_coverage': None, 'proved': False}
    report_bytes = (json.dumps(report, indent=2) + '\n').encode()
    args.report.write_bytes(report_bytes)
    if args.assurance_report:
        args.assurance_report.write_text(json.dumps(assurance_report(report, report_bytes),
                                                   ensure_ascii=False, indent=2) + '\n')
    if not result.wasSuccessful():
        return 1
    if parser_missing:
        return 2
    return 0


if __name__ == '__main__':
    sys.exit(main())
