"""TR-02/P0. Replay #191's proof steps and one-step attempts on distinct inputs."""
import csv
import re

from original import F, T, W, change, digest, historical, run_stage, source

BASE = "e9c91ba79614befdf6c6377a54612ccd5848b903"
base = historical(BASE, F)
assert digest(base.encode()) == "52e3411d5ee5ca74653477a9a099469b2637a6c62a126fdcdf843ff7f8464076"
assert source.startswith(base)
# original.identity also checks every dependency against the pre-integration files.
starts = list(re.compile(r"^theorem (\w+):", re.M).finditer(source, len(base)))
assert len(starts) == len({m[1] for m in starts}) == 29
blocks = {}
prefix = {}
counts = {"baseline": 388}
positive = [("baseline", base, "pass", "pc_certificate (")]
direct = []
controls = []
for i, match in enumerate(starts):
    name = match[1]
    end = starts[i + 1].start() if i + 1 < len(starts) else len(source)
    prefix[name] = source[:match.start()]
    blocks[name] = source[match.start():end]
    counts[name] = 389 + i
    positive.append((name, source[:end], "pass", name + ":"))


def variant(group, name, tag, block):
    """Replace only the last theorem of its passing prefix."""
    assert block != blocks[name]
    case = name + "-" + tag
    assert case not in counts
    counts[case] = counts[name]
    group.append((case, prefix[name] + block, T))


def alter(name, tag, old, new):
    variant(controls, name, tag, change(blocks[name], old, new))


for side in ("Left", "Right", "Get"):
    pc = "Pc" + side
    get = side == "Get"
    fun = "pc_" + side.lower()
    args = "R, k" if get else "z"
    app = f"{fun}({args})"
    # Check both occurrences of it and the complete original quantified body.
    body = base.split(f"func {pc}Def: {app} -> set means\n")[1].split(";")[0]
    assert blocks[pc + "Use"].split(" holds\n")[1].split("\n  by")[0] == re.sub(r"\bit\b", app, body)

    renamed = pc + "Use-renamed"
    bound = "v" if get else "b"
    counts[renamed] = counts[pc + "Use"]
    use = re.sub(rf"\b{bound}\b", "u", blocks[pc + "Use"])
    assert use != blocks[pc + "Use"]
    positive.append((renamed, prefix[pc + "Use"] + use, "pass", pc + "Use:"))

    branches = {"Use": "Read", "Active": "Present", "Default": "Missing"}
    if get:
        branches["Conflict"] = "Clash"
    for goal in (*branches, "Value", "Nonzero"):
        name = pc + goal
        block = blocks[name]
        statement = re.split(r"\n(?:proof|  by )", block)[0]
        variant(direct, name, "def", statement + f" by {pc}Def;\n")
        if goal in branches:
            alter(name, "omit", f"by {pc}{branches[goal]}, ", "by ")
        if goal in ("Active", "Default", "Conflict"):
            _, conclusion = statement.split("\n  holds ")
            alter(name, "negate", "\n  holds " + conclusion, f"\n  holds not ({conclusion})")
        if goal in ("Use", "Default", "Conflict"):
            alter(name, "default", "= fol_zero", "= fol_pair(fol_zero, fol_zero)")
        if goal in ("Use", "Active"):
            if get:
                swapped = statement.replace(app, "pc_get(k, R)")
            else:
                x, y = (app, "b") if side == "Left" else ("a", app)
                swapped = change(statement, f"fol_pair({x}, {y})", f"fol_pair({y}, {x})")
            alter(name, "swap", statement, swapped)
        if goal in ("Value", "Nonzero"):
            output = app if get else f"{fun}(fol_pair(a, b))"
            swapped = "pc_get(k, R)" if get else f"{fun}(fol_pair(b, a))"
            for tag, term in [("swap", swapped), ("zero", "fol_zero")]:
                alter(name, tag, statement, change(statement, output, term))
        if goal == "Nonzero":
            variant(direct, name, "value", statement + f" by {pc}Value;\n")

    value = "PcGetStored" if get else pc + "Value"
    law = "GetSingle" if get else "PcSupportPairFields"
    alter(value, "omit", f"thus thesis by {law};", "thus thesis;")
    alter(value, "no-read", f"thus thesis by {pc}Read;", "thus thesis;")
    nz = "PcGetStoredNonzero" if get else pc + "Nonzero"
    alter(nz, "omit", "by Value, Data, Transfer;", "by Data, Transfer;")
    domain = "PcSupportHasDef" if get else "PcSupportPairedDef"
    alter(pc + "Read", "omit", f"by {pc}Def, {domain};", f"by {domain};")

alter("PcGetValue", "omit", "by PcGetStored, ", "by ")
alter("PcGetNonzero", "omit", "by PcGetStoredNonzero, ", "by ")
alter("PcGetClash", "omit", "thus thesis by GetConflicting;", "thus thesis;")
alter("PcGetStored", "no-compare", "thus thesis by GetCompare;", "thus thesis;")
alter("PcNonzeroTransfer", "false", "holds x <> fol_zero", "holds x = fol_zero")

assert (len(positive), len(direct), len(controls)) == (33, 19, 59)
for stage, cases in [("positive", positive), ("direct", direct), ("controls", controls)]:
    run_stage(stage, cases)
    with (W / stage / "cases.tsv").open() as stream:
        rows = list(csv.reader(stream, delimiter="\t"))
    assert len(rows) == 2 * len(cases)
    assert {(r[0], r[1]) for r in rows} == {
        (case[0], route) for case in cases for route in ("local", "linked")}
    assert all(int(r[6]) == counts[r[0]] for r in rows)
    print(stage, len(cases), "per route", flush=True)
