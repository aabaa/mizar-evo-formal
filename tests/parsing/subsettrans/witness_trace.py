"""W3 / #60: observe syntax coordinates, never execute or resolve the pilot.

Uses only the syntax capture and the existing independent hand trees.
Output coordinates describe the documented postorder allocation, not an
admitted SrcInput codec. S for the object case is a caller parameter, so
this observer records its source word, not a fictitious object-detail S.
"""
import hashlib
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT))
sys.path.insert(0, str(Path(__file__).resolve().parent))
import test_observation as fixture

if sys.flags.optimize:
    sys.exit("Run without -O: assertions are evidence checks")


def sha(data):
    return hashlib.sha256(data).hexdigest()


def observe():
    check = fixture.SubsetTrans()
    check.setUp()
    units = {}
    for role, source, starts, tree in (
        ("definition", fixture.DEFINITION, fixture.D_STARTS, fixture.D_TREE),
        ("theorem", fixture.THEOREM, fixture.T_STARTS, fixture.T_TREE),
    ):
        # This checks syntax fields; no production semantic fields are read.
        projected = check.check_unit(role, source, starts, tree)
        unit = check.syntax[role]
        code = unit["tokens"]
        partition = fixture.partition(code, len(source))
        ids = [i for i, tok in enumerate(partition) if tok is not None]
        rows = []
        terminals = []

        def visit(node):
            kind, *parts = node
            first = len(terminals)
            anchors, children = [], []
            for part in parts:
                if isinstance(part, tuple):
                    children.append(visit(part))
                else:
                    terminals.append(part)
                    anchors.append(ids[part])
            if kind == "Theorem":
                anchors = anchors[:1]
            end = len(source) if kind == "Root" else code[terminals[-1]][2][1]
            rows.append(dict(kind=kind, span=[code[terminals[first]][2][0], end],
                             anchors=anchors, children=children))
            return len(rows) - 1

        root = visit(projected)
        assert terminals == list(range(len(code)))
        # Read parent paths; neither a fixed child t nor a guessed name selects it.
        if role == "definition":
            block = rows[root]["children"][0]
            params, decl = rows[block]["children"]
            body = rows[decl]["children"][2]
            parents = [(params, 0), (body, 1)]
        else:
            item = rows[root]["children"][1]
            body = rows[item]["children"][1]
            parents = [(body, 2)]
        observed = []
        raw = json.loads(bytes(unit["ast"]))[1]
        for parent, site in parents:
            g = rows[parent]["children"][0]
            assert len(rows[g]["children"]) == 1
            t = rows[g]["children"][0]
            leaf = rows[t]
            assert leaf["kind"] == "Type" and not leaf["children"]
            assert len(leaf["anchors"]) == 1
            v = leaf["anchors"][0]
            token = partition[v]
            assert token is not None and token[0] == "Code"
            assert token[2] == leaf["span"]
            lo, hi = leaf["span"]
            assert source[lo:hi] == token[1].encode("ascii")
            heads = [i for i, n in enumerate(raw)
                     if n[0] == "TypeHead" and n[1:3] == [lo, hi]]
            assert len(heads) == 1
            observed.append(dict(parent=parent, g=g, t=t, site=site,
                                 span=[lo, hi], v=v, word=token[1],
                                 raw_type_head=heads[0]))
        units[role] = dict(
            source_sha256=sha(source),
            capture_source_unit_sha256=sha(bytes(unit["source_unit"])),
            node_count=len(rows), token_partition_count=len(partition),
            witnesses=observed)
    # These independent expected coordinates are literal original byte offsets.
    expected = {
        "definition": [(2, 1, 0, 0, [25, 28], 11, "set", 30),
                       (13, 6, 5, 1, [77, 83], 33, "object", 35)],
        "theorem": [(15, 4, 3, 2, [58, 61], 24, "set", 36)],
    }
    for role in units:
        assert [tuple(row.values()) for row in units[role]["witnesses"]] == expected[role]
    assert [units[r]["node_count"] for r in units] == [17, 20]
    assert [units[r]["token_partition_count"] for r in units] == [55, 54]
    return dict(kind="syntax-coordinate-observation-only", units=units)


if __name__ == "__main__":
    print(json.dumps(observe(), indent=2, sort_keys=True))
