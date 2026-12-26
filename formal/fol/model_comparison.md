# FOL-03/v1 stack and table proofs

Unsigned author comparison for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)
at Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`, 2026-12-26 UTC.
[Semantics](semantics.md) gives the independent rules and language references
at unchanged specification pin `22d63fd0673b9b00e589ef4c363f67ca350277ec`
(Chapters 9, 10, 13, 14 and 16, including the predicate-parentheses caveat).
The pin was not run.

**One of the twelve original statements passed the comparison Kernel.**
[ModelPushExistsUnique](model_push.miz#L2186) matches
[lines 6–10](semantics_lemmas.miz#L6-L10) byte for byte apart from removing
`open ` and replacing the terminating semicolon with the proof block.
The original modules remain unchanged. Each separate entry imports the complete
original `fol.syntax` and locally includes exact definition and proof excerpts.
No full typed semantics import, integrated package check or reusable proof
artifact is claimed. The three results overlap in their prerequisites.

| Entry and attempt | Collected | New theorem rows, including helpers | Last row (zero based) |
| --- | ---: | ---: | --- |
| [fol.model_push](model_push.miz), 11 | 130 | 15 | 129 ModelPushExistsUnique |
| [fol.model_prior](model_prior.miz), 29 | 95 | 7 | 94 ModelHistoryExtension |
| [fol.model_table](model_table.miz), 35 | 110 | 20 | 109 ModelApplicationRead |

## What the proofs establish

* **Stack.** [Tuple and push](semantics.miz#L8-L13) use the full original
  [nearest-binder rule](semantics.miz#L67-L76). For successor depth e, separate
  pairs in e × D. The head is (0,v). Every nonzero j in e has a predecessor
  k in d, unique by transitivity and irreflexivity. Conversely each old
  key's successor is in e by the least-cut argument. Its row exists exactly
  for the old value. The grid supplies shape and range even when D is
  infinite. Totality and functionality give the new tuple. Every proposed
  push has the same depth and contains each constructed row, so graph
  extensionality identifies it with the constructed stack. This includes d = 0.
* **Table.** [ModelTableValueExistsUnique](model_table.miz#L447) (83) proves
  existence in the correct range and uniqueness at one valid environment
  and one given table. [Formula reads](model_table.miz#L99) are one exactly
  on membership and zero exactly on absence. [Term cell inversion](model_table.miz#L282)
  recovers the environment and domain bound. Projecting an existing total
  term table supplies a bound for the set of all environments at that depth
  (89). A fixed history row has a unique read (94). A matching earlier
  judgement and table yield a prior value (96). Free and bound lookups and
  function application at a supplied argument tuple are total, single-valued
  and in D. No proof equates reads at different occurrences.
* **History.** [ModelHistoryExtension](model_prior.miz#L1042) appends one
  supplied table to a sequence of length n. For every i in n or i = n,
  both [earlier reads and argument tuples](model_prior.miz#L925) are
  preserved in both directions with the same witnesses, since j in i
  implies j in n. This append extends the table history only.

## Inputs and reproduction

Comparison processor [6a41df21970ca98c7549e5c134069dd03f91e567](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567),
existing imported probe SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
Each run used its own minimal 2026 package from append 05-full with
`src/fol/syntax.miz` and one entry. For each final package the recorded
command had this form, with ENTRY from the table and PROBE the frozen binary.

```sh
/usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$PROBE" "$ENTRY" indexed
```

All three loaded, collected, returned Kernel schema 1 and zero release
registration views, exited 0 and had empty stderr. Offline, single thread,
GPU visibility disabled. The author bundle contains `attempts.tsv`,
`theorems.json`, the probe sources and locks, and `author/<attempt>/`
with package bytes, span maps, before/after hashes, exact argv, environment,
UTC times, status and raw streams. No rebuild. The [independent audit](../../CONTRIBUTING.md#independent-audits)
and publication remain with the parent.

* Exact semantics.miz lines in push are 8–13 and 67–76. Table uses 8–13,
  15–24, 54–65, 78–103, 105–111 and 113–120. Prior uses 8–13 and 96–120
  with collections.miz 47–55. Pair comparison uses collection_lemmas.miz 118–128.
* Push takes graph and successor proofs from sequence_append.miz (05-full),
  extrema, member and predecessor proofs from natural_addition_bridge.miz
  (38-both, 631–925 and 1185–1200), and grid, cut and zero lemmas from
  injection_bound.miz (inclusive). The earlier predecessor candidate was
  marked unaccepted. Prior reuses the 05-full append construction and
  uniqueness proof with a new preservation step. Exact intervals and digests
  are in each inputs.json.

## Controls and limits

Six altered inputs collected and exited 1 at `kernel.theorem.unproved`.
They used the original stack as witness (13), inverted membership (20),
removed the environment guard (21), dropped the earlier-key subset (31),
omitted semantic arguments (36) or omitted strict precedence (37).
These are proof refusals. Attempt 12 had an invalid package filename and
30 accidentally duplicated 29. Neither supplies control evidence.
Attempt 01 stopped at intake before explicit witnesses. The first Kernel
checks of index coverage, tuple assembly, push construction, cell inversion,
environment projection, argument transfer and extension failed (02, 06, 08,
16, 22, 25, 28). Each revised proof passed on its next check. The diagnostic
does not identify a failing proof line.

**Eleven originals remain open.** ModelTraceExists still needs a bound for
all environments independent of any supplied term table, construction of
the correct table at each step and induction through the derivation.
The comparison profile's [bounded descriptions](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6039-L6047)
do not directly provide a function space. ModelValueExistsUnique also needs
agreement across duplicate rows and different derivations. Free-variable
agreement, assignment substitution, both substitution theorems, opening
and both quantifier clauses await those dependencies. Both consequence
theorems retain the typed model and assignment quantifiers. The
[single-segment collector](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L2991-L3013)
does not cover their mixed binders. These are static limits. Known typed
blockers were not rerun. No model existence, pilot execution, R generation,
P ⇒ R validation, upstream change or approval follows.
