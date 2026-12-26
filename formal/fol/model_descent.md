# Least disagreement between two histories

Unsigned author comparison for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39),
FOL-03/v1 over FOL-01/v1, 2026-12-26 UTC. Formal parent
`e337611b9fb3fbd5b602039060000cf4f3e75b5c`, tree
`87f4d161d3a45947d9ccf7e021554340fd6d204a`. The [language references and
predicate-parentheses caveat](semantics.md#authority-and-assumptions) at
pin `22d63fd0673b9b00e589ef4c363f67ca350277ec` apply.

**If a left row fails comparison, there is a least such row. Every
strictly smaller left row agrees with every matching right row at every
common valid environment.** This supplies the earlier agreement needed
in a least-counterexample argument. Eliminating the least disagreement
by the semantic clauses remains open.

## What the comparison Kernel checked

Fix two syntax and table histories (E,H) and (F,J), bounds L and R, domain
D and context G. The [three private definitions](model_descent.miz#L4-L25)
use [term](model_agreement.miz#L360-L367) and
[formula](model_formula_agreement.miz#L78-L83) occurrences. A pair shares
the sort, depth d, tree t and environment (g,b). Each side supplies its
own syntax read and [table witness](model_table.miz#L605-L610).
The two indices may differ. There is no synchronization or uniqueness
assumption on occurrences.

At left index i, `model_agrees` quantifies over **all** k in R, d, t, g,
b, v and w. Given [fol_environment](semantics.miz#L54-L65) and paired
reads it requires v = w. Thus a dispute is the negation of this universal
test. A missing matching read alone cannot cause one. Separation bounds
only the left indices by L. Neither the domain nor the collection of
environments needs to be enumerated.

| Index | Proved in the assembled entry |
| --- | --- |
| 193 | [ModelDisputeIndex](model_descent.miz#L27-L31) characterizes membership in the separated set exactly. |
| 194 | [ModelFirstDispute](model_descent.miz#L33-L99) uses a failing i in natural L to show that the set is nonempty and contained in L. [PlanNaturalSubsetMinimum](model_push.miz#L1133-L1183) gives an inhabitant of its set of minima. |
| 195 | [ModelUnequalPair](model_descent.miz#L101-L127) shows that actual unequal paired reads at a valid environment with k in R refute the left row's universal test. |
| 196 | [ModelDisputeDescent](model_descent.miz#L129-L195) proves failure at any such minimum m and agreement for every j in m. Transitivity gives j in L. Another dispute there would imply m = j or m in j. Either would force m in m, excluded by [FolNaturalDef](syntax.miz#L193-L204). |

The only naturalness premise for 194 and 196 is on L. For the intended
application take L and R to be the respective derivation lengths.
Informally, if k is in natural R then h in k gives h in R. Thus 196
covers the right children needed by the [term](model_agreement.miz#L419-L426)
and [formula](model_formula_agreement.miz#L142-L149) comparisons whenever
the left child is in m. A pushed stack must still give an environment
at the body's depth. The checked results do not select a particular
right witness from the negated universal test.

These are results about supplied reads, even for histories without a
trace certificate. They use no interpretation fields beyond D. A common
interpretation, actual syntax coverage, constructor inversion and both
[semantic steps](semantics.miz#L162-L174) still have to justify the
current-row comparison. No full or restricted grammar is closed.
[ModelTraceExists and ModelValueExistsUnique](semantics_lemmas.miz#L12-L28)
remain open, including construction and independence of the chosen
derivations. No existence of a model, environment, table or trace follows.
No original target closed. The other open FOL-03 obligations are unchanged.

## Reproduction and limits

Use the [10-negation package and entry map](model_formula_agreement.md#reproducing-the-accepted-entry)
with its complete linked `fol.syntax`. Keep Cargo.toml, Cargo.lock and
the empty src/lib.rs. Replace the entry with src/fol/model_descent.miz.
Its lines 1–3495 are the exact 125,026 bytes of the accepted 10-negation
entry. Line 3496 is blank. Append [the entire suffix](model_descent.miz)
at lines 3497–3691 with its final newline. Items 190–192 are private.
The check is local to this assembly with linked syntax. It gives no
standalone suffix, typed semantics import or reusable artifact verdict.

| Input | SHA-256 |
| --- | --- |
| 10-negation prefix | `c4cba370f1fd6e95e5ba704f4f46e1e73ea1be5a858468c6e7900242673e68c8` |
| Suffix | `a928afabceac9032d3054a41fadf2243c0bbcd81000a924123810fb57a822985` |
| 03-descent entry | `e91a28bd9fee81e21797308992e8ac47c8de223f6d47ba968c031053e564ad01` |
| Existing imported probe | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |

The comparison processor [6a41df21970ca98c7549e5c134069dd03f91e567](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
ran on CPU 4 from each frozen scratch package. PROBE denotes the fixed
binary. The invocation used the prior offline environment with one thread,
GPU visibility disabled and the local Cargo directory prepended to PATH.

```sh
/usr/bin/taskset --cpu-list 4 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$PROBE" fol.model_descent indexed < /dev/null
```

**03-descent collected 197 items, Kernel schema 1, release registration
views 0, empty stderr, exit 0.** The recorded 11 new entry hashes are
distinct from one another and all 159 prior records (157 distinct hashes).
The eight prior packages and their results were checked by bytes only.
The separate #244 source contributes no prefix bytes.

* 01 exited 1 before loading with OS error 2. The old PATH lacked Cargo
  here. 02 added the unequal-pair proof and used the corrected PATH.
  It passed at 196 items. 03 added descent.
* 04–05 attempted a single smaller pair comparison, then a guarded
  specialization. 06–07 attempted a general induction rule with a local
  progress premise, then named the initial segment condition. 08–09
  attempted a direct endpoint reduction, then separated the occurrence
  projection and successor guards. These collected 198, 200, 199, 200,
  198 and 199 items respectively. Each reached `kernel.theorem.unproved`
  and exited 1. Each branch stopped after one correction.
* Controls 10 and 11 each collected 197 and failed with the same diagnostic.
  An arbitrary disputed index can have an earlier dispute. Unequal reads
  outside valid environments need not refute the guarded test. These
  refusals identify no failing proof line and supply no countermodel.

The unsigned evidence under `descent/` includes prior bytes and checks,
per-attempt pretest freezes, full packages, span maps, hashes, commands,
resources, raw streams, control diffs and revision evidence. Independent
audit remains pending. No prior input replay, rebuild, pin run, public
definition, upstream, Kernel, axiom or TCB change. No pilot execution,
R generation or P ⇒ R validation.
