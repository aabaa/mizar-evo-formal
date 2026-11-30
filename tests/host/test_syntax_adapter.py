"""Real pinned parser/adapter controls. Optional tool is never simulated."""
import copy
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch

from host.syntax_adapter import adapt, kind
from host.wrapper import BoundaryError, digest, json_bytes, parse_source, strict_json

LAUNCHER = os.environ.get('HOST01_LAUNCHER')
SHA256 = os.environ.get('HOST01_LAUNCHER_SHA256')
MINIMAL = b'theorem T: contradiction;'
PROOF = b'theorem Id: for x being object holds x = x implies x = x proof let x be object; assume A: x = x; B: x = x by A; thus x = x by A, B; end;'


@unittest.skipUnless(LAUNCHER and SHA256, 'set HOST01_LAUNCHER and HOST01_LAUNCHER_SHA256 for the real pinned parser')
class PinnedSyntaxAdapter(unittest.TestCase):
    def run_source(self, source):
        result = parse_source(source, Path(LAUNCHER), SHA256)
        self.assertEqual(result['observation'], 'completed', result.get('reason'))
        return result

    def view(self, source):
        result = self.run_source(source)
        self.assertEqual(result['syntax']['disposition'], 'adapted', result['syntax'])
        return result['syntax']['input']

    def check_cli(self, source, disposition):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory)
            (path / 'input.miz').write_bytes(source)
            result = subprocess.run(
                [sys.executable, '-m', 'host.wrapper', 'syntax', str(path / 'input.miz'),
                 '--launcher', LAUNCHER, '--launcher-sha256', SHA256,
                 '--output', str(path / 'observation.json')], capture_output=True)
            self.assertEqual(result.returncode, 0 if disposition == 'adapted' else 2, result.stderr)
            observation = strict_json((path / 'observation.json').read_bytes())
            self.assertEqual(observation['syntax']['disposition'], disposition)
            export = strict_json(bytes.fromhex(observation['stdout_hex']))
            self.assertEqual(export['source_hex'], source.hex())
            if disposition != 'adapted':
                self.assertNotIn('input', observation['syntax'])

    def test_minimal_matches_independent_src01_table(self):
        view = self.view(MINIMAL)
        expected = [
            ('label', 'LabelDecl', [8,9], [2], []),
            ('formula', 'False', [11,24], [5], []),
            ('justification', 'Missing', [24,24], [], []),
            ('item', 'Theorem', [0,25], [0], [0,1,2]),
            ('unit', 'Root', [0,25], [], [3]),
        ]
        self.assertEqual([(n['sort'], n['kind'], n['range'], n['anchors'], n['children']) for n in view['nodes']], expected)
        self.assertEqual(len(view['tokens']), 7)
        self.assertEqual(bytes.fromhex(view['source_bytes_hex']), MINIMAL)
        self.assertEqual(view['origin'][0], 'External')
        self.assertEqual(view['source_id'][1], 0)

    def test_binding_proof_matches_independent_occurrences(self):
        view = self.view(PROOF)
        self.assertEqual(len(view['tokens']), 84)
        self.assertEqual(len(view['nodes']), 38)
        # SRC-01 independent hand table: distinct binders/labels and ordered citations.
        for i, tag, span, anchors, children in [
            (2,'Binder',[16,30],[7,9],[1]), (13,'Binder',[67,78],[33,35],[12]),
            (25,'LabelRef',[109,110],[63],[]), (31,'LabelRef',[126,127],[76],[]),
            (32,'LabelRef',[129,130],[79],[]), (33,'By',[123,130],[74],[31,32]),
            (35,'Proof',[57,135],[29,82],[15,20,27,34]),
            (36,'Theorem',[0,136],[0],[0,11,35]), (37,'Root',[0,136],[],[36])]:
            n = view['nodes'][i]
            self.assertEqual((n['kind'], n['range'], n['anchors'], n['children']), (tag,span,anchors,children))
        self.assertTrue(all(n['detail_hex'] == '' for n in view['nodes']))
        self.assertFalse(any('resolved' in n or 'accepted' in n for n in view['nodes']))

    def test_all_s0_constructor_families(self):
        view = self.view(Path('tests/source/s0.miz').read_bytes())
        tags = {n['kind'] for n in view['nodes']}
        self.assertTrue({'All','Ex','TermParen','FormulaParen','Not','Eq','Neq','And','Or','Imp','Iff',
                         'Theorem','Lemma','Let','Assume','Assert','Thus','Proof','Missing','By'} <= tags)
        self.assertEqual(len(view['nodes']), 95)

    def assert_export_refused(self, corrupt, source, observation):
        provenance = {k: observation[k] for k in ('launcher_sha256', 'launcher_source_sha256', 'adapter_sha256')}
        try:
            result = adapt(json_bytes(corrupt), source, provenance)
        except BoundaryError:
            return
        self.assertEqual(result['disposition'], 'unsupported', result)
        self.assertNotIn('input', result)

    def test_two_items_preserve_order_spans_and_require_every_token(self):
        source = b'theorem T: contradiction; theorem U: contradiction;'
        observation = self.run_source(source)
        self.assertEqual(observation['syntax']['disposition'], 'adapted')
        view = observation['syntax']['input']
        items = [view['nodes'][i] for i in view['nodes'][-1]['children']]
        self.assertEqual([n['kind'] for n in items], ['Theorem', 'Theorem'])
        self.assertEqual([n['range'] for n in items], [[0, 25], [26, 51]])
        for item, label_span, formula_span, label in zip(
                items, [[8, 9], [34, 35]], [[11, 24], [37, 50]], [b'T', b'U']):
            decl, formula, missing = [view['nodes'][i] for i in item['children']]
            self.assertEqual((decl['kind'], decl['range']), ('LabelDecl', label_span))
            self.assertEqual(bytes.fromhex(view['tokens'][decl['anchors'][0]]['bytes_hex']), label)
            self.assertEqual((formula['kind'], formula['range']), ('False', formula_span))
            self.assertEqual((missing['kind'], missing['range']), ('Missing', [item['range'][1]-1]*2))

        export = strict_json(bytes.fromhex(observation['stdout_hex']))
        nodes = export['ast']['nodes']
        item_list = next(i for i, n in enumerate(nodes) if n['kind'] == 'ItemList')
        first, second = nodes[item_list]['children']
        self.assertEqual([nodes[i]['range'] for i in (first, second)], [[0, 25], [26, 51]])
        omitted = copy.deepcopy(export)
        omitted['ast']['nodes'][item_list]['children'].pop()
        # Exact review counterexample: source, full inventory, all node rows,
        # diagnostics and recovery flags survive; only the second item edge goes.
        self.assertEqual(omitted['source_hex'], source.hex())
        self.assertEqual(omitted['ast']['token_nodes'], export['ast']['token_nodes'])
        self.assertEqual(omitted['diagnostics'], [])
        self.assertEqual([n['recovered'] for n in omitted['ast']['nodes']], [n['recovered'] for n in nodes])
        self.assertEqual(len(omitted['ast']['nodes']), len(nodes))
        provenance = {k: observation[k] for k in ('launcher_sha256', 'launcher_source_sha256', 'adapter_sha256')}
        refusal = adapt(json_bytes(omitted), source, provenance)
        self.assertEqual(refusal['disposition'], 'unsupported')
        self.assertIn('unconsumed code-token IDs [5, 6, 7, 8, 9]', refusal['reason'])
        self.assertNotIn('input', refusal)

        duplicate = copy.deepcopy(export)
        duplicate['ast']['nodes'][item_list]['children'].append(second)
        swapped = copy.deepcopy(export)
        swapped['ast']['nodes'][item_list]['children'].reverse()
        token_child = copy.deepcopy(export)
        # A token is a leaf even though its ID also occurs in Root's inventory.
        token_child['ast']['nodes'][1]['children'] = [0]
        inventory = copy.deepcopy(export)
        inventory['ast']['token_nodes'].pop()
        root_inventory = copy.deepcopy(export)
        root_inventory['ast']['nodes'][export['ast']['root']]['children'].insert(0, 0)
        root_shape = copy.deepcopy(export)
        root_shape['ast']['nodes'][export['ast']['root']]['kind'] = {'Root': None}
        for corrupt in (omitted, duplicate, swapped, token_child, inventory, root_inventory, root_shape):
            self.assert_export_refused(corrupt, source, observation)
            # Fault injection at the transport boundary using this real export;
            # check refusal AND retention of exact corrupted observation bytes.
            raw = json_bytes(corrupt)
            captured = {**observation, 'stdout_hex': raw.hex()}
            captured.pop('syntax')
            with patch('host.wrapper.observe', return_value=captured):
                result = parse_source(source, Path(LAUNCHER), SHA256)
            self.assertEqual(bytes.fromhex(result['stdout_hex']), raw)
            self.assertEqual(result['stderr_hex'], observation['stderr_hex'])
            if result['observation'] == 'completed':
                self.assertEqual(result['syntax']['disposition'], 'unsupported')
                self.assertNotIn('input', result['syntax'])
            else:
                self.assertEqual(result['observation'], 'protocol-error')
                self.assertNotIn('syntax', result)

    def test_supported_syntax_edges_cannot_be_omitted_or_reused(self):
        # Real exports exercise every selected branch, including explicit
        # multi-segment let/quantifiers and repeated spelling at distinct IDs.
        sources = [Path('tests/source/s0.miz').read_bytes(),
                   b'theorem T: contradiction proof let x be object, y being object; '
                   b'A: contradiction; thus contradiction by A,A; end;']
        checked_kinds = set()
        punctuation = set()
        for source in sources:
            observation = self.run_source(source)
            self.assertEqual(observation['syntax']['disposition'], 'adapted', observation)
            export = strict_json(bytes.fromhex(observation['stdout_hex']))
            # Root repeats the token inventory intentionally. Every other
            # selected child position must contribute to the conversion.
            for i, node in enumerate(export['ast']['nodes']):
                k = kind(node)[0]
                if k in {'Root', 'Token'}:
                    continue
                checked_kinds.add(k)
                for j, child in enumerate(node['children']):
                    token_kind, token = kind(export['ast']['nodes'][child])
                    if token_kind == 'Token' and token['text'] in {':', ';', ',', '(', ')'}:
                        punctuation.add(token['text'])
                    with self.subTest(kind=k, child=j, mutation='omit'):
                        corrupt = copy.deepcopy(export)
                        del corrupt['ast']['nodes'][i]['children'][j]
                        self.assert_export_refused(corrupt, source, observation)
                    with self.subTest(kind=k, child=j, mutation='duplicate'):
                        corrupt = copy.deepcopy(export)
                        corrupt['ast']['nodes'][i]['children'].insert(j, child)
                        self.assert_export_refused(corrupt, source, observation)
        self.assertEqual(punctuation, {':', ';', ',', '(', ')'})
        self.assertTrue({'CompilationUnit', 'ItemList', 'TheoremItem', 'LemmaItem', 'ProofBlock',
                         'LetStatement', 'AssumptionStatement', 'CompactStatement', 'ConclusionStatement',
                         'Proposition', 'JustificationClause', 'ReferenceList', 'Reference',
                         'FormulaExpression', 'TermExpression', 'TypeExpression', 'TypeHead',
                         'QualifiedVariableSegment', 'QuantifierVariableSegment', 'TermReference',
                         'ParenthesizedTerm', 'ParenthesizedFormula', 'BuiltinPredicateApplication',
                         'FormulaConstant', 'PrefixFormula', 'BinaryFormula', 'QuantifiedFormula'} <= checked_kinds)

    def test_unconsumed_punctuation_and_unknown_surface_refuse(self):
        source = b'theorem T: contradiction proof thus contradiction by A,B; end;'
        observation = self.run_source(source)
        export = strict_json(bytes.fromhex(observation['stdout_hex']))
        refs = next(i for i, n in enumerate(export['ast']['nodes']) if n['kind'] == 'ReferenceList')
        corrupt = copy.deepcopy(export)
        # Keep both references but remove their comma edge. Its original bytes
        # and token ID remain in the inventory and in Root bookkeeping.
        del corrupt['ast']['nodes'][refs]['children'][1]
        self.assert_export_refused(corrupt, source, observation)
        for i, node in enumerate(export['ast']['nodes']):
            if kind(node)[0] in {'Root', 'Token'}:
                continue
            with self.subTest(kind=node['kind']):
                corrupt = copy.deepcopy(export)
                corrupt['ast']['nodes'][i]['kind'] = 'UnknownSurface'
                self.assert_export_refused(corrupt, source, observation)
            if isinstance(node['kind'], str):
                with self.subTest(kind=node['kind'], mutation='unknown-payload'):
                    corrupt = copy.deepcopy(export)
                    corrupt['ast']['nodes'][i]['kind'] = {node['kind']: None}
                    self.assert_export_refused(corrupt, source, observation)

    def test_source_hash_observes_local_file_without_asserting_build_provenance(self):
        observation = self.run_source(MINIMAL)
        local_source = Path('host/parser/main.rs').resolve()
        self.assertEqual(observation['launcher_sha256'], digest(Path(LAUNCHER).read_bytes()))
        self.assertEqual(observation['launcher_source_sha256'], digest(local_source.read_bytes()))
        original_read = Path.read_bytes
        observed_bytes = b'local observed file, not the executed binary build input'

        def read_with_different_local_source(path):
            return observed_bytes if path.resolve() == local_source else original_read(path)

        # Change only the observed source-file read; execute the same real
        # pinned parser binary. No matching-build gate or inference is allowed.
        with patch.object(Path, 'read_bytes', read_with_different_local_source):
            changed = self.run_source(MINIMAL)
        self.assertEqual(changed['syntax']['disposition'], 'adapted')
        self.assertEqual(changed['launcher_sha256'], observation['launcher_sha256'])
        self.assertEqual(changed['launcher_source_sha256'], digest(observed_bytes))
        snapshot = strict_json(bytes.fromhex(changed['syntax']['input']['environment'][1]))
        self.assertEqual(snapshot['provenance']['launcher_sha256'], changed['launcher_sha256'])
        self.assertEqual(snapshot['provenance']['launcher_source_sha256'], digest(observed_bytes))

    def test_original_bytes_maps_bom_crlf_unicode_comments(self):
        source = b'\xef\xbb\xbf:: ' + '雪'.encode() + b'\r\ntheorem T: contradiction;\r\n'
        view = self.view(source)
        self.assertEqual(bytes.fromhex(view['source_bytes_hex']), source)
        self.assertEqual(b''.join(bytes.fromhex(t['bytes_hex']) for t in view['tokens']), source)
        self.assertEqual(view['tokens'][0]['class'], 'Bom')
        self.assertEqual(view['nodes'][0]['range'], [source.index(b'T:'), source.index(b'T:')+1])
        self.assertEqual(view['nodes'][-1]['range'], [0,len(source)])
        snapshot = strict_json(bytes.fromhex(view['environment'][1]))
        self.assertEqual(snapshot['upstream'], '22d63fd0673b9b00e589ef4c363f67ca350277ec')
        self.assertTrue(snapshot['coordinate_maps']['source_hex'])
        self.assertTrue(snapshot['coordinate_maps']['preprocessed_hex'])

    def test_comment_kinds_match_src01(self):
        # Chapter 2.9.1 spellings; independent SRC-01 classes, never generic Comment.
        comments = [(b':: line', 'SingleLine', 'LineComment'),
                    (b'::= block\r\n' + '雪'.encode() + b' =::', 'MultiLine', 'BlockComment'),
                    (b'::: documentation', 'Documentation', 'DocComment')]
        for raw, upstream_kind, tag in comments:
            source = b'\xef\xbb\xbf' + raw + b'\r\n' + MINIMAL
            with self.subTest(tag=tag):
                result = self.run_source(source)
                self.assertEqual(result['syntax']['disposition'], 'adapted')
                export = strict_json(bytes.fromhex(result['stdout_hex']))
                self.assertEqual(export['format'], 'host01/syntax-export-v2')
                # The pinned lexer includes the line ending in line/doc ranges.
                chunk = raw if tag == 'BlockComment' else raw + b'\r\n'
                self.assertEqual(export['comments'], [{'kind': upstream_kind, 'range': [3, 3+len(chunk)]}])
                view = result['syntax']['input']
                self.assertEqual(view['tokens'][1], {'class': tag, 'range': [3, 3+len(chunk)], 'bytes_hex': chunk.hex()})
                self.assertEqual(b''.join(bytes.fromhex(t['bytes_hex']) for t in view['tokens']), source)
                self.assertNotIn('Comment', {t['class'] for t in view['tokens']})
                self.check_cli(source, 'adapted')
        source = b'\r\n'.join(raw for raw, _, _ in comments) + b'\r\n' + MINIMAL
        view = self.view(source)
        self.assertEqual([t['class'] for t in view['tokens'] if t['class'].endswith('Comment')],
                         ['LineComment', 'BlockComment', 'DocComment'])

    def test_comment_export_requires_known_kind_and_range(self):
        source = b':: comment\n' + MINIMAL
        result = self.run_source(source)
        export = strict_json(bytes.fromhex(result['stdout_hex']))
        provenance = {k:result[k] for k in ('launcher_sha256','launcher_source_sha256','adapter_sha256')}
        for comments in ([[0, 10]], [{'range': [0, 10]}],
                         [{'kind': 'Comment', 'range': [0, 10]}],
                         [{'kind': None, 'range': [0, 10]}],
                         [{'kind': 'SingleLine', 'range': [0, len(source)+1]}]):
            with self.subTest(comments=comments):
                corrupt = copy.deepcopy(export)
                corrupt['comments'] = comments
                with self.assertRaises(BoundaryError):
                    adapt(json_bytes(corrupt), source, provenance)
        export['format'] = 'host01/syntax-export-v1'
        with self.assertRaisesRegex(BoundaryError, 'revision'):
            adapt(json_bytes(export), source, provenance)

    def test_compilation_unit_refuses_steps_and_unrepresented_code(self):
        for source in (b'thus contradiction;', b'let x be object;', b'x', b'iff', b'not contradiction',
                       b'assume A: contradiction;', b'A: contradiction;', MINIMAL + b' thus contradiction;'):
            with self.subTest(source=source):
                result = self.run_source(source)
                self.assertEqual(result['syntax']['disposition'], 'unsupported', result['syntax'])
                self.assertNotIn('input', result['syntax'])
                export = strict_json(bytes.fromhex(result['stdout_hex']))
                self.assertEqual(export['diagnostics'], [])
                self.assertEqual(export['source_hex'], source.hex())
                self.check_cli(source, 'unsupported')

    def test_empty_and_trivia_only_units_remain_representable(self):
        for source in (b'', b' \r\n\t', b':: comment\n', b'::= block =::\n', b'::: doc\n'):
            with self.subTest(source=source):
                view = self.view(source)
                self.assertEqual(len(view['nodes']), 1)
                self.assertEqual((view['nodes'][0]['sort'], view['nodes'][0]['kind'],
                                  view['nodes'][0]['children']), ('unit', 'Root', []))
                self.assertEqual(b''.join(bytes.fromhex(t['bytes_hex']) for t in view['tokens']), source)

    def test_nested_step_proofs_refused_for_assertions_and_conclusions(self):
        for step in (b'thus contradiction', b'thus A: contradiction', b'A: contradiction'):
            source = b'theorem T: contradiction proof ' + step + b' proof thus contradiction; end; end;'
            with self.subTest(step=step):
                result = self.run_source(source)
                self.assertEqual(result['syntax']['disposition'], 'unsupported')
                self.assertIn('step justification', result['syntax']['reason'])
                self.assertNotIn('input', result['syntax'])
                self.assertEqual(strict_json(bytes.fromhex(result['stdout_hex']))['diagnostics'], [])
                self.check_cli(source, 'unsupported')
        for source in (b'theorem T: contradiction proof A: contradiction; thus contradiction; end;',
                       b'lemma T: contradiction proof A: contradiction; thus contradiction by A; end;'):
            with self.subTest(flat=source):
                view = self.view(source)
                self.assertEqual(sum(n['kind'] == 'Proof' for n in view['nodes']), 1)
                steps = [n for n in view['nodes'] if n['kind'] in {'Assert', 'Thus'}]
                self.assertEqual(len(steps), 2)
                self.assertTrue(all(view['nodes'][n['children'][-1]]['kind'] in {'Missing', 'By'} for n in steps))

    def test_repeated_and_unresolved_citations_remain(self):
        source = b'theorem T: contradiction proof thus contradiction by Later,Later; end;'
        view = self.view(source)
        refs = [n for n in view['nodes'] if n['kind'] == 'LabelRef']
        self.assertEqual(len(refs), 2)
        self.assertNotEqual(refs[0]['range'], refs[1]['range'])
        self.assertEqual([bytes.fromhex(view['tokens'][n['anchors'][0]]['bytes_hex']) for n in refs], [b'Later',b'Later'])

    def test_invalid_diagnosed_recovered_and_missing_ast(self):
        for source in (b'end;', Path('tests/source/invalid_formula.miz').read_bytes(),
                       Path('tests/source/invalid_iff.miz').read_bytes(), b'theorem T: contradiction \x00;'):
            with self.subTest(source=source):
                result = self.run_source(source)
                self.assertEqual(result['syntax']['disposition'], 'syntax-error')
                self.assertNotIn('input', result['syntax'])
        # A diagnosed but unrecovered AST is equally refused.
        result = self.run_source(Path('tests/capabilities/invalid_return.miz').read_bytes())
        self.assertEqual(result['syntax']['disposition'], 'syntax-error')
        export = strict_json(bytes.fromhex(result['stdout_hex']))
        self.assertFalse(any(n['recovered'] for n in export['ast']['nodes']))

    def test_unsupported_does_not_choose_meaning_or_drop_syntax(self):
        for source in (b'theorem T: for x being object holds x is object;',
                       b'theorem T: for x, y being object holds x = y;',
                       b'theorem T: for x being object st x = x holds x = x;',
                       b'theorem T: contradiction iff contradiction;',
                       b'open theorem T: contradiction;',
                       b'theorem T: contradiction proof thus contradiction by M.T; end;'):
            with self.subTest(source=source):
                result = self.run_source(source)
                self.assertEqual(result['syntax']['disposition'], 'unsupported')
                self.assertNotIn('input', result['syntax'])
                self.assertEqual(strict_json(bytes.fromhex(result['stdout_hex']))['source_hex'], source.hex())
        # Imports without an explicit summary are a parser diagnostic, never searched.
        result = self.run_source(b'import M; theorem T: contradiction;')
        self.assertEqual(result['syntax']['disposition'], 'syntax-error')

    def test_export_corruption_refuses_conversion(self):
        result = self.run_source(MINIMAL)
        export = strict_json(bytes.fromhex(result['stdout_hex']))
        provenance = {k:result[k] for k in ('launcher_sha256','launcher_source_sha256','adapter_sha256')}
        mutations = [
            lambda x: x.update(format='unknown/v1'), lambda x: x.update(upstream='0'*40),
            lambda x: x.update(source_hex='00'), lambda x: x.update(extra=[]),
            lambda x: x['ast'].update(root=None), lambda x: x['ast'].update(token_nodes=[0,0]),
            lambda x: x['ast']['nodes'][0].update(range=[0,len(MINIMAL)+1]),
            lambda x: x['ast']['nodes'][0].update(children=[0]),
            lambda x: x['ast']['nodes'][0]['kind']['Token'].update(text='changed'),
            lambda x: x['ast']['nodes'][0]['kind']['Token'].update(text='\ud800'),
        ]
        for mutate in mutations:
            with self.subTest(mutate=mutate):
                corrupt = copy.deepcopy(export)
                mutate(corrupt)
                with self.assertRaises(BoundaryError):
                    adapt(json_bytes(corrupt), MINIMAL, provenance)
        for raw in (b'{', json_bytes(export)+b'{}', b'{"format":"x","format":"y"}'):
            with self.assertRaises(BoundaryError):
                adapt(raw, MINIMAL, provenance)

    def test_tool_identity_failure_and_failed_launcher(self):
        with self.assertRaisesRegex(BoundaryError, 'identity mismatch'):
            parse_source(MINIMAL, Path(LAUNCHER), '0'*64)
        result = parse_source(b'\xff', Path(LAUNCHER), SHA256)
        self.assertEqual(result['observation'], 'failed')
        self.assertNotIn('syntax', result)
        self.assertTrue(result['stderr_hex'])
        # Fault controls exercise failure reporting only; no fake syntax/runtime success.
        with patch('host.syntax_adapter.adapt', side_effect=RecursionError):
            result = parse_source(MINIMAL, Path(LAUNCHER), SHA256)
        self.assertEqual(result['observation'], 'incomplete')
        self.assertNotIn('syntax', result)
        with patch('host.wrapper.observe', return_value={'observation': 'completed', 'stdout_hex': '', 'stderr_hex': ''}):
            result = parse_source(MINIMAL, Path(LAUNCHER), SHA256)
        self.assertEqual(result['observation'], 'protocol-error')
        self.assertNotIn('syntax', result)


if __name__ == '__main__':
    unittest.main()
