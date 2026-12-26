# Result representations and empty support

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · ASSURE-02/v1 · Unsigned author comparison, order 60

**Two complete [original statements](refinement_lemmas.miz#L11-L33) passed**
in a linked mathematical excerpt. The error and empty-choice arguments
below have checked components and a hand composition. Neither composition
has a successful check of the original theorem. The seven original open
declarations and all five [soundness targets](soundness_lemmas.miz) stay
untouched.

| Target | Evidence, zero-based rows | Scope |
| --- | --- | --- |
| [RefineOutcomeShape](refinement_results.miz#L205-L255) | 25 / 166 | Complete statement, arbitrary set z, both guards retained |
| [RefineOutcomeErrors](refinement_lemmas.miz#L16-L19) | 25 / 156, 164, 180, 184–187 | Tag separation, fields, case split and exact local membership. Combined attempts 05–06 unproved |
| [RefineTvShape](refinement_results.miz#L287-L338) | 25 / 169–170 | Complete statement, arbitrary sets z and binding, existential set basis |
| [RefineEmptyChoice](refinement_lemmas.miz#L29-L33) | 14 / 58–61 | Empty witness and exact K with H supplied. Extraction attempts 15–16 unproved |

## What the proofs use

The independent [result contracts](../tracer/refinement.md#result-contracts-at-actual-callers)
and [set codes](fol/syntax.miz#L8-L27) fix the mathematics. The language
[pin](../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, especially
[§§10.6 and 10.12.3](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md)
and [§§16.1–6](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md).
The predicate-parentheses caveat in [#39](assure06.md) still applies.

* The [actual projections](../tracer/values.miz#L20-L35) require a pair
  witness on the active branch and return zero otherwise. Rows 141 and
  148 include explicit existence and uniqueness proofs for those exact
  formulas. The [read proofs](refinement_results.miz#L4-L124) adapt
  [the parsing argument](source/parsing.miz#L4884-L5075) to the Tracer
  symbols. Rows 157–163 derive both defaults, both full laws and the
  actual coordinates, including diagonal pairs.
* For a known Tracer outcome with left coordinate 2, row 156 rules
  out the fallback. Both reads then give witnesses. [RefineJoin](refinement_results.miz#L155-L201)
  uses [PlanPairInjective](foundation/collection_lemmas.miz#L115-L146)
  at the two codes of the same z. The proof follows the witness argument
  in [EcTagDecode](../checker/rup_transition.miz#L12942-L13028).
  [LibOkDef](foundation/collections.miz#L15-L23) identifies the resulting
  pair as Ok of the actual right coordinate. Nonzero 2 already forces
  this representation. The original outcome premise remains explicit.
  No tested payload equality is assumed.
* [TvOutcomeDef](../tracer/validation.miz#L11-L36) supplies the tag and
  detail for **this** binding. By row 167 the tag equals the left read.
  Use the same detail for the basis. The binding here is a set, without
  a `TvBinding` type guard or a `tv_binding` judgment. [Row 175](refinement_results.miz#L400-L455)
  also recovers the binding as the left read of the right read for
  every TV outcome. Membership guards of the form d ∈ {d,d} only expose
  set witnesses for quantifier elimination.
* The three [original controls](../tests/tracer/refinement.miz#L10-L31)
  checked in 25 are [RefineOkShapeControl](refinement_results.miz#L617-L639)
  (183), [RefineFalseSuccessControl](refinement_results.miz#L458-L491)
  (176) and [RefineTvBindingControl](refinement_results.miz#L493-L539)
  (177). Zero is a possible Ok payload. Every pair contains a singleton,
  so the empty set is malformed. Its left read equals `tv_validated`
  but it is no TV outcome at binding zero. Even a genuine validated
  constructor for B cannot be a TV outcome for C ≠ B.
  Trial 26 deleted only `tv_outcome(z, binding) & ` from row 170.
  With z and binding empty no basis can produce that empty z, since
  every TV result is a pair. The failure of the altered proof alone
  would not establish falsity.

### Error argument by hand

For arbitrary set tag and detail let z be [trc_error(tag, detail)](../tracer/values.miz#L74-L96).
The outer [LibErrDef](foundation/collections.miz#L20-L23) uses 3, independently
of the inner tag. [Row 164](refinement_results.miz#L127-L152) gives
left(z) = 3 and right(z) = Pair(tag, detail). [Rows 184–187](refinement_results.miz#L643-L756)
recover both inner fields and prove that z inhabits the error branch
iff tag belongs to the five-element list in [TrcOutcomeDef](../tracer/values.miz#L111-L121).
This excludes substituting a different local tag as a witness.

Under the exact original membership hypothesis apply the reverse
implication of 187, then the right disjunct of [180](refinement_results.miz#L543-L558).
This gives trc_outcome(z). Instantiate EcSuccessCode (156) at 2 to get
2 ≠ 3. Equality of left(z) with 2 would identify 2 and 3 by 164.
Conjoin these two conclusions for **RefineOutcomeErrors**. This final
instantiation and conjunction are informal. The failed inputs do not
locate a failing step. The independent [inversion](refinement_results.miz#L560-L615)
(182) goes the other way, from a known outcome with left ≠ 2 to an
actual permitted tag and detail.

### Empty choice by hand

Fix annotated F and arbitrary K. [Rows 58–59](refinement_choice.miz#L4-L48)
construct the enumeration at length zero and take H = ∅ in
[TrcSupportChoiceDef](../tracer/prerequisites.miz#L129-L139).
The naturalness argument reuses [AbsentIsNone](foundation/examples.miz#L195-L219).
Thus substitution proves the K = ∅ direction. Conversely the definition
gives finite K and some H with the required graph, fact and exact union
clauses. [FolFiniteDef](fol/syntax.miz#L237-L244) gives set members of K.
For that H, [row 61](refinement_choice.miz#L58-L92) forces K = ∅.
Indeed [graph shape](fol/syntax.miz#L219-L230) precludes even junk objects
in H. The union test then excludes every set k from K. Each object of
K has a set representative, so K ⊆ ∅ and extensionality finishes.
Eliminating the existential H in this application and assembling the
iff remain informal. No graph extensionality theorem, induction or
truth premise was imported.

## Author observations

Base Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. Comparison only on
[processor #254](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202),
using the supplied imported probe, SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
The fixed SOURCE-SHA256SUMS hash was
`72db90a29db451deafdfce781e2db0d9b997fe819f999dcecc2cb4a12d4795cf`.
All nine entries matched. The shared binary and vocab07 package do
not independently authenticate the toolchain.

Each trial loaded a distinct entry. **Pass** means exit 0, empty stderr,
Kernel schema 1 with the common TG basis hash, zero registration views
and every indexed row present. **U** means exit 1 with
`kernel.theorem.unproved`, **I** exit 1 with
`subset.source.unsupported_or_inconsistent` before a collected count.
Neither failure printed a Kernel success line or identified a failing
leaf. Counts overlap. The unsuccessful combined error and graph extraction
branches stopped after their repeated diagnostic.

| Trial | Input or change | Collected | Result |
| --- | --- | ---: | --- |
| 01 | Joint defaults and TV zero | 158 | U |
| 02 | Separate missing branches | 161 | Pass |
| 03 | Read laws and pair coordinates | 164 | Pass |
| 04 | Error outer fields | 165 | Pass |
| 05 | Error exclusion and original conjunction | 167 | U |
| 06 | Explicit clash witness and folded branches | 169 | U |
| 07 | General pair reconstruction | — | I |
| 08 | Explicit coordinate witnesses | 166 | U |
| 09 | Join separate left and right witnesses | 166 | Pass |
| 10 | Original OutcomeShape | 167 | Pass |
| 11 | TV fields and original TvShape | 171 | Pass |
| 12 | Empty graph witness | 60 | Pass |
| 13 | Unfolded union guard | — | I |
| 14 | Exact union as private predicate | 62 | Pass |
| 15 | Extract graph and union | 63 | U |
| 16 | Keep fact clause in graph witness | 64 | U |
| 17 | Direct contradiction for zero | 172 | U |
| 18 | Occupied pair and zero | — | I |
| 19 | Explicit witness at zero | 174 | Pass |
| 20 | Recover TV binding | 176 | Pass |
| 21 | Malformed TV control | 177 | Pass |
| 22 | Wrong binding control | 178 | Pass |
| 23 | Known outcome inversion | 183 | Pass |
| 24 | Ok zero and nested error fields | 185 | Pass |
| 25 | Exact local error recognition | 188 | Pass |
| 26 | TV selector alone | 188 | U |

The author bundle under `evidence/author` holds trials.json and one
directory per trial with raw stdout, stderr, invocation.json (including
UTC times, wall and CPU seconds, status, argv and environment), driver,
package, inputs.sha256 and spans.json. Offline capture validation with
`python3 -B ../evidence/author/check.py` checked all 26 distinct packages,
spans, statuses, indexed rows, five statement matches and the guard
deletion. This is author evidence for [independent audit](../CONTRIBUTING.md#independent-audits).

## Reconstructing the two checked inputs

The following byte map is executable from the repository root with
`FIXED` pointing at the supplied fixed directory and `P` a fresh scratch
directory. Select `ENTRY=refinement_results` for 25 or
`ENTRY=refinement_choice` for 14. All intervals are zero-based and
half-open. Concatenate in the indicated order with no separators.
Only the import headers are synthetic. Each trial's spans.json also
records inclusive source lines, input and output byte ranges and hashes.

The [result file](refinement_results.miz) is a proof fragment. Insert
the prelude after line 3. In particular, the two Tracer declarations
are local to that entry. Insert only correctness proofs from parsing
lines 2558–2566 and 2702–2710 before their respective closing
`end;`. The complete original `means` bodies, including the fallback,
are unchanged. The parsing helpers, original collection proof and tag
proofs are checked dependencies. The excerpts import the remaining
providers, with the source tag chain under `source.tags`. The
[choice file](refinement_choice.miz) uses its own smaller import graph.
The vocab07 formation client is excluded.

```python
from pathlib import Path
from os import environ
from shutil import copyfile

p = Path(environ["P"])
entry = environ["ENTRY"]
src = p / "src"
src.mkdir(parents=True)
for name in ("Cargo.toml", "Cargo.lock", "src/lib.rs"):
    copyfile(Path(environ["FIXED"]) / "vocab07/package" / name, p / name)

def write(module, data):
    file = src / (module + ".miz")
    file.parent.mkdir(exist_ok=True)
    file.write_bytes(data)

def read(module):
    return Path(module + ".miz").read_bytes()

fol = b"import ..fol.syntax;\n"
write("fol/syntax", read("formal/fol/syntax")[:9781])
proof = read("formal/" + entry)
if entry == "refinement_results":
    v = read("tracer/values")
    pc = read("formal/source/parsing")
    ec = read("checker/rup_transition")
    write("source/tags", fol + read("formal/source/syntax")[436:4588])
    write("foundation/collections", fol + read("formal/foundation/collections")[450:645])
    write("tracer/values", b"import ..fol.syntax, ..foundation.collections, ..source.tags;\n"
          + v[2494:3294] + v[3598:4112])
    write("tracer/validation", fol + read("tracer/validation")[588:1382])
    write(entry, proof[:173] + pc[1553:1907] + pc[74315:86339]
          + v[743:1055] + pc[86574:86762] + v[1055:1061]
          + pc[86768:90794] + v[1061:1300] + pc[91031:91223] + v[1300:1306]
          + read("formal/foundation/collection_lemmas")[5202:6306]
          + ec[78827:79526] + ec[113869:114018] + ec[121189:121890]
          + ec[388563:391212] + proof[173:])
else:
    assert entry == "refinement_choice"
    pre = read("tracer/prerequisites")
    write("source/conditional_obligations",
          fol + read("formal/source/conditional_obligations")[1453:1550])
    write("tracer/prerequisites", b"import ..fol.syntax, ..source.conditional_obligations;\n"
          + pre[456:652] + pre[5597:6120])
    write(entry, proof)
```

For 25 the assembled entry SHA-256 is
`6748cb405ef6b102a744f1580d4d6b4b0926abad3f0caf3d4abc53d3ac028fee`.
For 14 it is
`ed78c644179b8616132d155ca3d056a77044eaecbd70721bdc63f18df82597da`.
The actual comparison command on dev-linux3 was equivalent to the
following, with absolute paths and each stream captured separately.

```sh
cd "$P"
env -i HOME=/home/nakasho PATH=/home/nakasho/.cargo/bin:/home/nakasho/.local/bin:/usr/bin:/bin \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= \
  ROCR_VISIBLE_DEVICES= NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" "$ENTRY" indexed </dev/null
```

These are linked excerpt checks only. No local-only or whole original
module check, pin check, build, solver, semantic execution, pilot, R
generation or P ⇒ R validation took place. No normal-return refinement,
codec, authentication, basis soundness, qualification or release follows.
Completed facts, the general support bound and stage transfer remain open.
No change to the Kernel, TCB, axioms, official pin, signatures, HOLD or
Stage2 eligibility. Independent root audit and owner disposition are pending.
