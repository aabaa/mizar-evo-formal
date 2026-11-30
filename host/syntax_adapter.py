"""Separately versioned syntax representation conversion; never resolution.

The result is an inspectable SRC-01 field view, not a runtime set-value codec.
Unknown or unrepresentable surfaces refuse the entire conversion.
"""
from __future__ import annotations

import re

from host.wrapper import BoundaryError, SPEC, digest, json_bytes, strict_json

EXPORT = "host01/syntax-export-v2"
VIEW = "host01/src01-view-v1"


class UnsupportedSyntax(Exception):
    pass


def fields(value, names):
    if not isinstance(value, dict) or set(value) != set(names.split()):
        raise BoundaryError("syntax export fields mismatch")


def kind(node):
    value = node["kind"]
    if isinstance(value, str):
        return value, None
    if isinstance(value, dict) and len(value) == 1:
        return next(iter(value.items()))
    raise BoundaryError("malformed syntax kind")


class Conversion:
    def __init__(self, export, source):
        self.source = source
        self.upstream = export["ast"]["nodes"]
        self.nodes = []
        self.tokens = []
        self.anchors = {}
        # Export-local IDs, not SRC-01 anchors or byte ranges. Inventory/root
        # references are bookkeeping; only selected syntax paths consume tokens.
        self.consumed = set()
        self.token_ids = export["ast"]["token_nodes"]
        pieces = []
        for index in export["ast"]["token_nodes"]:
            node = self.node(index)
            k, token = kind(node)
            fields(token, "kind text")
            if k != "Token" or token["kind"] not in {"Identifier", "ReservedWord", "ReservedSymbol"}:
                raise UnsupportedSyntax("non-S0 token")
            start, end = node["range"]
            if source[start:end] != token["text"].encode("utf-8"):
                raise BoundaryError("token/original-byte mismatch")
            pieces.append((start, end, "Code", index))
        comment_classes = {"SingleLine": "LineComment", "MultiLine": "BlockComment",
                           "Documentation": "DocComment"}
        for comment in export["comments"]:
            fields(comment, "kind range")
            if not isinstance(comment["kind"], str) or comment["kind"] not in comment_classes:
                raise BoundaryError("unknown exported comment kind")
            span = comment["range"]
            self.span(span)
            pieces.append((*span, comment_classes[comment["kind"]], None))
        position = 0
        for start, end, tag, index in sorted(pieces):
            if start < position or end <= start:
                raise BoundaryError("overlapping/empty exported token or comment")
            if start > position:
                self.gap(position, start)
            if index is not None:
                self.anchors[index] = len(self.tokens)
            self.chunk(start, end, tag)
            position = end
        if position < len(source):
            self.gap(position, len(source))

    def span(self, span):
        if (not isinstance(span, list) or len(span) != 2 or
                any(type(x) is not int for x in span) or not 0 <= span[0] <= span[1] <= len(self.source)):
            raise BoundaryError("invalid original-byte range")

    def node(self, index):
        if type(index) is not int or not 0 <= index < len(self.upstream):
            raise BoundaryError("invalid export-local node index")
        return self.upstream[index]

    def chunk(self, start, end, tag):
        self.tokens.append({"range": [start, end], "class": tag,
                            "bytes_hex": self.source[start:end].hex()})

    def gap(self, start, end):
        if start == 0 and self.source.startswith(b"\xef\xbb\xbf") and end >= 3:
            self.chunk(0, 3, "Bom")
            start = 3
        if start < end:
            if any(b not in b" \t\r\n\v\f" for b in self.source[start:end]):
                raise UnsupportedSyntax("unexported non-whitespace original bytes")
            self.chunk(start, end, "Space")

    def token(self, index, spelling=None, identifier=False):
        node = self.node(index)
        k, value = kind(node)
        if (k != "Token" or index not in self.anchors or
                (spelling is not None and value["text"] != spelling) or
                (identifier and value["kind"] != "Identifier")):
            raise UnsupportedSyntax("unexpected token in syntax view")
        if index in self.consumed:
            raise BoundaryError(f"duplicate syntactic use of code-token ID {index}")
        self.consumed.add(index)
        return self.anchors[index]

    def surface(self, index, expected=None):
        """Check the selected representation, without consuming its range."""
        node = self.node(index)
        k, _ = kind(node)
        variants = {"FormulaConstant", "PrefixFormula", "BinaryFormula", "QuantifiedFormula"}
        if (expected is not None and k not in expected) or (k not in variants and node["kind"] != k):
            raise UnsupportedSyntax("unexpected syntax surface: " + k)
        previous = node["range"][0]
        for child in node["children"]:
            start, end = self.node(child)["range"]
            if start < previous or end > node["range"][1]:
                raise BoundaryError("unordered/overlapping/out-of-parent syntax children")
            previous = end
        return node

    def add(self, sort, tag, span, anchors=(), children=()):
        index = len(self.nodes)
        self.nodes.append({"sort": sort, "kind": tag, "range": list(span),
                           "anchors": list(anchors), "children": list(children), "detail_hex": ""})
        return index

    def leaf_label(self, index, reference=False):
        anchor = self.token(index, identifier=True)
        return self.add("reference" if reference else "label", "LabelRef" if reference else "LabelDecl",
                        self.node(index)["range"], [anchor])

    def bindings(self, segments, segment_kind):
        if not segments:
            raise UnsupportedSyntax("missing explicit binder segments")
        children = []
        for segment in segments:
            node = self.surface(segment, {segment_kind})
            c = node["children"]
            if len(c) != 3:
                raise UnsupportedSyntax("implicit or multi-variable binder")
            a = self.token(c[0], identifier=True)
            b = self.token(c[1])
            if self.source[slice(*self.node(c[1])["range"])] not in {b"be", b"being"}:
                raise UnsupportedSyntax("unsupported binder qualifier")
            self.surface(c[2], {"TypeExpression"})
            t = self.convert(c[2])
            children.append(self.add("binding", "Binder", node["range"], [a, b], [t]))
        return self.add("bindings", "BinderList",
                        [self.node(segments[0])["range"][0], self.node(segments[-1])["range"][1]], children=children)

    def proposition(self, index):
        node = self.surface(index, {"Proposition"})
        c = node["children"]
        if len(c) == 3:
            label = self.leaf_label(c[0])
            self.token(c[1], ":")
            return [label, self.convert(c[2], expected="formula")]
        if len(c) == 1:
            return [self.convert(c[0], expected="formula")]
        raise UnsupportedSyntax("unsupported proposition")

    def missing(self, offset):
        return self.add("justification", "Missing", [offset, offset])

    def convert(self, index, parent=None, expected=None):
        result = self.convert_surface(index, parent)
        if expected is not None and self.nodes[result]["sort"] != expected:
            raise UnsupportedSyntax("unexpected converted syntax sort: expected " + expected)
        return result

    def convert_surface(self, index, parent):
        node = self.surface(index)
        k, data = kind(node)
        c, span = node["children"], node["range"]
        if k in {"FormulaExpression", "TermExpression", "StatementItem"} and len(c) == 1:
            sort = {"FormulaExpression": "formula", "TermExpression": "term", "StatementItem": "step"}[k]
            return self.convert(c[0], parent, expected=sort)
        if k == "TypeExpression" and len(c) == 1:
            head = self.surface(c[0], {"TypeHead"})
            if len(head["children"]) != 1:
                raise UnsupportedSyntax("non-object type syntax")
            a = self.token(head["children"][0], "object")
            return self.add("type", "Object", span, [a])
        if k == "TermReference" and len(c) == 1:
            return self.add("term", "Var", span, [self.token(c[0], identifier=True)])
        if k in {"ParenthesizedTerm", "ParenthesizedFormula"} and len(c) == 3:
            a, b = self.token(c[0], "("), self.token(c[2], ")")
            child = self.convert(c[1], k, expected="term" if k == "ParenthesizedTerm" else "formula")
            return self.add("term" if k == "ParenthesizedTerm" else "formula",
                            "TermParen" if k == "ParenthesizedTerm" else "FormulaParen", span, [a, b], [child])
        if k == "BuiltinPredicateApplication" and len(c) == 3:
            a = self.token(c[1])
            op = self.source[slice(*self.node(c[1])["range"])]
            if op not in {b"=", b"<>"}:
                raise UnsupportedSyntax("non-S0 builtin predicate")
            children = [self.convert(c[0], expected="term"), self.convert(c[2], expected="term")]
            return self.add("formula", "Eq" if op == b"=" else "Neq", span, [a], children)
        if k == "FormulaConstant" and data == "Contradiction" and len(c) == 1:
            return self.add("formula", "False", span, [self.token(c[0], "contradiction")])
        if k == "PrefixFormula" and data == "Not" and len(c) == 2:
            a, child = self.token(c[0], "not"), self.convert(c[1], expected="formula")
            return self.add("formula", "Not", span, [a], [child])
        if k == "BinaryFormula" and len(c) == 3:
            fields(data, "connective repeated")
            table = {"And": ("And", "&"), "Or": ("Or", "or"), "Implies": ("Imp", "implies"), "Iff": ("Iff", "iff")}
            if data["connective"] not in table or data["repeated"] is not False:
                raise UnsupportedSyntax("unknown/repeated connective")
            tag, op = table[data["connective"]]
            if tag == "Iff" and parent != "ParenthesizedFormula":
                raise UnsupportedSyntax("S0 requires parenthesized iff")
            a = self.token(c[1], op)
            children = [self.convert(c[0], expected="formula"), self.convert(c[2], expected="formula")]
            return self.add("formula", tag, span, [a], children)
        if k == "QuantifiedFormula" and data in {"Universal", "Existential"} and len(c) >= 4 and len(c) % 2 == 0:
            a = self.token(c[0], "for" if data == "Universal" else "ex")
            b = self.token(c[-2], "holds" if data == "Universal" else "st")
            segments = c[1:-2:2]
            for comma in c[2:-2:2]:
                self.token(comma, ",")
            children = [self.bindings(segments, "QuantifierVariableSegment"), self.convert(c[-1], expected="formula")]
            return self.add("formula", "All" if data == "Universal" else "Ex", span, [a, b], children)
        if k in {"TheoremItem", "LemmaItem"} and len(c) in {5, 6}:
            a = self.token(c[0], "theorem" if k == "TheoremItem" else "lemma")
            label = self.leaf_label(c[1])
            self.token(c[2], ":")
            formula = self.convert(c[3], expected="formula")
            self.token(c[-1], ";")
            if len(c) == 6 and kind(self.node(c[4]))[0] != "ProofBlock":
                raise UnsupportedSyntax("non-proof item justification")
            justification = self.convert(c[4]) if len(c) == 6 else self.missing(self.node(c[-1])["range"][0])
            return self.add("item", "Theorem" if k == "TheoremItem" else "Lemma", span, [a], [label, formula, justification])
        if k == "ProofBlock" and len(c) >= 2:
            a, b = self.token(c[0], "proof"), self.token(c[-1], "end")
            children = [self.convert(i) for i in c[1:-1]]
            if any(self.nodes[i]["sort"] != "step" for i in children):
                raise UnsupportedSyntax("non-flat proof")
            return self.add("justification", "Proof", span, [a, b], children)
        if k == "LetStatement" and len(c) >= 3 and len(c) % 2 == 1:
            a = self.token(c[0], "let")
            self.token(c[-1], ";")
            for comma in c[2:-1:2]:
                self.token(comma, ",")
            bindings = self.bindings(c[1:-1:2], "QualifiedVariableSegment")
            return self.add("step", "Let", span, [a], [bindings])
        if k == "AssumptionStatement" and len(c) == 3:
            a = self.token(c[0], "assume")
            children = self.proposition(c[1])
            self.token(c[2], ";")
            if len(children) != 2:
                raise UnsupportedSyntax("S0 requires labeled assume")
            return self.add("step", "Assume", span, [a], children)
        if k in {"CompactStatement", "ConclusionStatement"}:
            offset = 1 if k == "ConclusionStatement" else 0
            if len(c) not in {offset + 2, offset + 3}:
                raise UnsupportedSyntax("unsupported statement surface")
            anchors = [self.token(c[0], "thus")] if offset else []
            children = self.proposition(c[offset])
            if not offset and len(children) != 2:
                raise UnsupportedSyntax("S0 requires labeled assertion")
            self.token(c[-1], ";")
            if len(c) == offset + 3:
                if kind(self.node(c[-2]))[0] != "JustificationClause":
                    raise UnsupportedSyntax("S0 step justification must be Missing or By")
                justification = self.convert(c[-2])
                if self.nodes[justification]["kind"] != "By":
                    raise UnsupportedSyntax("S0 step justification must be Missing or By")
            else:
                justification = self.missing(self.node(c[-1])["range"][0])
            children.append(justification)
            return self.add("step", "Thus" if offset else "Assert", span, anchors, children)
        if k == "JustificationClause" and len(c) == 2:
            a = self.token(c[0], "by")
            refs = self.surface(c[1], {"ReferenceList"})
            if not refs["children"] or len(refs["children"]) % 2 != 1:
                raise UnsupportedSyntax("unsupported citation list")
            children = []
            for i, ref in enumerate(refs["children"]):
                if i % 2:
                    self.token(ref, ",")
                else:
                    r = self.surface(ref, {"Reference"})
                    if len(r["children"]) != 1:
                        raise UnsupportedSyntax("nonlocal/grouped citation")
                    children.append(self.leaf_label(r["children"][0], reference=True))
            return self.add("justification", "By", span, [a], children)
        raise UnsupportedSyntax("unsupported syntax node: " + k)

    def root(self, index):
        root = self.node(index)
        if root["kind"] != "Root":
            raise BoundaryError("missing syntax root")
        # grammar.rs::add_root puts the token inventory before the structural
        # roots. Do not count those repeated inventory edges as syntax use.
        if root["children"][:len(self.token_ids)] != self.token_ids:
            raise BoundaryError("root token inventory mismatch")
        structural = root["children"][len(self.token_ids):]
        if len(structural) != 1:
            raise UnsupportedSyntax("missing/ambiguous compilation unit")
        unit = self.surface(structural[0], {"CompilationUnit"})
        if len(unit["children"]) != 1:
            raise UnsupportedSyntax("unsupported compilation unit")
        items = self.surface(unit["children"][0], {"ItemList"})
        children = [self.convert(i) for i in items["children"]]
        if any(self.nodes[i]["sort"] != "item" for i in children):
            raise UnsupportedSyntax("S0 root children must be items")
        unconsumed = self.anchors.keys() - self.consumed
        if unconsumed:
            raise UnsupportedSyntax("incomplete syntax: unconsumed code-token IDs " + str(sorted(unconsumed)))
        self.add("unit", "Root", [0, len(self.source)], children=children)


