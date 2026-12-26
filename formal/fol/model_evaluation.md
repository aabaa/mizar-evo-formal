# Constructing formula tables over a supplied carrier

Unsigned author comparison for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39),
FOL-03/v1 over FOL-01/v1, 2026-12-26 UTC. Formal parent
`d6e0727bd9010c10722f54ee4ed9a192765cf9aa` (#230), tree
`c4f44a91569ef95f8bd6e6ec2f9a7153245c0f23`. The [independent rules and
language references](semantics.md#authority-and-assumptions) at pin
`22d63fd0673b9b00e589ef4c363f67ca350277ec` retain the predicate-parentheses
caveat. The pin was unchanged and was not run.

**The comparison Kernel checked 12 new theorems** in the
[assembled fragment](model_evaluation.miz). Every table construction
takes [an explicit set C](model_evaluation.miz#L46-L57) of exactly the
pairs (g,b) satisfying `fol_environment(D,G,d,g,b)`. Constructing C
remains open. D, C and the tables may be infinite.

## Fixed child tables

Take A and B from earlier formula rows and R and S from earlier term
rows at depth d. [EvalChildTables](model_evaluation.miz#L136) (163)
constructs six sets simultaneously by separation inside C and proves
`fol_semantic_table(D,G,d,fol_one,V)` for each. This shape argument works
even for arbitrary child sets. [EvalChildMembership](model_evaluation.miz#L273)
(164) characterizes every set key. For a pair in C the tests are

| Table | Condition at the same pair |
| --- | --- |
| Negation | A reads zero |
| Conjunction | A and B both read one |
| Disjunction | A or B reads one |
| Implication | A reads zero or B reads one |
| Biconditional | A reads one iff B reads one |
| Equality | R and S read a common term value |

[EvalFiberRead and EvalFiberPartition](model_evaluation.miz#L359-L417)
(171–172) separate the keys in C at which a table V gives a specified
`fol_table_value`. One gives membership in V and zero gives the complement
within C. [EvalChildRegions](model_evaluation.miz#L475) (174) expresses
the five connective sets through those child reads. In particular two
absences inside C make the biconditional true. Outside C even that table
excludes the pair.

[EvalEqualityRegions](model_evaluation.miz#L592) (176) uses the same
witness in two sort-zero reads. The zero region excludes every common
value. For valid term tables at a valid environment,
[ModelTermAtEnvironment](model_table.miz#L232) supplies each total and
single-valued read. [EvalJoinValues](model_evaluation.miz#L284) (165)
uses these read laws to show that the join holds iff the two observed
values coincide. These are separate checked steps.

## All earlier witnesses

Choosing a child table does not settle the existential search in
[FolSemanticPriorDef](semantics.miz#L105-L111). For example, if two
matching rows disagree, a selected true row alone would miss a false
witness for negation. The second construction keeps the whole search.

[EvalClauseDef](model_evaluation.miz#L6-L31) uses the exact body of
[FolTruthClauseDef](semantics.miz#L138-L160) with `M.domain` replaced by
D and `M.predicate_values` by P. The author compared those bytes after
the two substitutions. All constructor tests, strict priors, argument
conditions and quantifier ranges remain. [EvalExtensionLookup and
EvalExtensionExists](model_evaluation.miz#L33-L87) (152, 155) separate
this test inside C and prove the resulting formula table valid.
[EvalClausePartition](model_evaluation.miz#L421) (173) identifies its
zero and one regions with failure and success of that test inside C.
H is a parameter. No current table, trace existence or agreement between
occurrences is a premise. A missing child table supplies no prior
witness. Absence from an available formula table gives zero.

[EvalApplicationCell and EvalCellLookup](model_evaluation.miz#L331-L357)
(168–169) also construct a graph inside C × D. For an environment key
and v in D the cell test reads the function table T at the argument
tuple built with one fixed sequence R of earlier indices. The intended
instance uses [model_indices and ModelConstructArguments](model_environments.miz#L1179)
under [#230's assumptions](model_environments.md). The graph lookup
theorems allow arbitrary R. They leave totality, functionality and the
complete sort-zero table proof open.

No original target closed. The typed interpretation bridge, connecting
fixed choices to arbitrary priors, preservation through history extension,
trace induction and agreement across derivations remain open. See
[ModelTraceExists and ModelValueExistsUnique](semantics_lemmas.miz#L12-L28).
No model existence, official acceptance, pilot execution, R generation
or P ⇒ R validation follows. Original definitions, upstream, Kernel,
axioms and TCB are unchanged. Independent audit remains with the parent.

## Portable assembly and comparison

Use the existing minimal 2026 package from
[#230 attempt 23](model_environments.md#reproduction-and-limits).
Preserve Cargo.toml, Cargo.lock, src/lib.rs and the complete src/fol/syntax.miz.
Replace the entry with src/fol/model_evaluation.miz assembled in this
order. Use one empty line between ranges and retain the last newline.
Source ranges are inclusive and relative to this directory.

| Input | Entry lines | Indices |
| --- | --- | --- |
| Complete assembled #230 entry, reproducible from its range map | 1–2013 | 0–145 |
| model_table.miz 73–182 | 2015–2124 | 146–148 |
| semantics.miz 67–76 | 2126–2135 | 149 |
| model_evaluation.miz 1–705 | 2137–2841 | 150–176 |

| Input | SHA-256 |
| --- | --- |
| #230 prefix | `6941c573d87510a6626186bc9e116de35feb9e50cce33beffa44e179c5a47130` |
| New fragment | `f801cf6b4c117f0e0372cf7661741cac1eedfc85ac44fb7a1d2f16d8470748e5` |
| Attempt 31, 101662 bytes | `19b2bb4588d86a472eb5bc63eec38150583a1f73b0e8d62c594d25cfb5a0642a` |
| Existing imported probe | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |

From the scratch package with PROBE denoting the existing binary at
[comparison revision 6a41df21](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
and the installed Cargo on PATH, the command was

```sh
LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$PROBE" fol.model_evaluation indexed
```

**31 loaded and collected 177 items, Kernel schema 1, registration
views 0, empty stderr, exit 0.** Syntax was linked. The proof dependencies
were checked locally in the assembled entry. The suffix contains 15
private definitions and 12 theorems. No standalone replay, typed import
check, rebuild or proof artifact reuse.

## Attempts and controls

The unsigned author evidence includes 35 distinct packages, suffixes,
source hashes, exact argv, environment, UTC intervals, streams, exits,
before/after hashes, control diffs and indexed results. Passes 04, 11,
13, 16, 19, 20, 24, 27, 29 and 31 overlap. Only 31 is counted above.
01 lacked Cargo on PATH. 02–03, 05–07, 09–10 and 14–15 stopped at
`subset.source.unsupported_or_inconsistent`. Direct Boolean shape (08),
direct combined and individual bit proofs (17–18), application reads
(21–22) and prior/equality clause packages (25–26) reached
`kernel.theorem.unproved`. These branches stopped. The separate extension
shape, fiber partition, child regions and shared-value proofs passed
after revisions (12→13, 23→24, 28→29, 30→31).

Four single edits to 31 each collected 177, exited 1 and reported
`kernel.theorem.unproved`. The probe supplies no failing line or
countermodel. The last column gives the mathematical reason for each test.

| Control | Change | Boundary case |
| --- | --- | --- |
| 32 | Drop C from the biconditional in 164 | Both children omit an outside key. |
| 33 | Reverse implication in 164 | Only the consequent contains the key. |
| 34 | Join at C instead of x in 164 | Both term tables store a common value only at x. |
| 35 | Require the zero fiber for Y in 173 | A key in C where the clause holds belongs to the one fiber. |
