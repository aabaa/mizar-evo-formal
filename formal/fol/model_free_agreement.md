# Agreement on actual free occurrences

Unsigned [#39](https://github.com/aabaa/mizar-evo-formal/issues/39) A comparison,
FOL-01–03/v1, 2026-12-26 UTC. Formal parent
`94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [binding](binding.md#authority-and-scope)
and [semantics](semantics.md#authority-and-assumptions) references at pin
`22d63fd0673b9b00e589ef4c363f67ca350277ec` retain the pending
parenthesized predicate extension.

**The directed hypothesis of [ModelFreeVariableAgreement](semantics_lemmas.miz#L30-L39)
is equivalent to a symmetric test on pairs of reads.** The
[proof suffix](model_free_agreement.miz) also gives a real one-edge
occurrence path, compares variable witnesses and transports quantified
body truth under explicit induction and inclusion conditions. The full
typed theorem remains open.

## What the comparison proved

Indices are zero based in entry 31. For the intended application keep
the same S, M, G, d, s, t, `fol_interpretation(S,M)`,
[fol_wf_node](binding.miz#L8-L14) and both environments at the same b.
Set D to M.domain. These set lemmas use just the indicated premises.
They neither infer formation from codes nor require D or the tables to be finite.

* **201–202**. [FreeFreshCriterion](model_free_agreement.miz#L730-L873)
  takes both [assignments](semantics.miz#L54-L65). For every a and reads
  g(a) = v, h(a) = w, either v = w or a is natural and does not occur in t.
  This condition is equivalent to [free_transfer](model_free_agreement.miz#L4-L10),
  the exact directed premise. A read in h puts a in G. Context membership
  gives naturalness, and at an occurrence the transferred g value must
  equal the h value by functionality. Conversely a g read supplies a key
  in G, so h has a read there. At an occurrence the alternative allowing
  disagreement is impossible. No blanket assumption that occurrences lie
  in G is needed. The test is symmetric by exchanging the two reads.
  The separate swapped-environment theorem did not pass.
* **184–186**. [FreePrependSequence](model_free_agreement.miz#L12-L51)
  bounds the nodes of any path sequence P by its second projection
  together with t. The original push construction over that set places
  t at zero and shifts the old nodes. This carrier is independent of D.
  [FreeChildOccurs](model_free_agreement.miz#L53-L210) starts with the
  singleton listing of Free(a). The only edge index is zero. Its successor
  reads the old head and the supplied `fol_child(t, fol_free(a))` justifies
  the edge. For natural a this proves `fol_occurs(t,a)`. Only the
  [source child relation](binding.miz#L24-L47) supplies edges. Neither
  keys of argument sequences nor symbol IDs supply child edges.
* **188, 199**. [FreeLocatedRead](model_free_agreement.miz#L212-L307)
  recovers naturalness from the assignment read and uses BindingFreeOccurs
  at the root or 186 at an immediate child.
  [FreeVariableComparison](model_free_agreement.miz#L573-L728) takes two
  independently witnessed instances of [lines 126–127](semantics.miz#L122-L131)
  at the same node u. In `free_at(g,b,u,a,v)`, fixing a as the witness
  of either existential gives exactly its matrix. The other witness is k.
  Constructor separation excludes mixed tags, injectivity gives a = k,
  and 188 or functionality of the same stack gives v = w. This uses
  supplied leaf alternatives. Inverting the full typed clause, including
  exclusion of its application alternative, remains open.
* **191–192**. [FreeDescend and FreeBodyEnvironments](model_free_agreement.miz#L309-L417)
  require `free_inside(t,u)`, meaning every occurrence in u occurs in t.
  This syntax-only inclusion is **open in general**. For All(p) and Ex(p)
  the proof obtains the child relation from the constructor, recovers
  the tuple length at the supplied successor e and gives both environments
  with the very same c for any original push of v. The two assignments
  stay unchanged and their directed agreement now holds on p.
* **194, 197, 203**. [FreePriorTruth and FreeBodyTruth](model_free_agreement.miz#L419-L571)
  use the [original table and prior tests](semantics.miz#L96-L111).
  The open induction hypothesis `free_stable` requires membership
  agreement in each matching formula table V at j in i, for every eligible
  assignment pair and shared stack at e,p. It supplies no current row,
  earlier witness or truth bit. Given a true prior, retain j, its judgement
  and H(j) = V. Truth is membership since one differs from zero. Transfer
  membership, then use the same j,V in the other prior.
  [FreePushedTruth](model_free_agreement.miz#L875-L952) reuses c in both
  directions of the exact inner existential in [lines 153–159](semantics.miz#L153-L159)
  for each v. The universal still ranges over every v in D. The existential
  retains the domain guard in push. Here E,H,i stay fixed while g changes
  to h. [#233](https://github.com/aabaa/mizar-evo-formal/pull/233) and
  [#234](https://github.com/aabaa/mizar-evo-formal/pull/234) compared histories
  with one assignment.

Under the original WF guard, the natural nonoccurrence alternative in 202
is exactly [fol_fresh](binding.miz#L49-L62). Given an actual `fol_fv`
witness V, the same absence is a outside V. These are source
correspondences. No typed FV instantiation, existence or containment
theorem was checked. Formation through [derivations](syntax.miz#L284-L351),
the general path extension, discharge of the table induction hypothesis,
the remaining constructors, trace construction and the step to
[semantic values](semantics.miz#L186-L196) are outstanding. No original
statement closed. No claim of evaluation or of Value or Trace existence.

## Exact linked input

Use the scratch 2026 package from Binding trial 19-path with unchanged
Cargo.toml, Cargo.lock, empty src/lib.rs and the full original modules
`fol.syntax`, `fol.binding` and `foundation.integers` under src.
Replace its entry with src/fol/model_free_agreement.miz assembled as below.
Copy one-based inclusive ranges with line endings and add a single LF
between ranges. All proof dependencies below are checked **in the same
entry**. There is no official semantics or theorem import, standalone
suffix check or reuse of a proof artifact.

| Source | Source lines | Entry lines |
| --- | --- | --- |
| P | 1–3 | 1–3 |
| B | 5–6 | 5–6 |
| P | 5–2077 | 8–2080 |
| [collection_lemmas.miz](../foundation/collection_lemmas.miz) | 130–188 | 2082–2140 |
| A | 191–201, 1203–1224 | 2142–2152, 2154–2175 |
| B | 8–120, 360–473, 4976–5008 | 2177–2289, 2291–2404, 2406–2438 |
| Z | 13936–14000 | 2440–2504 |
| [semantics.miz](semantics.miz) | 54–65, 96–111 | 2506–2517, 2519–2534 |
| Q | 313–318 | 2536–2541 |
| [New suffix](model_free_agreement.miz) | 1–952 | 2543–3494 |

* P is [model_push.miz at #229](https://github.com/aabaa/mizar-evo-formal/blob/ab92be1843b1e26cf0fcf2c10fa7c33c9e3ff923/formal/fol/model_push.miz),
  attempt 11. Lines 1364–1369 and 1371–1380 match semantics.miz 8–13
  and 67–76 byte for byte.
* B is [binding_results.miz](https://github.com/aabaa/mizar-evo-formal/blob/203e324161f342072eed1973c220f1063960d848/formal/fol/binding_results.miz).
  A is [natural_addition_bridge.miz](https://github.com/aabaa/mizar-evo-formal/blob/e6fef24af71ade4a217e1cdc41f2470703bb4bb4/formal/foundation/natural_addition_bridge.miz).
  Both sets of excerpts also match assembled Binding trial 57.
* Z is the assembled Binding zero 19-path entry, SHA-256
  `47f0b728092574cff85e42e96bf2d50f86ba3ee000429a09a16cf1fa86d7380f`.
  Its range is binding_identity.miz 153–217 in that trial, including
  BindingPathWitness. Q is [model_formula_agreement.miz](https://github.com/aabaa/mizar-evo-formal/blob/b192d3bdfdac3c5dfe4df0cfef6ec03626bfa482/formal/fol/model_formula_agreement.miz),
  attempt 10. Only the pushed-truth definition is used from Q.

## Comparison and controls

The existing [comparison processor](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
ran offline, CPU 4, one thread, GPU visibility disabled, with PROBE
denoting the frozen imported binary. From each scratch package the command was

```sh
/usr/bin/taskset --cpu-list 4 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$PROBE" fol.model_free_agreement indexed
```

| Input | SHA-256 |
| --- | --- |
| Binary | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |
| Suffix | `0243d30519394ae9d796128472790c14bd422c2506eae45d8aaedc328f34c126` |
| 31-pushed assembled entry | `269ec533768432b458f16953832351a9cab57ac27b0de0941345bd9edb753ead` |

**31 loaded and collected 204 items, Kernel schema 1, release registration
views 0, exit 0, empty stderr.** The suffix adds 12 theorems and 10
private definitions. Controls 32–36 each collected 204 and exited 1
at `kernel.theorem.unproved`. They removed the child edge, propagated
from child to parent, required occurrence at a differing key, replaced
the second stack by g or tested the second prior at b instead of c.
A sibling can introduce another free ID. A bound read can differ from
a free read at the same number. The refusals supply no countermodels.

The 36 distinct packages include 11 overlapping passes. 01 lacked the
Cargo search path. 02 and 10 stopped at intake. Direct reverse lookup
(03–04), general edge displacement (06–07), common witness construction
(08–09), full clause inversion (11–12), existential leaf transfer (13–14),
graph restriction (18–19), swapping the environment package (27–28)
and the single-key FV test (29–30) stayed unproved. Each stopped after
correction. Splitting the observations and tag cases resolved the
variable comparison in 24 after 23. No failed prefix receives credit.

The external author evidence retains packages, source maps, prior bytes,
controls, streams, UTC times, limits, exits and hashes. The author checked
input identity and indexed proof rows. Independent audit and signed
receipt remain pending. No old standalone replay, rebuild, pin change,
upstream, Kernel, axiom, admission or TCB change, pilot execution,
R generation or P ⇒ R validation.
