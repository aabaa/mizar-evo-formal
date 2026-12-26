# Selection witnesses and resolution guards

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-02/v2 · SRC-01/v1.1 · FOL-01/v1 · LIB-01/v1

**Five new helper proofs passed the linked comparison.** Two quantify
over arbitrary structures. Three use the original constructors with
arbitrary set fields. The [three original plan targets](proof_plan_lemmas.miz#L6-L16)
and the published environment examples retain their previous status.
Keep #39 open for independent [#63 audit](https://github.com/aabaa/mizar-evo-formal/issues/63)
and further proof work.

## What passed

Run 07 checked the complete [new entry](resolution_selection.miz).
Rows are zero-based. No open theorem, extra axiom or new definition
appears in the package.

| Row | Scope and argument |
| --- | --- |
| [227](resolution_selection.miz#L5-L11) | For arbitrary I and E, [selection](environments.miz#L307-L314) at u with identity d gives ∃ a. a = d ∧ candidate(I,E,u,a). The equality fixes the witness. No graph or validity hypothesis is needed. |
| [228](resolution_selection.miz#L13-L18) | For arbitrary I and E, [missing](environments.miz#L316-L324) excludes a nonlocal reference at the same u. This separates two [different outcomes](environments.md#resolution-errors-and-assurance). |
| [229](resolution_selection.miz#L20-L40) | For the nine input and eleven environment fields, [resolution](environments.miz#L335-L346) gives S0 input, a valid environment, equality of the two independently supplied snapshots and declaration validity. |
| [230](resolution_selection.miz#L42-L68) | At those constructor forms, take d explicitly to prove the plain candidate existential from selection. This is the witness needed against the last conjunct of EnvMissingDef. It overlaps 227. |
| [231](resolution_selection.miz#L70-L112) | Starting with resolution alone, use row 226 to get S0, then [row 185](syntax.miz#L580-L593) to get structural input, zero diagnostics and zero recovery. Take the input snapshot s as the common value using 226 again. |

The last proof gives the constructor cases of the implications behind
[environment mismatch, recovery and diagnostics](environment_examples.miz#L348-L358).
No law reconstructing an arbitrary structure from its fields is assumed.
The general statements and the graph witness remain open.

## Where the proof stopped

Run 05 appended the exact PlanSelectionExcludesErrors statement to
lines 1–18, removing `open ` and replacing its terminator with
`by EnvSelectedDef, EnvMissingDef, EnvAmbiguousDef;`. Run 06 instead
appended a constructor proof to lines 1–68. It takes d, tries to exclude
missing with that existential, then tries to identify both candidates
with d and rule out a distinct pair. Both reached
`kernel.theorem.unproved`. **The exclusion branch stopped there.** The
comparator identifies no individual failed step. The full inputs are
`exact.miz` and `split.miz` in the research handoff.

On paper, d contradicts the absence of any [candidate](environments.miz#L283-L293).
If [ambiguity](environments.miz#L326-L333) supplied distinct a and b,
the universal clause of selection would give a = d and b = d.
The linked witness alone leaves both error exclusions open.

A static limit matters here. The [structure rule](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L5970-L6001)
supplies guarded equivalences. The [Boolean check](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L5458-L5497)
treats quantified clauses as atoms and [limits the total to six](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L4990-L5006).
[Matching whole quantified facts](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L6919-L6945)
does not itself extract them from those equivalences. This explains
why an explicit witness is useful but may still leave a gap. It is
a reading of the rules, without a diagnostic trace of the failing leaf.

Two further arguments remain informal. Neither was submitted as a
conditional substitute or retried across the guarded quantifier boundary.

* For PlanResolutionUnique, each resolution needs its own finite U
  from lines 342–345. The domain consists exactly of u with some
  [reference role](environments.miz#L274-L281). For a pair in R,
  [graph shape](../fol/syntax.miz#L214-L229) gives set coordinates and
  membership of the key in its domain. The same role puts the key in
  T's domain. Totality gives a value in T. Both rows must be selected,
  so selection in R identifies the candidate in T with its value.
  Reverse inclusion gives equality. Row 229 stops before that existential.
* For PlanSourceChildEarlier, [the child witness](syntax.miz#L420-L425)
  supplies a stored parent node and a read at j in its child table C.
  The [input witness](syntax.miz#L562-L577) must give an exact sequence
  domain containing p, hence a [row](syntax.miz#L530-L546) at p.
  Functionality and nested pair injectivity must identify that row's
  C with the stored C. Its sequence domain contains j, so
  [the link clause](syntax.miz#L510-L528) gives c ∈ p. Neither parent
  membership nor the link for that same C was assumed or checked.

## Reproduction and controls

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [language pin](../../docs/upstream-spec.md)
stays at `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See
[SRC-02 authority](environments.md#authority-and-supported-constructs)
§§11.2.4 and 19.4 and [Chapter 16](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md).
The documented predicate parentheses caveat remains.

Use [#263](https://github.com/aabaa/mizar-evo-formal/pull/263) head
`9d805443e1b8a35e51a6198cf4c1ffe7894eb9c7`, run 05's fixture only.
Keep Cargo.toml, Cargo.lock and empty src/lib.rs. Under src/ copy
the complete formal/ files fol/syntax.miz, foundation/{integers,data,collections}.miz
and source/{syntax,environments}.miz. Use source/resolution_selection.miz
as the sole entry. No prior proof entry or example module is present.
Runs 01–04 end at lines 11, 18, 40 and 68 respectively.

The prebuilt [#254 comparison](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
uses a fixture snapshot and the [indexed probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L81)
with step reporting. The handoff retains probe sources, locks and historical
build records for Rust and Cargo 1.99.1. To reproduce the build separately,
place that processor tree beside probe/ as processor/ and use
`cargo build --locked --offline --bin imported` in probe/ with the
recorded build environment. No build here. From each package root,
with IMPORTED pointing to the supplied binary, the command was

```sh
env -i HOME="$HOME" PATH="$HOME/.cargo/bin:/usr/bin:/bin" LC_ALL=C TZ=UTC \
  CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RUSTUP_AUTO_INSTALL=0 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" source.resolution_selection indexed </dev/null
```

All starts were on 2026-12-26 UTC. Counts overlap.

| Run | UTC start | Exit | Items | Wall / CPU seconds |
| --- | --- | ---: | ---: | ---: |
| 01-selected | 14:57:38 | 0 | 228 | 2.2136 / 2.2078 |
| 02-missing | 14:58:00 | 0 | 229 | 2.2309 / 2.2111 |
| 03-guards | 14:59:11 | 0 | 230 | 2.2217 / 2.2183 |
| 04-exists | 14:59:23 | 0 | 231 | 2.2262 / 2.2233 |
| 05-exact | 14:59:36 | 1 | 230 | 1.6672 / 1.6627 |
| 06-split | 14:59:54 | 1 | 232 | 1.7887 / 1.7858 |
| 07-source | 15:00:24 | 0 | 232 | 2.2807 / 2.2768 |
| 08-wrong-site | 15:01:01 | 1 | 232 | 1.9466 / 1.7404 |
| 09-nonlocal | 15:01:03 | 1 | 232 | 1.7421 / 1.7367 |
| 10-mismatch | 15:01:05 | 1 | 232 | 1.7517 / 1.7477 |
| 11-wrong-witness | 15:01:07 | 1 | 232 | 1.7391 / 1.7374 |
| 12-recovery | 15:01:09 | 1 | 232 | 1.7428 / 1.7335 |
| 13-diagnostics | 15:01:11 | 1 | 232 | 2.0102 / 1.7422 |

All inputs loaded and collected. Exit 0 gave Kernel schema 1 on the
comparison TG basis, all indexed rows, zero release registration views
and empty stderr. Every exit 1 gave only `kernel.theorem.unproved` after
collection, without a release result.

Each negative changes one line of 07. In 08 line 10 replace u by d in
the candidate lookup. In 11 line 66 take u instead of d. A declaration
identity need not be its use site. In 09 remove `not ` on line 17,
contradicting the nonlocal exclusion. In 10 change the equality on
line 37 to inequality. In 12 and 13 negate just the r or D equality
respectively on line 83. Successful resolution requires snapshot agreement
and both zero tests. Rejection supplies no countermodel.

| Asset | SHA-256 |
| --- | --- |
| imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| 05 exact | `15fc29c6b4942581251f6342362b0682fd70265b4c59844c1e0be9a958f4809e` |
| 06 split | `94a6b24a90139cbe1a1e952100742ca74c1b6b3d39e2d4a904d63969b347f84b` |
| 07 entry | `19c97e8593bc7666f8977288bc04d111ebbd49edd52ace8e4b350bad86d148e8` |
| 07 stdout | `ed62a705c5705f0b7f312bc3230cc2ba11704fc15cb96299bc54d5593aa8e82c` |
| RESOLUTION_RESEARCH_RAW.sha256, 260 files | `b0161478083911c8592909291048037f9e0efa01ebfe642f5f2fd3d963d5954b` |

The author handoff retains full packages, before/after inventories,
argv, environment, UTC endpoints, exit status and both streams under
`resolution-research/runs/`. Shared probe, fixture, processor and capture
errors remain audit risks. No standalone local or pin check, reusable
proof receipt, parser fidelity, pilot or resolver execution, R generation
or P ⇒ R validation is claimed. No change to the Kernel, TCB, theorem
eligibility, release policy or qualification.
