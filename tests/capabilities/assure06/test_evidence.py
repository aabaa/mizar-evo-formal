"""Unit verification of the bounded author evidence contract; no processor run."""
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


def validate(data):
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
    for file, digest in data['input_sha256'].items():
        assert hashlib.sha256((ROOT / file).read_bytes()).hexdigest() == digest, file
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


class EvidenceContract(unittest.TestCase):
    def setUp(self):
        self.data = json.loads((HERE / 'results.json').read_text())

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
        with self.assertRaises(AssertionError):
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
