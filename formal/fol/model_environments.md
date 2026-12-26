# Earlier argument rows and values

Unsigned [#39](https://github.com/aabaa/mizar-evo-formal/issues/39) author comparison,
FOL-03/v1 over FOL-01/v1, 2026-12-26 UTC. Formal base
`ab92be1843b1e26cf0fcf2c10fa7c33c9e3ff923` (#229).
[Independent semantics and grammar references](semantics.md#authority-and-assumptions)
at unchanged pin `22d63fd0673b9b00e589ef4c363f67ca350277ec` include the
predicate-parentheses caveat. The pin was not run.

**The [new fragment](model_environments.miz) proves a finite selection
and argument construction in the assembled comparison entry.** Its 27
theorem rows and 17 private auxiliary definitions occupy indices 102–145.
Original definitions and open statements are unchanged.

| Result | Exact scope |
| --- | --- |
| [ModelOccurrenceTuple](model_environments.miz#L1299), 145 | Given a sequence E of length L, i in L and the [syntax argument conditions](model_environments.miz#L299-L303), construct a length-n tuple of indices in i. Every stored index points to the corresponding term judgement at depth d. No interpretation, environment or semantic history occurs in this theorem. |
| [ModelSemanticArgsExist](model_environments.miz#L1240), 143 | For those argument conditions, an original environment and [earlier history](model_environments.miz#L399-L417), construct r satisfying the full [fol_semantic_args](semantics.miz#L113-L120). H is a sequence of length i. Each earlier term judgement at depth d must have a matching term table in H. This is a conditional step for extending a trace. |
| [ModelApplicationWitness](model_environments.miz#L1258), 144 | With the same inputs and an interpretation function table at arity n, some such r has an output in D and every two outputs at that r agree. The function table is distinct from the semantic table to be built at i. |

[Each position](model_environments.miz#L5-L77) has a prior term by the common
[application and atom condition](syntax.miz#L281-L303). Separate its matching
indices inside i and take the least by the original natural extrema. Transitivity
and irreflexivity exclude two distinct minima. Separating these choices in
n × i gives a sequence, independent of the environment. At a valid (g,b) the
[chosen row](model_environments.miz#L603) gives a single value in D. Separate
the [value graph](model_environments.miz#L641-L659) in n × D, prove its
[tuple laws](model_environments.miz#L891) and use the same term, index, table
and value to witness the original prior at each position. This works for
n = 0, repeated terms and infinite D. No agreement across duplicate rows
or choice of derivation is assumed or proved.

## Reproduction and limits

Comparison [6a41df21970ca98c7549e5c134069dd03f91e567](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567),
fixed imported probe SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
Attempt 23 used the 35-application package layout and unchanged full
`fol.syntax`. Build the entry `src/fol/model_environments.miz` from these
inclusive lines in order, appending one blank line after **each** range.
Append this directory's entire new fragment at line 661.

| File in formal/fol | Ranges |
| --- | --- |
| model_table.miz | 1–3 |
| semantics.miz | 8–13, 54–65, 78–103, 105–111, 113–120 |
| model_push.miz | 714–733, 402–432, 545–613, 1133–1183 |
| model_table.miz | 52–71, 184–258, 273–406, 605–651 |
| semantics.miz | 15–24 |
| model_table.miz | 866–924, 1006–1070 |

Entry SHA-256 `6941c573d87510a6626186bc9e116de35feb9e50cce33beffa44e179c5a47130`.
From the scratch 2026 package, offline, single thread, GPU visibility disabled,
with PROBE denoting the binary above, the command was

```sh
/usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$PROBE" fol.model_environments indexed
```

23 loaded and collected 146 items. Kernel schema 1, release registration
views 0, empty stderr, exit 0. The check links syntax and checks the excerpts
locally. No standalone fragment or full typed import check. The author bundle
contains the probe sources, locks, 27 distinct inputs, span maps, argv, UTC,
hashes, raw streams, exits and indexed results under `author/`, with
`attempts.tsv`, `theorems.json` and `SHA256SUMS`. No old standalone replay.

Controls 24–27 each collected 146 and exited 1 at `kernel.theorem.unproved`.
They substituted the current index for strict precedence, dropped child
coverage, used the syntax list as the output tuple or dropped earlier table
coverage. The minimum block stopped at intake (04) before explicit witnesses
(05). Index projections (06→07), row availability (09→10) and the application
proof (17→18, removing a redundant expanded statement) passed after correction.

**No further original target closed.** Constant graphs (01–02), graph bounds
(19–20) and variable-table lookup (21–22) remained unproved after one
correction each. The diagnostic gives no line. Their drafts are in the raw
inputs only. Even a bound G × D or d × D on individual rows would leave
collection of all admissible graphs open. The [comparison description rule](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6039-L6047)
has no direct power-set or function-space case. Projecting a supplied term
table cannot justify constructing it. ModelTraceExists still needs independent
environment collection, all table clauses and induction preserving earlier
steps. ModelValueExistsUnique additionally needs agreement between occurrences
and derivations. The [typed collector limit](model_comparison.md#controls-and-limits)
was not rerun. Consequence laws remain open. No upstream, Kernel, axiom or
pin changes, pilot execution, R generation or P ⇒ R validation. Independent
audit remains with the parent.
