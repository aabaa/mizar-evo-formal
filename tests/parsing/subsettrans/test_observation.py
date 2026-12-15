"""#60. Compare one strict import observation to hand tables, as in test_candidates.

The expected trees are independent of the parser. Capture hashes, package paths
and cache keys identify this observation only. No evaluation of the Algorithm.
"""
import copy
import gzip
from pathlib import Path
import unittest

from host.syntax_adapter import fields
from host.wrapper import digest, json_bytes, strict_json

HERE = Path(__file__).parent
# Exact fixture strings in upstream #88. The client's last byte is a semicolon.
DEFINITION = b"""definition
  let X, Y be set;
  pred SubsetDef: X c= Y means
    for x being object st x in X holds x in Y;
end;
"""
THEOREM = (b"import old.subset;\n"
           b"theorem SubsetTrans: for X, Y, Z being set st X c= Y & Y c= Z holds X c= Z by SubsetDef;")

# Significant occurrence numbers, including all separators. Unresolved notation
# "Apply" carries the written head between its two operand occurrences.
D_TREE = ("Root",
          ("Definition", 0, ("Parameters", 1, ("Group", 2, 3, 4, 5, ("Type", 6)), 7),
           ("Pred", 8, ("LabelDecl", 9), 10, ("Pattern", 11, 12, 13), 14,
            ("Restricted", 15, ("Group", 16, 17, ("Type", 18)), 19,
             ("Apply", ("Var", 20), 21, ("Var", 22)), 23,
             ("Apply", ("Var", 24), 25, ("Var", 26))), 27), 28, 29))
T_TREE = ("Root", ("Import", 0, ("Path", 1, 2, 3), 4),
          ("Theorem", 5, ("LabelDecl", 6), 7,
           ("Restricted", 8, ("Group", 9, 10, 11, 12, 13, 14, ("Type", 15)), 16,
            ("And", ("Apply", ("Var", 17), 18, ("Var", 19)), 20,
             ("Apply", ("Var", 21), 22, ("Var", 23))), 24,
            ("Apply", ("Var", 25), 26, ("Var", 27))),
           ("By", 28, ("LabelRef", 29)), 30))

# Hand boundaries in original bytes. No lexer or splitting of source words.
D_STARTS = [0, 13, 17, 18, 20, 22, 25, 28, 32, 37, 46, 48, 50, 53, 55,
            65, 69, 71, 77, 84, 87, 89, 92, 94, 100, 102, 105, 106, 108, 111]
T_STARTS = [0, 7, 10, 11, 17, 19, 27, 38, 40, 44, 45, 47, 48, 50, 52, 58,
            62, 65, 67, 70, 72, 74, 76, 79, 81, 87, 89, 92, 94, 97, 106]


def inventory(source, starts):
    rows = []
    for lo, limit in zip(starts, starts[1:] + [len(source)]):
        word = source[lo:limit].rstrip(b" \n").decode("ascii")
        if word in {"X", "Y", "Z", "x", "old", "subset", "SubsetDef", "SubsetTrans"}:
            kind = "Identifier"
        elif word in {",", ".", ":", ";", "&"}:
            kind = "ReservedSymbol"
        elif word == "c=":
            kind = "UserSymbol"
        else:
            kind = "ReservedWord"
        rows.append([kind, word, [lo, lo + len(word)]])
    return rows


def stored(name):
    return gzip.decompress((HERE / (name + ".json.gz")).read_bytes())


