# Recovering the guards from a pending template table

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · SRC-05/v1 · FOL-01/v1 · LIB-01/v1

**Three comparison proofs passed. All 18 [typed targets](elaboration_lemmas.miz)
remain open.** In particular, the graph implication in TplCompletePending
checked. Applying it to a typed schema remains a separate obligation.

## What the proofs establish

Fix the parameter count n. The [pending table](template_instances.miz#L48-L63)
O has one extra key n for the instantiated constraint c. The other
positions must retain their exact guard formulas, even if two positions
store the same formula or a guard equals c.

| Case 18 index | Statement and proof |
| --- | --- |
| 103 | [TplSplitAt](template_guards.miz#L7-L50) takes any successor m of n, a graph O on m and the read O[n] = c. It constructs G by separating rows of O at keys in n and proves the full [lib_append(G,n,c,O)](../foundation/collections.miz#L47-L55). No prefix is supplied. |
| 104 | [TplSplitUnique](template_guards.miz#L52-L126) proves G = H and c = d whenever both (G,c) and (H,d) decompose O at n by lib_append. It transfers each guard through O, applies graph extensionality and uses functionality at n. The two successor witnesses need not be given or aligned. |
| 107 | [TplTableComplete](template_guards.miz#L128-L191) takes just the existential successor-domain graph condition and the constraint read. For every i in n, successor membership puts i in the same graph domain, so totality supplies a formula at i. The conclusion retains the constraint read. |

Together 103 and 104 give construction and uniqueness **at fixed n**.
For n = 0 the cut is empty and O retains its constraint. For repeated
values the cut removes only the last position. No finiteness assumption
on a formula universe, interpretation domain or evidence set enters
the proofs. The two private predicates at 105 and 106 name the table
condition and existence of a read. No existing definitions changed.

The direction differs from the forward append proof in
[#330](https://github.com/aabaa/mizar-evo-formal/pull/330), which fixes
G, n and c and determines O. The [#314 prefix](https://github.com/aabaa/mizar-evo-formal/pull/314)
does not identify competing guard and constraint decompositions.
[#325](https://github.com/aabaa/mizar-evo-formal/pull/325) treats actual
term substitution. Here the table is already given.

**Typed connection by inspection only.** Substitute D.parameter_count
for n in 105. Both conjuncts occur verbatim up to that substitution in
TplPendingDef. Applying 107 would yield the [original conclusion](elaboration_lemmas.miz#L73-L77).
The comparison did not load TplPendingDef or check that application.
No schema, substitution, typ_guard derivation, truth, receipt or usable
instance follows from the graph condition. Different admissible choices
of guard ASTs can give different O. See the [guard evidence contract](elaboration.md#guard-evidence-contract).

## Reproduction

Unsigned author comparison against Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`.
The [specification pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. See [SRC-05 authority](elaboration.md#authority-and-exclusions)
for §§18.2.5–6 and 18.10 and the existing predicate notation caveat.
The shared [comparison processor](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
and probe are identified by historical metadata and binary digest.
No rebuild or formal pin check was made.

Use the saved edition 2026 sequence_append case 05-full package from
Formal `78d67bfd0284a0e296c9dea963bf0f72a7982cb9`. Keep Cargo.toml,
Cargo.lock, src/lib.rs and the complete fixed fol/syntax and
foundation/{integers,collections} sources. For case 18 concatenate
these inclusive LF lines without inserting bytes into
`src/foundation/sequence_append.miz`.

| Source | Source lines | Entry lines |
| --- | --- | --- |
| [sequence_append.miz](https://github.com/aabaa/mizar-evo-formal/blob/78d67bfd0284a0e296c9dea963bf0f72a7982cb9/formal/foundation/sequence_append.miz) | 1–157 | 1–157 |
| [collection_lemmas.miz](../foundation/collection_lemmas.miz) | 78–84, 115–213 | 158–263 |
| [template_guards.miz](template_guards.miz) | 1–191 | 264–454 |

The suffix starts at byte 8676. No open theorem enters this package.
Use the exact offline environment in the saved case 18 command.sh.
From the package root the invocation was

```sh
/usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" foundation.sequence_append indexed </dev/null
```

2026-12-26 23:44:25.294017121–23:44:26.268084665 UTC, exit 0,
108 collected, Kernel schema 1, zero registration views, empty stderr.
The proof blocks are local to this linked entry. There was no standalone
suffix check, full source import, reusable proof artifact, pilot execution,
R generation or P ⇒ R validation. Kernel, TCB, axioms and qualification
are unchanged. Independent root audit and specialist review are pending.

| SHA-256 | Digest |
| --- | --- |
| IMPORTED | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| Suffix | `e42f3a90f253c8453331afd3e5b9fd71182cec347a1e216e7910af8e08eabc9a` |
| Entry | `516627274e92634b055f8e7b049cd862ac6f6f79a6f4844fdf54e2765a3634c3` |
| Stdout | `41fd186f5855e343362b75de201a3db42f0b615647b096ab91ad5fafefff164c` |

## Attempts and stops

The separate choice archive records all 23 distinct entries, exact packages,
commands, UTC intervals, exits and raw streams. Only 18 counts. Intake
means `subset.source.unsupported_or_inconsistent` and unproved means
`kernel.theorem.unproved`. Both exited 1 without identifying a failed leaf.

| Cases | Observation |
| --- | --- |
| 01–02, 03–04 | Two reduction name arguments stopped unproved, first the disagreement set and then competing positions. No FQN result. |
| 05–06 | Split, then inverse uniqueness passed. Both overlap 18. |
| 07–08 | Combined existence and uniqueness with hidden length stopped at intake. |
| 09–10 | All-key read classification stopped at intake. |
| 11–12 | Evidence coverage equivalence stopped unproved. |
| 13–14 | Recovering a decomposition from a nonempty sequence alone stopped unproved. |
| 15–16 | Comparing different proposed arities stopped at intake then unproved. |
| 17–18 | Direct guard existence unproved. Naming the existential read in the intermediate universal proof passed. |
| 19–23 | Each single-line mutation collected 108 and was unproved. |

For the controls take n = 0, m = 1, c = d = 1, G = H = ∅ and O = [1].
Cutting at m retains the constraint (19). G differs from O (20), c differs
from n (21), the table does not store 0 at 0 (22) and it has no key 2
(23). These are hand counterexamples. The observed refusals alone do
not establish falsity.
