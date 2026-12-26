# A common live store across loop snapshot binding

[Issue #39](https://github.com/aabaa/mizar-evo-formal/issues/39), Job 193,
SRC-07/v1. [AlgLoopBindSnapshot](algorithm_loop_trace.miz#L437-L805) is
one new frame theorem in an isolated comparison entry. It has a **linked
source proof on the supplied #254 comparison**. The attempted four-row
path stopped. No [original theorem](algorithm_lemmas.miz) or
[example](algorithm_examples.miz) closes here.

## What is constructed

Take a context G and a fresh z outside G. Let C = alg_union(G, {z}).
Start with an assignment f on **C** into D and a value v in D. The
theorem constructs two graphs simultaneously.

* g is an assignment on G. Its reads are precisely the reads of f at
  keys in G.
* h satisfies the original `alg_update(D, C, f, z, v, h)`. Its reads
  are precisely the rows of g together with the row (z,v).
* For every assignment r on G into D, if all its rows on G transfer
  to f **or** all transfer to h, then r = g. This pins the live store
  to any embedded original assignment, even when f and h disagree at z.

The [proof](algorithm_loop_trace.miz#L447-L805) derives membership in C
from the union and singleton laws. It constructs g as `lib_kept(f, G, z)`.
Freshness puts every live key in C away from z. The ordered-pair code gives
shape and the exact read test. Totality, functionality and the value
range descend from f. At z the proof uses the existing write construction
to build h as `lib_write(f, C, z, v)`. Splitting the two possible kinds
of reads gives the second equivalence, including absent keys. Every row
of r transfers to g since no live key can be z. Graph extensionality then
identifies r with g. This is uniqueness of the recovered live store for
these witnesses. Uniqueness of arbitrary update outputs remains open.

For example, with G = {0}, z = 1, D = {0,1}, f mapping both keys to 0
and v = 1, the live graph contains only (0,0). The rebound graph contains
(0,0) and (1,1). If v = 0 the same construction allows an unchanged
binding. Empty G also works. These are mathematical instances.

### Boundary with the measured loop

The relevant clause is [AlgVcLoopDef](algorithm_vcs.miz#L121-L140).
Here f names the incoming **store**, whereas that clause uses f for
the **formula** equating the frozen variable with the head term.
Binding z models fixing the logical snapshot in an already allocated
slot. The body has no permission to write z. There is no construction
of the first extended assignment from a live store alone.

This store lemma is independent of formula evaluation. In an application
one still needs a valid interpretation, D = M.domain, the actual head
value of t, natural and fresh z distinct from the result ID, and the
original scope and typing conditions. The proof does not establish the
snapshot formula, truth under context extension or preservation through
a body step. J includes the state guard and invariant. Normal and continue
edges require J, Nat and strict decrease relative to the head. Break
requires J and the continuation without a decrease or false guard.
All of these obligations remain. No `alg_run_step`, `alg_step`,
`alg_trace`, reachability or termination is inferred. Neither a loop VC
nor package generation, immutable frame, scoped exit, assignment
substitution or soundness is proved.

## Exact comparison inputs

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [specification
pin](../../docs/upstream-spec.md) stays at
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, Chapters 13, 16 and
[20 §§20.1–5](algorithms.md#authority-and-bounded-fragment). The
[pin syntax limitation](algorithm-review.md) remains.
The 25,467-byte [entry](algorithm_loop_trace.miz) has SHA-256
`f6f8826b2bb830f4a1a35e3de23c65b2ea0e983c4f5bbf8fad6694699bef4ef4`.
All offsets are zero-based half-open bytes.

| Source | Source bytes | Entry bytes | Zero-based items |
| --- | --- | --- | --- |
| algorithm_flow.miz L5 | [297,318) | [150,171) | Import of full fol.syntax, 0–59 |
| update17 L5–45 | [178,1414) | [172,1408) | 60–65 private graph helpers |
| ../fol/semantics.miz L54–59 | [1916,2118) | [1408,1610) | 66 FolAssignmentDef |
| algorithms.miz L217–223 | [5777,6070) | [1611,1904) | 67 AlgUpdateDef |
| update17 L77–292 | [2594,9519) | [1905,8830) | 68 AlgWriteAssignment |
| algorithms.miz L9–14 | [530,676) | [8830,8976) | 69 AlgUnionDef |
| adjoin02 L5–158 | [196,5173) | [8976,13953) | 70–74 transfer, singleton and three graph proofs |
| New proof with comments | — | [13953,25467) | 75 AlgLoopBindSnapshot |

Other bytes are the header and spacing. No new definitions. The fixed
sources are `update17/package/src/source/algorithm_update.miz`
(SHA-256 `75fb2bebcaae92ea71ba234cbe39f772a67300ac75d908a0b6000cb0ededeb7f`)
and `adjoin02/package/src/foundation/finite_adjoin_full.miz`
(`7219ebbb0e8c2acdd2d138f8f6bdf00856da701d81dc35f310953eb935a7a6b5`).
The proof directly cites items 68 and 74. The latter uses 72–73.
These are source dependencies with no new credit. The comparison links
the syntax provider and local excerpts only. It does not load the full
typed modules. The original sources are unchanged.

## Author comparison and stops

Only the supplied prebuilt `fixed/imported`, comparison #254
`8e2656332727cea9d1db689732bab06e8b6cd202`, SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`,
was used. Each fresh package used update17 Cargo.toml, Cargo.lock,
empty src/lib.rs, unchanged src/fol/syntax.miz and one entry at
src/source/algorithm_loop_trace.miz. From each package with the inherited
environment and the absolute path to that provider, the command was

```sh
/usr/bin/taskset --cpu-list 7 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$imported" source.algorithm_loop_trace indexed </dev/null
```

Case 17 ran 2026-12-26 20:28:48.396571–20:28:49.069389 UTC.
Exit 0, 76 items, schema 1, zero registration views, empty stderr.
Stdout SHA-256 `c63a498e2c1f40770bdfdc818afa9f9a7e98a37dce3f2e41b92b16687e78ac0f`.
Across the 20 distinct inputs, P denotes exit 0, U denotes exit 1 at
`kernel.theorem.unproved`, and I denotes exit 1 at
`subset.source.unsupported_or_inconsistent`. Counts are collected
items. U gives no failing leaf or refutation.

| Cases | Question and outcome |
| --- | --- |
| 01–03 | Extra import failed at `load: path.UnknownModule`. With syntax only, four rows via existential tails and direct witnesses gave U76 twice. Stopped before loop instantiation. |
| 04–08 | Projection U70, graph restriction I then P70 with explicit equality transfer. Separate assignment application I, integrated live projection P70. |
| 09–10 | Preservation of a snapshot across a live write U71 then I. Stopped. |
| 11–13 | Projection of arbitrary updates I, U70, then `checker.definition.duplicate_label` at intake. Stopped without another repair. |
| 14–15 | Snapshot binding U71 then P71 with explicit singleton membership and separated read facts. |
| 16–17 | Common subgraph via literal subsets U76. Recovery via the existing row-transfer relation P76. No direct subset theorem claimed. |
| 18–20 | Invalid controls, each U76 with the same providers as 17. |

In 18 transposing the new key and value would require (0,1) for
z = 1, v = 0, G empty and D = {0}. In 19 self-transfer would admit a
candidate mapping 0 to 1 in the nonempty example above. In 20 omitting
freshness permits G = C = {0}, z = 0, f(0) = 0 and v = 1. The proposed
split would then require two values at 0. These counterexamples are
independent of the rejection diagnostics.

The offline [#63 handoff](../../CONTRIBUTING.md#independent-audits)
in `../evidence/author` includes cases.tsv, sources.json, per-case exact
packages, byte maps, argv, UTC intervals, streams, exits and unchanged
before/after manifests, plus the patch and source hashes. Prior #269 and
#272 reports remain separate. #291 and #304 stop information came from
the dispatch. No old trial was run alone. This comparison relies on
the supplied processor and its foundation. No pin or TCB change, official
acceptance, local-only check, build, Algorithm execution, R generation,
P ⇒ R validation or qualification. HOLD and Stage 2 are unchanged.
Independent root audit is pending.