class SubsetTrans(unittest.TestCase):
    def setUp(self):
        self.export = strict_json(stored("export"))
        self.syntax = self.export["syntax"]

    def test_separate_capture_identities(self):
        self.assertEqual(digest(stored("export")),
                         "f4659e3f5c4ebce907d3a9dbbda2e5856671ea5ebdc3eda9fe9b8fbacc48db57")
        self.assertEqual(digest(stored("receipt")),
                         "59fd3546843c14df3c337bddaf4984802f631a06ec8bc6fcfcc9ce7c4a2d9276")
        self.assertEqual(self.export["schema"], "imported-source-sequent/v1")
        self.assertEqual(set(self.syntax), {"definition", "theorem"})
        self.assertEqual(strict_json(stored("receipt"))["schema"], "imported-source-sequent-validity/v1")

    def check_unit(self, role, source, starts, tree):
        unit = self.syntax[role]
        fields(unit, "original source_unit preprocessing tokens ast cache_keys")
        self.assertEqual(bytes(unit["original"]), source, "original bytes")
        imports = [] if role == "definition" else [
            [["old.subset", None, ["old", "subset"], [[7, 17]], [7, 17]], None, [7, 17]]]
        extent = [0, len(source)]
        self.assertEqual(strict_json(bytes(unit["preprocessing"])),
                         ["mizar-frontend/preprocessed-source/v1", source.decode(), [], [], imports,
                          [["original", extent, extent]], []], "preprocessing")
        tokens = inventory(source, starts)
        self.assertEqual(unit["tokens"], tokens, "lexical occurrences")
        schema, nodes, root, *rest = strict_json(bytes(unit["ast"]))
        self.assertEqual(schema, "mizar-syntax/surface-ast/v2")
        self.assertEqual(rest, [None, [], [], [], []])  # No expression root, trivia or skipped tokens.
        self.assertEqual(root, len(nodes) - 1)
        for i, (kind, word, span) in enumerate(tokens):
            self.assertEqual(nodes[i], [{"Token": {"kind": kind, "text": word}}, *span, [], False])
        # Root repeats the inventory as bookkeeping. Every other edge here is
        # a written child or a wrapper with a single, equal-span child.
        count = len(tokens)
        self.assertEqual(nodes[root], ["Root", 0, tokens[-1][2][1], [*range(count), root - 1], False])
        edges = []
        for i in range(count, root):
            _, _, _, children, recovered = nodes[i]
            self.assertIs(recovered, False, "recovery")
            self.assertTrue(children and all(type(c) is int and 0 <= c < i for c in children), "topology")
            edges.extend(children)
        self.assertEqual(sorted(edges), list(range(root - 1)), "occurrence ownership")
        for _, lo, hi, children, _ in nodes[count:root]:
            self.assertEqual([lo, hi], [nodes[children[0]][1], nodes[children[-1]][2]], "endpoints")
            self.assertTrue(all(nodes[l][2] <= nodes[r][1] for l, r in zip(children, children[1:])), "order")
        self.assertEqual(self.project(nodes, count, root, role), tree, "unresolved tree")

    def project(self, nodes, count, root, role):
        """Test-only syntax projection of the two observed storage shapes."""
        wrappers = {
            "CompilationUnit": "ItemList", "TypeExpression": "TypeHead",
            "FormulaDefiniens": "FormulaExpression", "FormulaExpression": {"QuantifiedFormula": "Universal"},
            "TermExpression": "TermReference", "ImportAliasDecl": "ModulePath",
            "QualifiedSymbol": "PathSegment", "PredicateHead": "QualifiedSymbol",
            "PredicateApplication": "PredicateSegment", "ReferenceList": "Reference",
        }
        names = {
            "ItemList": "Root", "DefinitionBlockItem": "Definition", "DefinitionParameter": "Parameters",
            "QualifiedVariableSegment": "Group", "QuantifierVariableSegment": "Group",
            "TypeHead": "Type", "PredicatePattern": "Pattern", "PredicateDefinition": "Pred",
            "TermReference": "Var",
            "ImportItem": "Import", "ModulePath": "Path", "TheoremItem": "Theorem",
            "JustificationClause": "By", "Reference": "LabelRef",
        }
        # This storage distinction carries no authority to resolve either head.
        names["BuiltinPredicateApplication" if role == "definition" else "PredicateSegment"] = "Apply"
        view = list(range(count))
        for kind, _, _, children, _ in nodes[count:root]:
            parts = [view[c] for c in children]
            if kind == {"QuantifiedFormula": "Universal"}:
                tag = "Restricted"
            elif kind == {"BinaryFormula": {"connective": "And", "repeated": False}}:
                tag = "And"
            elif not isinstance(kind, str):
                self.fail(f"unsupported surface {kind}")
            elif kind == "PathSegment" or kind in wrappers:
                self.assertEqual(len(parts), 1, "wrapper")
                if kind == "PathSegment":
                    self.assertLess(children[0], count)
                else:
                    self.assertEqual(nodes[children[0]][0], wrappers[kind], "wrapper role")
                view.append(parts[0])
                continue
            else:
                self.assertIn(kind, names)
                tag = names[kind]
            if tag in {"Pred", "Theorem"}:
                parts[1] = ("LabelDecl", parts[1])
            view.append((tag, *parts))
        return view[-1]

    def test_both_units(self):
        self.check_unit("definition", DEFINITION, D_STARTS, D_TREE)
        self.check_unit("theorem", THEOREM, T_STARTS, T_TREE)

    def test_head_fixture_coordinates(self):
        # One Space row per nonempty gap. Check the hand call sites against
        # both ledgers, without evaluating the Algorithm or its postcondition.
        for role, sites in (
            ("definition", [(88, 21, 39, "in"), (101, 25, 47, "in")]),
            ("theorem", [(66, 18, 30, "c="), (75, 22, 38, "c="), (88, 26, 46, "c=")]),
        ):
            code = self.syntax[role]["tokens"]
            chunks = []
            end = 0
            for token in code:
                if end < token[2][0]:
                    chunks.append(None)
                chunks.append(token)
                end = token[2][1]
            for b, k, anchor, spelling in sites:
                self.assertIs(chunks[anchor], code[k])
                self.assertEqual(code[k - 1][2][1], b)
                self.assertEqual(code[k][1:], [spelling, [b + 1, b + 3]])

    def check_environment(self, summary):
        # Only the imported lexical contribution, never an elaborated choice.
        base = "path+file:///tmp/mizar-imports-682172-strict_import_formal_export/"
        for role, source, package, module, lexical_key in (
            ("definition", DEFINITION, "v1#base@1.0.0", "subset", 10890811474686452060),
            ("theorem", THEOREM, "app#1.0.0", "client", 348333201790459135),
        ):
            unit = self.syntax[role]
            keys = strict_json(bytes(unit["cache_keys"]))
            identity = [base + package, module, "src/" + module + ".miz"]
            self.assertEqual(keys[1][1:4], identity, "source identity")
            self.assertEqual(keys[1][5], "2026")
            self.assertEqual(keys[3], ["mizar-frontend/active-lexical-environment-cache-key/v1",
                                       lexical_key], "lexical key")
            self.assertEqual(keys[4][2], lexical_key)
            self.assertEqual(keys[5][2], "mizar-parser/surface-ast-v36")
            # Original disk fields, including the absent loading-map tag.
            disk = [s.encode() for s in identity] + [b"2026", source, bytes(keys[1][4]), b"\0"]
            self.assertEqual(bytes(unit["source_unit"]), b"mizar-frontend-source-disk-v1" + b"".join(
                len(f).to_bytes(8, "little") + f for f in disk), "disk fields")
        provider = {"language_edition": "2026", "lockfile_identity": None, "module_path": "subset",
                    "package_id": base + "v1#base@1.0.0", "package_version": "1.0.0"}
        self.assertEqual(summary["module"], provider, "provider")
        contributions = summary["lexical_summary"]["contributions"]
        self.assertEqual(len(contributions), 1)
        entry = contributions[0]
        self.assertEqual(entry["kind"], "exported-symbol")
        schema, shape = strict_json(entry["payload"].encode())
        self.assertEqual(schema, "mizar-lexer/exported-symbol/v1")
        self.assertEqual(strict_json(shape.pop("source_module").encode()), provider)
        self.assertEqual(strict_json(shape.pop("symbol_id").encode()), [provider, entry["key"]])
        self.assertEqual(shape, {"spelling": "c=", "kind": "Predicate", "operator": None,
                                 "arity": {"minimum": 2, "maximum": 2}, "export_rank": 0})

    def test_import_environment(self):
        contract = strict_json(bytes(self.export["production"]["definition"]["contract"]))
        self.check_environment(contract["summary"])
        changed = copy.deepcopy(contract["summary"])
        changed["module"]["package_id"] = changed["module"]["package_id"].replace(
            "/v1#base@1.0.0", "/v2#base@2.0.0")
        with self.assertRaisesRegex(AssertionError, "provider"):
            self.check_environment(changed)
        keys = strict_json(bytes(self.syntax["theorem"]["cache_keys"]))
        keys[3][1] = keys[4][2] = 10890811474686452060  # Use provider's key for the client.
        self.syntax["theorem"]["cache_keys"] = list(json_bytes(keys))
        with self.assertRaisesRegex(AssertionError, "lexical key"):
            self.check_environment(contract["summary"])

    def test_definition_wrong_map_and_missing_child(self):
        unit = self.syntax["definition"]
        original = unit["preprocessing"]
        pre = strict_json(bytes(original))
        pre[5][0][2][1] = 112  # Drop the trailing LF from the original map.
        unit["preprocessing"] = list(json_bytes(pre))
        with self.assertRaisesRegex(AssertionError, "preprocessing"):
            self.check_unit("definition", DEFINITION, D_STARTS, D_TREE)
        unit["preprocessing"] = original
        ast = strict_json(bytes(unit["ast"]))
        ast[1][48][3].remove(42)  # Remove the restriction, retaining its storage.
        unit["ast"] = list(json_bytes(ast))
        with self.assertRaisesRegex(AssertionError, "occurrence ownership"):
            self.check_unit("definition", DEFINITION, D_STARTS, D_TREE)

    def test_source_and_lexical_mutations(self):
        unit = self.syntax["theorem"]
        for changed in (THEOREM.replace(b"old.", b"modern."), THEOREM + b";"):
            unit["original"] = list(changed)
            with self.assertRaisesRegex(AssertionError, "original bytes"):
                self.check_unit("theorem", THEOREM, T_STARTS, T_TREE)
        unit["original"] = list(THEOREM)
        unit["tokens"][18:19] = [["Identifier", "c", [67, 68]], ["ReservedSymbol", "=", [68, 69]]]
        with self.assertRaisesRegex(AssertionError, "lexical occurrences"):
            self.check_unit("theorem", THEOREM, T_STARTS, T_TREE)
        self.syntax["definition"]["tokens"][21:22] = [
            ["Identifier", "i", [89, 90]], ["Identifier", "n", [90, 91]]]
        with self.assertRaisesRegex(AssertionError, "lexical occurrences"):
            self.check_unit("definition", DEFINITION, D_STARTS, D_TREE)

    def test_missing_duplicate_swapped_and_recovered(self):
        unit = self.syntax["theorem"]
        original = strict_json(bytes(unit["ast"]))
        for row, children in [(38, [9, 11, 12, 13, 14, 37]), (38, [9, 10, 10, 11, 12, 13, 14, 37]),
                              (57, [47, 20]), (57, [47, 20, 56, 56])]:
            with self.subTest(row=row, children=children):
                ast = copy.deepcopy(original)
                ast[1][row][3] = children
                self.refuses(ast, "occurrence ownership")
        ast = copy.deepcopy(original)
        ast[1][44][3], ast[1][48][3] = [21], [19]  # The two Y occurrences.
        self.refuses(ast, "endpoints")
        original[1][57][4] = True
        self.refuses(original, "recovery")

    def refuses(self, ast, stage):
        self.syntax["theorem"]["ast"] = list(json_bytes(ast))
        with self.assertRaisesRegex(AssertionError, stage):
            self.check_unit("theorem", THEOREM, T_STARTS, T_TREE)

    def test_same_yield_wrong_grouping(self):
        # Inject (X c= (Y & Y)) c= Z without changing a single terminal or
        # adding parentheses. All edges stay backward, ordered and single-use.
        ast = strict_json(bytes(self.syntax["theorem"]["ast"]))
        n = ast[1]
        n[46:50] = [n[48], ["TermExpression", 74, 75, [46], False],
                    [n[57][0], 70, 75, [45, 20, 47], False],
                    ["PredicateSegment", 65, 75, [40, 43, 48], False]]
        n[55:58] = [["PredicateApplication", 65, 75, [49], False],
                    ["PredicateSegment", 65, 80, [55, 52, 54], False],
                    ["PredicateApplication", 65, 80, [56], False]]
        yields = []
        for i, row in enumerate(n[:-1]):
            yields.append([i] if i < 31 else [t for c in row[3] for t in yields[c]])
        self.assertEqual(yields[-1], list(range(31)))
        self.refuses(ast, "unresolved tree")
