"""Text checks only. Run from the repository root on the frozen #352 sources."""
import csv
import re
import subprocess
import tempfile
from hashlib import sha256
from pathlib import Path

patch = Path(__file__).resolve().with_name("candidate.patch")
inventory = Path("formal/source/structure-set.tsv").read_bytes()
assert sha256(inventory).hexdigest() == "902df498e6994841d551d02badaf60312cb8755002e20f7f1d07c5bdae59c82c"
slots = list(csv.DictReader(inventory.decode().splitlines(), delimiter="\t"))
assert len(slots) == 22 and len({(s["module"], s["call_span"]) for s in slots}) == 21
O = "formal/source/staged_origins.miz"
D = "formal/source/definitions.miz"
R = "tracer/origin_codes.miz"
B = "tracer/obligations.miz"
V = "tracer/validation.miz"
H = "tests/tracer/translation.miz"
J = "tests/tracer/validation.miz"
# Original owner, variable, tag coordinates, encoder, constructor reader suffix.
layouts = {
    "FolSignature": ("S", "zero", "zero", "tr_signature_code", "signature"),
    "TypVocabulary": ("V", "zero", "one", "tr_vocabulary_code", "vocabulary"),
    "DefDeclaration": ("D", "zero", "two", "def_declaration_code", "declaration"),
    "TrDeclarationSite": ("L", "zero", "three", "tr_declaration_site_code", "site"),
    "TrExtension": ("X", "one", "zero", "tr_extension_code", "extension"),
    "TrOriginData": ("F", "one", "two", "tr_origin_data_code", "origin_data"),
}


def compact(text):
    return "".join(re.sub("::.*", "", text).split())


def check(candidate):
    code = {p: compact(t) for p, t in candidate.items()}
    for p, source in code.items():
        assert source.count("(") == source.count(")"), p
        assert source.count("{") == source.count("}"), p
        assert not re.search(r"(?:as|is)(?:TrExtension|TrOriginData|FolSignature)\b", source), p

    # Fold the original ordered declarations. Read positions are independently
    # derived from field ordinals, including the three whole nested arguments.
    count = 0
    for owner, (var, a, b, encode, read) in layouts.items():
        body = re.search(r"struct " + owner + r" where(.*?)end;", declarations, re.S)[1]
        fields = re.findall(r"field (\w+) -> (\w+);", body)
        terms, args = [], []
        for index, (field, domain) in enumerate(fields):
            count += 1
            term = var + "." + field
            skips, position = divmod(index, 3)
            suffix = "trc_drop_three(" * skips + "c" + ")" * skips
            value = "trc_" + ("first", "second", "third")[position] + "_field(" + suffix + ")"
            if domain != "set":
                term = layouts[domain][3] + "(" + term + ")"
                value = "trc_read_" + layouts[domain][4] + "(" + value + ")"
            terms.append(term)
            args.append(field + ":" + value)
        tail = "fol_zero"
        for term in reversed(terms):
            tail = f"fol_pair({term},{tail})"
        enc = f"{encode}({var})->setequalsfol_pair(fol_pair(fol_{a},fol_{b}),{tail});"
        dec = f"trc_read_{read}(c)->{owner}equals{owner}(" + ",".join(args) + ");"
        assert enc in code[D if owner == "DefDeclaration" else O], owner
        assert dec in code[R], read
    assert count == 40

    # Rebuild the four complete #352 modules from the original byte slots.
    # Ignore only the new encoder definitions and comments/whitespace.
    edits = {}
    for row in slots:
        p = row["module"]
        raw = original[p]
        start, end = map(int, row["call_span"].split(".."))
        assert raw[start:end].decode() == row["call"]
        start, end = map(int, row["actual_span"].split(".."))
        arg = raw[start:end].decode()
        assert arg == row["actual"]
        owner = row["actual_type"].split(":")[-1]
        if owner != "FolInterpretation":
            edits.setdefault(p, []).append((start, end, f"{layouts[owner][3]}({arg})".encode()))
    assert sum(map(len, edits.values())) == 16
    for p, changes in edits.items():
        expected = original[p]
        for start, end, term in sorted(changes, reverse=True):
            expected = expected[:start] + term + expected[end:]
        actual = re.sub(r"definition\s+let \w be \w+;\s+func \w+CodeDef:.*?\nend;",
                        "", candidate[p], flags=re.S)
        assert compact(expected.decode()) == compact(actual), p

    # Compare producer bodies, including the placeholder, axiom reinstallation
    # and unchanged data, after undoing only the representation wrappers.
    fixture = code[H].replace("tr_extension_code(TrExtension(", "TrExtension(")
    for value in ("fol_zero", "a"):
        fixture = fixture.replace("axiom:" + value + ")))});", "axiom:" + value + "))});")
    fixture = re.sub(r"tr_signature_code\((\w+)\)", r"\1", fixture)
    assert fixture.replace("tr_extension_code(X)", "X") == compact(original[H].decode())
    assert code[H].count("fol_pair(fol_three,tr_extension_code(TrExtension(") == 2
    assert code[H].count("tr_signature_code(") == 7
    assert code[H].count("fol_value(F.extensions,fol_three,tr_extension_code(X))") == 1
    assert code["tracer/translation.miz"].count(",tr_signature_code(S));") == 2
    for table, kind, key in [("signatures", "signature", "i"), ("extensions", "extension", "e")]:
        assert f"fol_graph(F.{table},trc_keys(F.{table}))" in code[R]
        assert (f"fol_value(F.{table},{key},c)holdsc=tr_{kind}_code(trc_read_{kind}(c))") in code[R]
        assert f"fol_value(R,{key},trc_get(R,{key}))" in code[R]
        for p in (B, V, J, "tracer/algorithm_vcs.miz"):
            for match in re.finditer(r"trc_read_" + kind + r"\(trc_get\((.*?)\)\);", code[p]):
                assert f"trc_has_{kind}({match[1]})" in code[p][:match.start()]
    assert "src_seq2(tr_origin_data_code(bare),tr_origin_data_code(mixed))" in code[J]
    assert "tr_origin_data_code(F)<>codeornottrc_origin_tables(F)" in code[J]
    assert "R.origins<>I.originsorgenerated<>lib_ok(C.reference_output)" in code[V]
    assert code[B].count("fol_pair(tr_origin_data_code(F),fol_pair(O,fol_pair(Q,order)))") == 2
    assert ("fol_pair(tr_origin_data_code(F),fol_pair(tr_vocabulary_code(V),fol_pair(registrations,"
            "fol_pair(positions,fol_pair(enumerations,failed)))))") in code[B]
    assurance = code["formal/soundness_lemmas.miz"]
    assert assurance.count("fol_pair(tr_origin_data_code(R.origins),fol_pair(U,R.rows))inauthenticated_requests") == 2
    assert assurance.count("fol_value(R.origins.extensions,e,tr_extension_code(X))") == 2