def adapt(data: bytes, source: bytes, provenance: dict) -> dict:
    """Validate export representation/binding; produce only unresolved syntax."""
    try:
        return _adapt(data, source, provenance)
    except (KeyError, IndexError, TypeError, UnicodeError) as exc:
        raise BoundaryError("malformed syntax export representation: " + str(exc)) from exc


def _adapt(data: bytes, source: bytes, provenance: dict) -> dict:
    export = strict_json(data)
    fields(export, "format upstream edition source_hex ast comments diagnostics imports local_symbols storage")
    if export["format"] != EXPORT or export["upstream"] != SPEC or export["edition"] != "2026":
        raise BoundaryError("unsupported syntax export revision/edition")
    if export["source_hex"] != source.hex():
        raise BoundaryError("export/source binding mismatch")
    if not isinstance(export["diagnostics"], list) or not all(isinstance(d, str) for d in export["diagnostics"]):
        raise BoundaryError("malformed diagnostics")
    fields(export["storage"], "source_hex preprocessed_hex tokens_hex")
    if any(not isinstance(v, str) or not re.fullmatch(r"(?:[0-9a-f]{2})+", v) for v in export["storage"].values()):
        raise BoundaryError("malformed storage")
    if not isinstance(export["comments"], list):
        raise BoundaryError("malformed comment table")
    if export["ast"] is None:
        return {"disposition": "syntax-error", "reason": "missing upstream AST", "diagnostics": export["diagnostics"]}
    fields(export["ast"], "nodes root token_nodes")
    if not isinstance(export["ast"]["nodes"], list) or not isinstance(export["ast"]["token_nodes"], list):
        raise BoundaryError("malformed node/token table")
    # Export shape checks only. SRC-01's semantic structural validator stays in Tracer.
    converter = Conversion.__new__(Conversion)
    converter.source = source
    for i, node in enumerate(export["ast"]["nodes"]):
        fields(node, "kind range children recovered")
        converter.span(node["range"])
        k, value = kind(node)
        if k == "Token":
            fields(value, "kind text")
            if not isinstance(value["kind"], str) or not isinstance(value["text"], str):
                raise BoundaryError("malformed token")
            if node["children"]:
                raise BoundaryError("token must be a leaf")
        if (type(node["recovered"]) is not bool or not isinstance(node["children"], list) or
                any(type(child) is not int or not 0 <= child < i for child in node["children"])):
            raise BoundaryError("malformed export graph/recovery flag")
    if type(export["ast"]["root"]) is not int or not 0 <= export["ast"]["root"] < len(export["ast"]["nodes"]):
        raise BoundaryError("missing/invalid root index")
    for index in export["ast"]["token_nodes"]:
        if type(index) is not int or not 0 <= index < len(export["ast"]["nodes"]) or kind(export["ast"]["nodes"][index])[0] != "Token":
            raise BoundaryError("invalid token index")
    if len(set(export["ast"]["token_nodes"])) != len(export["ast"]["token_nodes"]):
        raise BoundaryError("duplicate token index")
    if export["ast"]["token_nodes"] != [i for i, n in enumerate(export["ast"]["nodes"]) if kind(n)[0] == "Token"]:
        raise BoundaryError("incomplete/unordered token inventory")
    if export["diagnostics"] or any(n["recovered"] for n in export["ast"]["nodes"]):
        return {"disposition": "syntax-error", "reason": "diagnosed/recovered syntax", "diagnostics": export["diagnostics"]}
    if type(export["imports"]) is not int or type(export["local_symbols"]) is not int or min(export["imports"], export["local_symbols"]) < 0:
        raise BoundaryError("malformed lexical counts")
    if export["imports"] or export["local_symbols"]:
        return {"disposition": "unsupported", "reason": "only import-free, fixed-core S0 syntax is exported"}
    try:
        converter = Conversion(export, source)
        converter.root(export["ast"]["root"])
    except UnsupportedSyntax as exc:
        return {"disposition": "unsupported", "reason": str(exc)}
    fields(provenance, "launcher_sha256 launcher_source_sha256 adapter_sha256")
    if any(not isinstance(v, str) or not re.fullmatch(r"[0-9a-f]{64}", v) for v in provenance.values()):
        raise BoundaryError("invalid parser/adapter content identities")
    snapshot = {"format": "host01/syntax-snapshot-v1", "upstream": SPEC, "edition": "2026",
                "profile": "S0-reserved-syntax-no-imports-no-local-notation", "lexical_providers": [],
                "fixities": [], "string_context": "upstream-position-sensitive", "provenance": provenance,
                "coordinate_maps": export["storage"]}
    snapshot_bytes = json_bytes(snapshot)
    source_id = ["host01-sha256:" + digest(len(source).to_bytes(8, "big") + source + snapshot_bytes), 0]
    return {"disposition": "adapted", "format": VIEW,
            "input": {"version": 1, "source_id": source_id, "source_bytes_hex": source.hex(),
                      "environment": ["host01-snapshot-sha256:" + digest(snapshot_bytes), snapshot_bytes.hex()],
                      "origin": ["External", [SPEC + ":" + provenance["launcher_sha256"], provenance["adapter_sha256"]]],
                      "tokens": converter.tokens, "nodes": converter.nodes, "diagnostics_hex": "", "recovered": 0}}
