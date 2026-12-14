"""Real HOST-01 observations against independent hand tables; no P0 checker.

The P0 Algorithm calls are in checking.miz. See
../../README.md#transport-parsing-and-tests for execution status.
Mutations below are injected exports, never assertions that upstream
emitted a wrong parse.
"""
import copy
import json
import os
from pathlib import Path
import unittest

from host.syntax_adapter import adapt, kind
from host.wrapper import json_bytes, parse_source, strict_json

TABLES = json.loads(Path(__file__).with_name('candidates.json').read_text())['cases']
LAUNCHER = os.environ.get('HOST01_LAUNCHER')
SHA256 = os.environ.get('HOST01_LAUNCHER_SHA256')


class HandTables(unittest.TestCase):
    def test_exact_bytes_and_occurrence_references(self):
        # Data integrity only. No grammar, pc_rule or source-fidelity oracle.
        for name, case in TABLES.items():
            with self.subTest(case=name):
                source = case['source'].encode('ascii')
                self.assertEqual(b''.join(bytes.fromhex(t['bytes_hex']) for t in case['tokens']), source)
                pos = 0
                for t in case['tokens']:
                    self.assertEqual(t['range'][0], pos)
                    lo, pos = t['range']
                    self.assertEqual(source[lo:pos].hex(), t['bytes_hex'])
                self.assertEqual(pos, len(source))
                self.assertEqual(len(case['nodes']), len(case['yields']))
                for i, n in enumerate(case['nodes']):
                    self.assertTrue(all(0 <= c < i for c in n['children']))
                    self.assertTrue(all(0 <= a < len(case['tokens']) for a in n['anchors']))
                    self.assertTrue(all(0 <= t < len(case['tokens']) for t in case['yields'][i]))


@unittest.skipUnless(LAUNCHER and SHA256, 'set the actual pinned HOST01_LAUNCHER and digest')
class PinnedCandidates(unittest.TestCase):
    def observe(self, source):
        result = parse_source(source, Path(LAUNCHER), SHA256)
        self.assertEqual(result['observation'], 'completed', result.get('reason'))
        return result

    def test_positive_tables_match_syntax_adapter(self):
        for name in ('empty', 'minimal', 'group', 'all', 'two'):
            with self.subTest(case=name):
                c = TABLES[name]
                result = self.observe(c['source'].encode())
                self.assertEqual(result['syntax']['disposition'], 'adapted', result['syntax'])
                view = result['syntax']['input']
                self.assertEqual(view['tokens'], c['tokens'])
                self.assertEqual(view['nodes'], c['nodes'])
                # The adapter snapshot remains HOST-01. No pc_environment
                # authentication, certificate construction or P0 execution.
                self.assertEqual(view['environment'][0].split(':')[0], 'host01-snapshot-sha256')

    def test_invalid_and_unsupported_source_observations(self):
        for source in (b'theorem T: ;', b'theorem T: (contradiction;',
                       b'theorem T: contradiction', b'theorem T: contradiction iff iff contradiction;',
                       TABLES['split']['source'].encode(), b'theorem T: contradiction::hidden;'):
            with self.subTest(source=source):
                result = self.observe(source)
                self.assertIn(result['syntax']['disposition'], ('syntax-error', 'unsupported'))
                self.assertNotIn('input', result['syntax'])
        # HOST-01 adapted these wider forms in the #15 review. P0 explicitly
        # excludes them. See the README link above for P0 execution status.
        for source in (b':: comment\ntheorem T: contradiction;',
                       b'\xef\xbb\xbftheorem T: contradiction;\r\n',
                       b'theorem T: contradiction & contradiction;',
                       b'theorem lower: contradiction;'):
            with self.subTest(wider=source):
                self.assertEqual(self.observe(source)['syntax']['disposition'], 'adapted')

    def test_consumption_does_not_establish_intended_grouping(self):
        source = TABLES['group']['source'].encode()
        observation = self.observe(source)
        export = strict_json(bytes.fromhex(observation['stdout_hex']))
        corrupt = copy.deepcopy(export)
        nodes = corrupt['ast']['nodes']
        binary = next(i for i, n in enumerate(nodes) if kind(n)[0] == 'BinaryFormula')
        old = nodes[binary]
        prefix, op, rhs = old['children']
        not_token, lhs = nodes[prefix]['children']
        self.assertEqual(kind(nodes[prefix]), ('PrefixFormula', 'Not'))

        def append(node):
            nodes.append(node)
            return len(nodes) - 1

        # Change And(Not(F), F) into Not(And(F,F)). Preserve all original
        # bytes/tokens and consume every written token exactly once. Duplicate
        # unused management/storage rows are allowed by HOST-01's export view.
        inner = append({**copy.deepcopy(old), 'range': [nodes[lhs]['range'][0], old['range'][1]],
                        'children': [lhs, op, rhs]})
        wrong = append({'kind': {'PrefixFormula': 'Not'}, 'range': old['range'][:],
                        'children': [not_token, inner], 'recovered': False})
        replacement = {binary: wrong}
        # Append only the selected ancestors. New references remain backward.
        old_count = len(export['ast']['nodes'])
        for i in range(binary + 1, old_count):
            n = export['ast']['nodes'][i]
            if any(c in replacement for c in n['children']):
                replacement[i] = append({**copy.deepcopy(n),
                                         'children': [replacement.get(c, c) for c in n['children']]})
        corrupt['ast']['root'] = replacement[export['ast']['root']]
        provenance = {k: observation[k] for k in ('launcher_sha256', 'launcher_source_sha256', 'adapter_sha256')}
        changed = adapt(json_bytes(corrupt), source, provenance)
        self.assertEqual(changed['disposition'], 'adapted')
        view = changed['input']
        self.assertEqual(view['tokens'], observation['syntax']['input']['tokens'])
        self.assertEqual(view['source_bytes_hex'], source.hex())
        # Explicit semantic shape of the injected representation, not truth.
        ast = view['nodes']
        paren = next(n for n in ast if n['kind'] == 'FormulaParen')
        unary = ast[paren['children'][0]]
        self.assertEqual(unary['kind'], 'Not')
        self.assertEqual(ast[unary['children'][0]]['kind'], 'And')
        self.assertNotEqual(view['nodes'], observation['syntax']['input']['nodes'])


if __name__ == '__main__':
    unittest.main()