mutations = [
    (O, "fol_pair(fol_one, fol_two)", "fol_pair(fol_one, fol_one)"),
    (O, "def_declaration_code(X.declaration)", "X.declaration.identity"),
    (O, "tr_vocabulary_code(X.vocabulary)", "def_declaration_code(X.declaration)"),
    (O, "X.goal_ids", "X.goals"),
    (O, "F.premises", "F.contexts"),
    (O, "F.extensions, fol_zero", "F.extensions, fol_one"),
    (O, "not ex X being TrExtension", "ex X being TrExtension"),
    (D, "D in imported", "D in visible"),
    (D, "fol_value(P, def_declaration_code(D), i)", "fol_value(P, D.identity, i)"),
    (R, "location: trc_read_site(trc_third_field", "location: trc_read_site(trc_second_field"),
    (R, "fol_graph(F.extensions, trc_keys(F.extensions))", "fol_finite(F.extensions)"),
    (R, "c = tr_extension_code(trc_read_extension(c))", "c = c"),
    (H, "axiom: a)))", "axiom: fol_zero)))"),
    (B, "fol_pair(enumerations, failed)", "fol_pair(enumerations, fol_zero)"),
    (V, "R.origins <> I.origins or ", ""),
    (J, "tr_origin_data_code(F) <> code", "F.request_identity <> code"),
]

with tempfile.TemporaryDirectory() as tmp:
    root = Path(tmp)
    paths = re.findall(r"^\+\+\+ b/(.+)$", patch.read_text(), re.M)
    assert len(paths) == 18 and len(set(paths)) == 18
    original = {}
    for p in paths + ["formal/fol/syntax.miz", "formal/source/types.miz"]:
        if p == R:
            continue
        raw = subprocess.check_output(["git", "show", "fd43b57bd2edc065faa20dad4195af9913a0a914:" + p])
        assert Path(p).read_bytes() == raw
        original[p] = raw
        (root / p).parent.mkdir(exist_ok=True, parents=True)
        (root / p).write_bytes(raw)
    declarations = "\n".join(raw.decode() for raw in original.values())
    subprocess.run(["git", "apply", "--whitespace=error", patch], cwd=root, check=True)
    candidate = {p: (root / p).read_text() for p in paths}
    check(candidate)
    print("22 slots / 21 calls, 16 substitutions, 6 held. Six layouts / 40 fields, two extension writes.")
    for p, old, new in mutations:
        assert old in candidate[p], old
        try:
            check({**candidate, p: candidate[p].replace(old, new, 1)})
        except AssertionError:
            print("rejected", p, old, "=>", new)
        else:
            raise AssertionError(("missed mutation", p, old))
    print(len(mutations), "synthetic text mutations rejected")
    for p in sorted(set(original) | set(paths)):
        print(sha256(original[p]).hexdigest() if p in original else "-",
              sha256((root / p).read_bytes()).hexdigest(), p)
    subprocess.run(["git", "apply", "-R", patch], cwd=root, check=True)
    assert all((root / p).read_bytes() == raw for p, raw in original.items())
    assert not (root / R).exists()
    print("round trip OK")
