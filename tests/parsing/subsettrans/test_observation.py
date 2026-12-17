"""#60. Compare one strict import observation to hand tables, as in test_candidates.

The expected trees are independent of the parser. Capture hashes, package paths
and cache keys identify this observation only. No evaluation of the Algorithms.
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
          ("Definition", 0, ("Parameters", 1, ("ParameterGroup", 2, 3, 4, 5, ("Type", 6)), 7),
           ("Pred", 8, ("LabelDecl", 9), 10, ("Pattern", 11, 12, 13), 14,
            ("Restricted", 15, ("QuantifierGroup", 16, 17, ("Type", 18)), 19,
             ("Apply", ("Var", 20), 21, ("Var", 22)), 23,
             ("Apply", ("Var", 24), 25, ("Var", 26))), 27), 28, 29))
T_TREE = ("Root", ("Import", 0, ("Path", 1, 2, 3), 4),
          ("Theorem", 5, ("LabelDecl", 6), 7,
           ("Restricted", 8, ("QuantifierGroup", 9, 10, 11, 12, 13, 14, ("Type", 15)), 16,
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


def partition(code, end_byte):
    """Preserve each code occurrence and reserve one row per intervening gap."""
    chunks = []
    end = 0
    for token in code:
        if end < token[2][0]:
            chunks.append(None)
        chunks.append(token)
        end = token[2][1]
    if end < end_byte:
        chunks.append(None)
    return chunks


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
        # Compare these arrays as JSON values with distinct number and
        # boolean spellings. Python list equality equates False, 0 and 0.0.
        preprocessing = ["mizar-frontend/preprocessed-source/v1", source.decode(), [], [], imports,
                         [["original", extent, extent]], []]
        self.assertEqual(json_bytes(strict_json(bytes(unit["preprocessing"]))),
                         json_bytes(preprocessing), "preprocessing")
        tokens = inventory(source, starts)
        self.assertEqual(json_bytes(unit["tokens"]), json_bytes(tokens), "lexical occurrences")
        schema, nodes, root, *rest = strict_json(bytes(unit["ast"]))
        self.assertEqual(schema, "mizar-syntax/surface-ast/v2")
        self.assertEqual(rest, [None, [], [], [], []])  # No expression root, trivia or skipped tokens.
        self.assertIs(type(root), int)
        self.assertEqual(root, len(nodes) - 1)
        for _, lo, hi, children, recovered in nodes:
            self.assertIs(recovered, False, "recovery")
            self.assertTrue(type(lo) is int and type(hi) is int, "integer endpoints")
            self.assertTrue(all(type(c) is int for c in children), "integer IDs")
        for i, (kind, word, span) in enumerate(tokens):
            self.assertEqual(nodes[i], [{"Token": {"kind": kind, "text": word}}, *span, [], False])
        # Root repeats the inventory as bookkeeping. Every other edge here is
        # a written child or a wrapper with a single, equal-span child.
        count = len(tokens)
        self.assertEqual(nodes[root], ["Root", 0, tokens[-1][2][1], [*range(count), root - 1], False])
        self.assertEqual(nodes[root - 1][0], "CompilationUnit", "root child")
        edges = []
        for i in range(count, root):
            children = nodes[i][3]
            self.assertTrue(children and all(0 <= c < i for c in children), "topology")
            edges.extend(children)
        self.assertEqual(sorted(edges), list(range(root - 1)), "occurrence ownership")
        self.check_slots(nodes, count, root, role)
        projected = self.project(nodes, count, root, role)
        self.assertEqual(projected, tree, "unresolved tree")
        return projected

    def check_slots(self, nodes, count, root, role):
        # E's two storage shapes only. Require the direct child even if
        # removing a wrapper would give the same projected tree and yield.
        universal = {"QuantifiedFormula": "Universal"}
        conjunction = {"BinaryFormula": {"connective": "And", "repeated": False}}
        segment = "PredicateApplication"
        builtin = "BuiltinPredicateApplication"
        token = None
        slots = {
            "CompilationUnit": ["ItemList"],
            "ItemList": ["DefinitionBlockItem"] if role == "definition" else ["ImportItem", "TheoremItem"],
            "DefinitionBlockItem": [token, "DefinitionParameter", "PredicateDefinition", token, token],
            "DefinitionParameter": [token, "QualifiedVariableSegment", token],
            "PredicateDefinition": [token, token, token, "PredicatePattern", token, "FormulaDefiniens", token],
            "PredicatePattern": [token, token, token],
            "FormulaDefiniens": ["FormulaExpression"],
            "FormulaExpression": [universal],
            "TypeExpression": ["TypeHead"],
            "TypeHead": [token],
            "TermReference": [token],
            "TermExpression": ["TermReference"],
            builtin: ["TermExpression", token, "TermExpression"],
            "ImportItem": [token, "ImportAliasDecl", token],
            "ImportAliasDecl": ["ModulePath"],
            "ModulePath": ["PathSegment", token, "PathSegment"],
            "PathSegment": [token],
            "TheoremItem": [token, token, token, "FormulaExpression", "JustificationClause", token],
            segment: ["PredicateSegment"],
            "PredicateSegment": ["TermExpression", "PredicateHead", "TermExpression"],
            "PredicateHead": ["QualifiedSymbol"],
            "QualifiedSymbol": ["PathSegment"],
            "JustificationClause": [token, "ReferenceList"],
            "ReferenceList": ["Reference"],
            "Reference": [token],
        }
        for kind, lo, hi, children, _ in nodes[count:root]:
            self.assertEqual([lo, hi], [nodes[children[0]][1], nodes[children[-1]][2]], "endpoints")
            self.assertTrue(all(nodes[l][2] <= nodes[r][1] for l, r in zip(children, children[1:])), "order")
            actual = [token if c < count else nodes[c][0] for c in children]
            if kind == universal:
                condition, body = (builtin, builtin) if role == "definition" else (conjunction, segment)
                expected = [token, "QuantifierVariableSegment", token, condition, token, body]
                self.assertEqual(actual[1:2], expected[1:2], "quantifier binder kind")
            elif kind == conjunction:
                self.assertIs(kind["BinaryFormula"]["repeated"], False, "ordinary conjunction")
                expected = [segment, token, segment]
            elif kind in ("QualifiedVariableSegment", "QuantifierVariableSegment"):
                self.assertEqual(actual[:-1], [token] * (len(children) - 1), "direct binder tokens")
                expected = [*actual[:-1], "TypeExpression"]
            else:
                self.assertIsInstance(kind, str)
                self.assertIn(kind, slots)
                expected = slots[kind]
                if kind == "DefinitionParameter":
                    self.assertEqual(actual[1:2], expected[1:2], "parameter binder kind")
            self.assertEqual(actual, expected, f"{kind} child slots")

    def project(self, nodes, count, root, role):
        """Collapse only the checked unary wrappers of this observation."""
        wrappers = {"CompilationUnit", "TypeExpression", "FormulaDefiniens", "FormulaExpression",
                    "TermExpression", "ImportAliasDecl", "QualifiedSymbol", "PredicateHead",
                    "PredicateApplication", "ReferenceList", "PathSegment"}
        names = {
            "ItemList": "Root", "DefinitionBlockItem": "Definition", "DefinitionParameter": "Parameters",
            "QualifiedVariableSegment": "ParameterGroup", "QuantifierVariableSegment": "QuantifierGroup",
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
            elif kind in wrappers:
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

    def test_theorem_substituted_binder_kind(self):
        ast = strict_json(bytes(self.syntax["theorem"]["ast"]))
        self.assertEqual(ast[1][38][0], "QuantifierVariableSegment")
        ast[1][38][0] = "QualifiedVariableSegment"
        self.refuses(ast, "quantifier binder kind")

    def test_definition_swapped_binder_kinds(self):
        unit = self.syntax["definition"]
        original = strict_json(bytes(unit["ast"]))
        parameter, quantifier = original[1][32][0], original[1][37][0]
        self.assertEqual((parameter, quantifier), ("QualifiedVariableSegment", "QuantifierVariableSegment"))
        # Also change each kind in isolation so neither check can mask the other.
        for changes, stage in (({32: quantifier, 37: parameter}, "parameter binder kind"),
                               ({32: quantifier}, "parameter binder kind"),
                               ({37: parameter}, "quantifier binder kind")):
            with self.subTest(changes=changes):
                ast = copy.deepcopy(original)
                for row, kind in changes.items():
                    ast[1][row][0] = kind
                unit["ast"] = list(json_bytes(ast))
                with self.assertRaisesRegex(AssertionError, stage):
                    self.check_unit("definition", DEFINITION, D_STARTS, D_TREE)

    def test_binder_wrapped_comma(self):
        # Move the type wrapper to the first comma as a PathSegment. Both
        # wrappers would disappear in projection, preserving the whole yield.
        ast = strict_json(bytes(self.syntax["theorem"]["ast"]))
        nodes = ast[1]
        nodes[36:38] = [["PathSegment", 45, 46, [10], False], nodes[36]]
        nodes[38][3][1] = 36
        self.refuses(ast, "direct binder tokens")

    def test_noninteger_coordinates(self):
        original = self.syntax["theorem"]
        for zero in (False, 0.0):
            for stage in ("preprocessing", "lexical occurrences", "integer endpoints", "integer IDs"):
                with self.subTest(zero=zero, stage=stage):
                    unit = self.syntax["theorem"] = copy.deepcopy(original)
                    if stage == "preprocessing":
                        pre = strict_json(bytes(unit["preprocessing"]))
                        pre[5][0][1][0] = zero
                        unit["preprocessing"] = list(json_bytes(pre))
                    elif stage == "lexical occurrences":
                        unit["tokens"][0][2][0] = zero
                    else:
                        ast = strict_json(bytes(unit["ast"]))
                        if stage == "integer endpoints":
                            ast[1][0][1] = zero
                        else:
                            ast[1][35][3][0] = zero
                        unit["ast"] = list(json_bytes(ast))
                    with self.assertRaisesRegex(AssertionError, stage):
                        self.check_unit("theorem", THEOREM, T_STARTS, T_TREE)

    def test_operand_ids_follow_parent_slots(self):
        # Exchange the two operand subtrees in storage only. Retarget both
        # edges of X c= Y, keeping the written order and all anchors.
        unit = self.syntax["theorem"]
        ast = strict_json(bytes(unit["ast"]))
        nodes = ast[1]
        nodes[39:41], nodes[44:46] = nodes[44:46], nodes[39:41]
        nodes[40][3], nodes[45][3] = [39], [44]
        nodes[46][3] = [45, 43, 40]
        unit["ast"] = list(json_bytes(ast))
        self.check_unit("theorem", THEOREM, T_STARTS, T_TREE)

    def test_citation_inside_formula(self):
        # Move By inside the universal, extending both formula spans.
        # Endpoints, topology, single ownership and terminal order survive.
        ast = strict_json(bytes(self.syntax["theorem"]["ast"]))
        nodes = ast[1]
        nodes[67:72] = nodes[69:72] + nodes[67:69]
        nodes[68][3], nodes[69][3] = [67], [28, 68]
        nodes[70][3].append(69)
        nodes[70][2] = nodes[71][2] = 106
        nodes[71][3] = [70]
        nodes[72][3] = [5, 6, 7, 71, 30]
        self.refuses(ast, "QuantifiedFormula.*child slots")

    def test_displaced_wrappers(self):
        # Retarget a unary wrapper to punctuation, bypassing it at its old
        # parent. The ordered terminals and projected trees stay identical.
        for role, source, starts, tree, cases in (
            ("definition", DEFINITION, D_STARTS, D_TREE, [
                (50, 51, 5, 51, 2, "PredicateDefinition"),
            ]),
            ("theorem", THEOREM, T_STARTS, T_TREE, [
                (31, 33, 0, 33, 1, "ModulePath"),
                (40, 46, 0, 72, 2, "PredicateSegment"),
                (43, 46, 1, 57, 1, "PredicateSegment"),
                (68, 72, 3, 72, 5, "TheoremItem"),
                (70, 71, 1, 71, 0, "JustificationClause"),
            ]),
        ):
            unit = self.syntax[role]
            original = strict_json(bytes(unit["ast"]))
            for wrapper, old, slot, new, target, parent in cases:
                with self.subTest(wrapper=wrapper, parent=parent):
                    ast = copy.deepcopy(original)
                    nodes = ast[1]
                    self.assertEqual(nodes[old][3][slot], wrapper)
                    original_child, = nodes[wrapper][3]
                    nodes[old][3][slot] = original_child
                    punctuation = nodes[new][3][target]
                    nodes[wrapper] = ["PathSegment", *nodes[punctuation][1:3], [punctuation], False]
                    nodes[new][3][target] = wrapper
                    self.assertEqual(self.project(nodes, len(starts), ast[2], role), tree)
                    unit["ast"] = list(json_bytes(ast))
                    with self.assertRaisesRegex(AssertionError, parent + " child slots"):
                        self.check_unit(role, source, starts, tree)

    def test_whole_fixture_coordinates(self):
        # Hand rows in one child-before-parent allocation. Each records the
        # first byte, exit (byte, significant), partition anchors and child IDs.
        # Read the corresponding fields from the two compared trees only.
        for role, source, starts, tree, size, expected in (
            ("definition", DEFINITION, D_STARTS, D_TREE, 55, [
                ("Type", 25, (28, 7), [11], []),
                ("ParameterGroup", 17, (28, 7), [4, 5, 7, 9], [0]),
                ("Parameters", 13, (29, 8), [2, 12], [1]),
                ("LabelDecl", 37, (46, 10), [16], []),
                ("Pattern", 48, (54, 14), [19, 21, 23], []),
                ("Type", 77, (83, 19), [33], []),
                ("QuantifierGroup", 69, (83, 19), [29, 31], [5]),
                ("Var", 87, (88, 21), [37], []),
                ("Var", 92, (93, 23), [41], []),
                ("Apply", 87, (93, 23), [39], [7, 8]),
                ("Var", 100, (101, 25), [45], []),
                ("Var", 105, (106, 27), [49], []),
                ("Apply", 100, (106, 27), [47], [10, 11]),
                ("Restricted", 65, (106, 27), [27, 35, 43], [6, 9, 12]),
                ("Pred", 32, (107, 28), [14, 17, 25, 50], [3, 4, 13]),
                ("Definition", 0, (112, 30), [0, 52, 53], [2, 14]),
                ("Root", 0, (113, 30), [], [15]),
            ]),
            ("theorem", THEOREM, T_STARTS, T_TREE, 54, [
                ("Path", 7, (17, 4), [2, 3, 4], []),
                ("Import", 0, (18, 5), [0, 5], [0]),
                ("LabelDecl", 27, (38, 7), [9], []),
                ("Type", 58, (61, 16), [24], []),
                ("QuantifierGroup", 44, (61, 16), [14, 15, 17, 18, 20, 22], [3]),
                ("Var", 65, (66, 18), [28], []),
                ("Var", 70, (71, 20), [32], []),
                ("Apply", 65, (71, 20), [30], [5, 6]),
                ("Var", 74, (75, 22), [36], []),
                ("Var", 79, (80, 24), [40], []),
                ("Apply", 74, (80, 24), [38], [8, 9]),
                ("And", 65, (80, 24), [34], [7, 10]),
                ("Var", 87, (88, 26), [44], []),
                ("Var", 92, (93, 28), [48], []),
                ("Apply", 87, (93, 28), [46], [12, 13]),
                ("Restricted", 40, (93, 28), [12, 26, 42], [4, 11, 14]),
                ("LabelRef", 97, (106, 30), [52], []),
                ("By", 94, (106, 30), [50], [16]),
                ("Theorem", 19, (107, 31), [7], [2, 15, 17]),
                ("Root", 0, (107, 31), [], [1, 18]),
            ]),
        ):
            with self.subTest(role=role):
                compared = self.check_unit(role, source, starts, tree)
                code = self.syntax[role]["tokens"]
                chunks = partition(code, len(source))
                self.assertEqual(len(chunks), size)
                ids = [i for i, token in enumerate(chunks) if token is not None]
                rows, terminals = [], []

                def visit(node):
                    tag, *parts = node
                    start = len(terminals)
                    anchors, children = [], []
                    for part in parts:
                        if isinstance(part, tuple):
                            children.append(visit(part))
                        else:
                            terminals.append(part)
                            anchors.append(ids[part])
                    # SRC-01 Theorem retains ':' and ';' only in the yield.
                    if tag == "Theorem":
                        anchors = anchors[:1]
                    end = len(source) if tag == "Root" else code[terminals[-1]][2][1]
                    rows.append((tag, code[terminals[start]][2][0], (end, len(terminals)), anchors, children))
                    return len(rows) - 1

                visit(compared)
                self.assertEqual(terminals, list(range(len(code))))
                self.assertEqual(rows, expected)

                # Source projections for spellings.miz and walk.miz. Check all
                # Var anchors and the complete direct terminals in each group.
                # Keep the use and declaration inventories separate.
                def at(anchor):
                    _, word, (lo, hi) = chunks[anchor]
                    self.assertEqual(source[lo:hi], word.encode("ascii"))
                    return source[lo:hi]

                uses = [(u, a, at(a)) for u, (tag, _, _, anchors, _) in enumerate(rows)
                        if tag == "Var" for a in anchors]
                groups = [(u, [at(a) for a in anchors], children)
                          for u, (tag, _, _, anchors, children) in enumerate(rows)
                          if tag in {"ParameterGroup", "QuantifierGroup"}]
                if role == "definition":
                    self.assertEqual(uses, [(7, 37, b"x"), (8, 41, b"X"),
                                            (10, 45, b"x"), (11, 49, b"Y")])
                    self.assertEqual(groups, [(1, [b"X", b",", b"Y", b"be"], [0]),
                                              (6, [b"x", b"being"], [5])])
                else:
                    self.assertEqual(uses, [(5, 28, b"X"), (6, 32, b"Y"), (8, 36, b"Y"),
                                            (9, 40, b"Z"), (12, 44, b"X"), (13, 48, b"Z")])
                    self.assertEqual(groups, [(4, [b"X", b",", b"Y", b",", b"Z", b"being"], [3])])

    def test_group_fixture_coordinates(self):
        # Read back the three parent slots from the very trees compared above.
        definition = self.check_unit("definition", DEFINITION, D_STARTS, D_TREE)[1]
        theorem = self.check_unit("theorem", THEOREM, T_STARTS, T_TREE)[2]
        for role, parent, start, stop, anchors, prefix, delimiter in (
            ("definition", definition[2], (13, 1), (28, 7), [2, 4, 5, 7, 9, 11], b"let X, Y be set", b";"),
            ("definition", definition[3][6], (65, 15), (83, 19), [27, 29, 31, 33], b"for x being object", b" "),
            ("theorem", theorem[4], (40, 8), (61, 16), [12, 14, 15, 17, 18, 20, 22, 24],
             b"for X, Y, Z being set", b" "),
        ):
            with self.subTest(prefix=prefix):
                b, k = start
                h, end = stop
                unit = self.syntax[role]
                code = unit["tokens"]
                chunks = partition(code, len(self.syntax[role]["original"]))
                keyword, group = parent[1:3]
                occurrences = [keyword, *group[1:-1], group[-1][1]]
                self.assertEqual(occurrences, list(range(k, end)))
                self.assertEqual((code[k][2][0], code[end - 1][2][1]), (b, h))
                self.assertEqual(bytes(unit["original"][b:h + 1]), prefix + delimiter)
                for anchor, occurrence in zip(anchors, occurrences, strict=True):
                    self.assertIs(chunks[anchor], code[occurrence])

    def test_head_fixture_coordinates(self):
        # One Space row per nonempty gap. Check the hand call sites against
        # both ledgers, without evaluating the Algorithm or its postcondition.
        for role, sites in (
            ("definition", [(88, 21, 39, "in"), (101, 25, 47, "in")]),
            ("theorem", [(66, 18, 30, "c="), (75, 22, 38, "c="), (88, 26, 46, "c=")]),
        ):
            code = self.syntax[role]["tokens"]
            chunks = partition(code, len(self.syntax[role]["original"]))
            for b, k, anchor, spelling in sites:
                self.assertIs(chunks[anchor], code[k])
                self.assertEqual(code[k - 1][2][1], b)
                self.assertEqual(code[k][1:], [spelling, [b + 1, b + 3]])

    def check_environment(self, summary, *,
                          base="path+file:///tmp/mizar-imports-682172-strict_import_formal_export/",
                          client_key=348333201790459135):
        # Only the imported lexical contribution, never an elaborated choice.
        for role, source, package, module, lexical_key in (
            ("definition", DEFINITION, "v1#base@1.0.0", "subset", 10890811474686452060),
            ("theorem", THEOREM, "app#1.0.0", "client", client_key),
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
        self.assertIs(type(shape["export_rank"]), int, "export rank")
        for bound in ("minimum", "maximum"):
            self.assertIs(type(shape["arity"][bound]), int, "predicate arity")
        self.assertEqual(shape, {"spelling": "c=", "kind": "Predicate", "operator": None,
                                 "arity": {"minimum": 2, "maximum": 2}, "export_rank": 0})

    def test_import_environment(self):
        contract = strict_json(bytes(self.export["production"]["definition"]["contract"]))
        self.check_environment(contract["summary"])
        for field, value, stage in (("export_rank", False, "export rank"),
                                    ("arity", {"minimum": 2.0, "maximum": 2}, "predicate arity"),
                                    ("arity", {"minimum": 2, "maximum": 2.0}, "predicate arity")):
            with self.subTest(field=field, value=value):
                changed = copy.deepcopy(contract["summary"])
                entry = changed["lexical_summary"]["contributions"][0]
                payload = strict_json(entry["payload"].encode())
                payload[1][field] = value
                entry["payload"] = json_bytes(payload).decode()
                with self.assertRaisesRegex(AssertionError, stage):
                    self.check_environment(changed)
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
        self.refuses(ast, "BinaryFormula.*child slots")
