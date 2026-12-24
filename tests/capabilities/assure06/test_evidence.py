"""ASSURE-06, no processor run. Select EvidenceContract methods separately:

test_historical_input_bytes verifies #144 evidence only.
test_saved_cases_and_input_bytes requires applicability to the entire worktree input set.
Discovery runs both. Historical success never overrides a worktree failure.
"""
import copy
import hashlib
import json
from pathlib import Path
import re
import subprocess
import tempfile
import unittest

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
HISTORY = '6e8c8f0488f50b545574c57e3f4d6731195402e5'
# Bind the original manifest independently of the availability of Git history.
RESULTS_SHA256 = '2fd1b70de6bf29831d9c857ad42b51fee1e8136770ee943c64a0f06d2a247810'


def validate(data, *, historical=False):
    steps = {row['step']: row for row in data['steps']}
    expected = {
        'build': 101, 'build_fix': 0, 'locked': 0, 'syntax': 0,
        'collect_true': 0, 'collect_false': 0, 'theorem_true': 1,
        'syntax_proofs': 0, 'theorem_false': 1, 'theorem_pair': 1,
        'proof_true': 1, 'syntax_set': 0, 'proof_false': 1,
        'proof_set': 0, 'syntax_set_false': 0, 'proof_set_false': 1,
    }
    assert len(steps) == len(data['steps']) and set(steps) == set(expected)
    for name, code in expected.items():
        row = steps[name]
        assert row['exit'] == code, name
        assert row['command'] and row['start'] <= row['end']
        assert row['start'].endswith('+09:00') and row['end'].endswith('+09:00')
    assert hashlib.sha256(data['pair_source'].encode()).hexdigest() == data['pair_sha256']
    # Check all twelve cases, including the five rejected project inputs.
    syntax = ''.join(steps[n]['stdout'] for n in
                     ('syntax', 'syntax_proofs', 'syntax_set', 'syntax_set_false'))
    observed = re.findall(r'^(\S+\.miz): ast=true diagnostics=(\d+) recovered=(\d+) syntax=(\w+)$',
                          syntax, re.M)
    wanted = {n: ('0', '0', 'clean') for n in (
        'reflexive.miz', 'false.miz', 'pair.miz', 'reflexive_proof.miz',
        'false_proof.miz', 'set_proof.miz', 'set_false.miz')}
    wanted.update({
        'formal/fol/syntax.miz': ('56', '51', 'rejected'),
        'formal/foundation/collection_lemmas.miz': ('242', '207', 'rejected'),
        'formal/fol/binding_lemmas.miz': ('71', '66', 'rejected'),
        'formal/fol/semantics_lemmas.miz': ('40', '39', 'rejected'),
        'formal/source/proof_plan_lemmas.miz': ('23', '21', 'rejected'),
    })
    assert len(observed) == 12
    assert {name: tuple(rest) for name, *rest in observed} == wanted
    for name in ('collect_true', 'collect_false'):
        assert steps[name]['stdout'] == 'collected Algorithms: []\n'
    for name in ('theorem_true', 'theorem_false', 'theorem_pair', 'proof_false', 'proof_set_false'):
        assert steps[name]['stdout'] == 'stage=syntax clean\nstage=original-source inputs\n'
        assert steps[name]['stderr'] == 'Error: "original-source theorem candidates unavailable"\n'
    assert steps['proof_true']['stdout'].endswith('stage=VC count=1\n')
    assert steps['proof_true']['stderr'] == 'Error: "unsupported source theorem formula payload"\n'
    assert steps['proof_set']['stdout'] == (
        'stage=syntax clean\nstage=original-source inputs\nstage=typed theorem\n'
        'stage=VC count=1\nkernel=Accepted policy=DischargedBuiltin\n')
    assert steps['proof_set']['stderr'] == ''

    inputs = data['input_sha256']
    assert len(inputs) == 70
    mismatches = []
    for file, digest in inputs.items():
        try:
            if historical:
                content = subprocess.check_output(
                    ['git', '--no-replace-objects', 'cat-file', 'blob', f'{HISTORY}:{file}'],
                    cwd=ROOT)
            else:
                content = (ROOT / file).read_bytes()
        except (OSError, subprocess.CalledProcessError):
            mismatches.append(f'{file} (unavailable)')
            continue
        if hashlib.sha256(content).hexdigest() != digest:
            mismatches.append(file)
    if mismatches:
        reason = 'historical evidence mismatch' if historical else 'not applicable to current worktree'
        raise AssertionError(reason + ': ' + ', '.join(mismatches))


class EvidenceContract(unittest.TestCase):
    def setUp(self):
        self.assertTrue(__debug__, 'Evidence checks require Python without -O')
        raw = (HERE / 'results.json').read_bytes()
        self.assertEqual(hashlib.sha256(raw).hexdigest(), RESULTS_SHA256)
        self.data = json.loads(raw)

    def test_historical_input_bytes(self):
        validate(self.data, historical=True)

    def test_saved_cases_and_input_bytes(self):
        validate(self.data)

    def test_missing_or_duplicate_case_is_not_success(self):
        for change in ('remove', 'duplicate'):
            data = copy.deepcopy(self.data)
            if change == 'remove':
                data['steps'].pop()
            else:
                data['steps'].append(data['steps'][-1])
            with self.assertRaises(AssertionError):
                validate(data)

    def test_zero_vc_or_false_acceptance_is_not_success(self):
        for name in ('proof_set', 'proof_set_false'):
            data = copy.deepcopy(self.data)
            row = next(r for r in data['steps'] if r['step'] == name)
            if name == 'proof_set':
                row['stdout'] = row['stdout'].replace('count=1', 'count=0')
            else:
                row['stdout'] = next(r for r in data['steps'] if r['step'] == 'proof_set')['stdout']
                row['exit'] = 0
            with self.assertRaises(AssertionError):
                validate(data)

    def test_changed_input_identity_is_not_success(self):
        data = copy.deepcopy(self.data)
        data['input_sha256']['tests/capabilities/assure06/set_proof.miz'] = 'bad identity'
        with self.assertRaisesRegex(AssertionError, r'assure06/set_proof\.miz'):
            validate(data)

    def test_preexisting_hardlink_output_is_refused_before_execution(self):
        script = (HERE / 'check.sh').read_text()
        function = script[script.index('run_case() {'):script.index('run_case build 0 Finished')]
        with tempfile.TemporaryDirectory() as directory:
            work = Path(directory)
            original = work / 'observation'
            original.write_bytes(b'preserve observation\n')
            (work / 'case.out').hardlink_to(original)
            result = subprocess.run(
                ['bash', '-c', 'set -euo pipefail\n' + function +
                 'run_case case 0 changed printf changed'],
                env={'PATH': '/usr/bin:/bin', 'W': directory}, capture_output=True)
            self.assertNotEqual(result.returncode, 0)
            self.assertEqual(original.read_bytes(), b'preserve observation\n')
            self.assertFalse((work / 'case.status').exists())


if __name__ == '__main__':
    unittest.main()
