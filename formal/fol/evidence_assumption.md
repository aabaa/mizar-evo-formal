# Adding the negated goal to a finite theory

Unsigned author comparison for [Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39),
ASSURE-06/v1 and FOL-01–04/v1, at
`94a252c69d40df8a67623819ed0169b890e5fdd4`.
**Five local helpers checked.** Every finite A admits a unique finite
extension by any set code r. Two proofs concern actual earlier truth
reads. The fifth gives both cases for the assumptions left unsatisfied
relative to a set X. The application to typed satisfaction below is
**informal**. [EvidenceRefutationSound](evidence_lemmas.miz#L13-L18)
and the other eight original targets remain open.

## Checked scope

Indices are from case 14. The [fragment](evidence_assumption.miz) uses
the original [addition rule](evidence.miz#L121-L126) and
[finite listing](syntax.miz#L237-L244). The only new definition is the
private set difference `ev_outstanding(A,X)` at index 90.

* **86 [EvidenceAssumptionExact](evidence_assumption.miz#L5-L52).**
  If A has set members, any C satisfying the rule is A ∪ {r}.
  The rule compares membership only for sets. For an arbitrary object z
  in C or A, the corresponding set-member condition supplies a set
  equal to z. For z = r use r itself. This gives the object equivalence
  needed for extensionality. The guard on A comes from finiteness or
  from [FolTheoryDef](semantics.miz#L214-L220).
* **87 [EvidenceAssumptionFinite](evidence_assumption.miz#L54-L90).**
  From `fol_finite(A)` alone take `prod_adjoin(A,r)`. Prove finiteness,
  the actual rule, membership of r and equality of every other output
  to this witness. In particular any C supplied in the refutation
  statement is this finite set. When r is already present C equals A.
* **88 [EvidenceAssumptionNegation](evidence_assumption.miz#L92-L127).**
  At j ∈ i require the formula judgement for p at depth zero in E and
  the table V at the same j in H. Absence of (g,0) from V yields a
  [zero table value and strict prior](semantics.miz#L96-L111). Witness
  the [negation alternative](semantics.miz#L144-L145) for Not(p) by p.
  A missing H row cannot supply this argument.
* **89 [EvidenceAssumptionKeep](evidence_assumption.miz#L129-L197).**
  Under E ⊆ F, H ⊆ K and i ⊆ m, any earlier truth read for q at
  depth zero and (g,0) survives in F,K at m. The proof retains the
  original j and V, transferring both stored pairs separately.
  It requires neither graph functionality nor agreement across rows.
  It makes no claim that arbitrary enlargements are semantic traces.
* **91 [EvidenceAssumptionOutstanding](evidence_assumption.miz#L199-L282).**
  For any X and the same premises as 86, C ∖ X equals A ∖ X if r ∈ X.
  Otherwise it equals (A ∖ X) ∪ {r}. This includes repeated additions.
  The proof uses 86 and proves both set equalities on arbitrary objects.

The listing proof at 82 takes an arbitrary witness R,n to finiteness.
It constructs the successor length and appends (n,r) with `PilotPush`.
The [append condition](../foundation/collections.miz#L47-L55) retains
the biconditional on old reads. Index 80 proves exact range by copying
old positions and using functionality at n for the last position.
Thus for any supplied C, informally, x ∈ C iff either R reads x at
some index in n or x = r. Appending r still works if an earlier row
already reads r. The listing proofs are reused. A separate new theorem
returning all those reads for the caller's C did not check.

[PR #323](https://github.com/aabaa/mizar-evo-formal/pull/323) at
`e5775f01` discharged a singleton over the empty context.
[PR #326](https://github.com/aabaa/mizar-evo-formal/pull/326) at
`d22e1a1e` constructed two conjunction histories and a truth prefix.
Here A and r are arbitrary, and the two read proofs work on supplied
graphs. Neither earlier history is a premise.

## From the set calculation to satisfaction

**Informal derivation from the definitions.** Fix S,G and a theory A.
Write Sat(q) for [fol_satisfies](semantics.miz#L206-L212) at S,M,G,
depth zero, g and the empty stack. Write Models(T) for
[fol_satisfies_theory](semantics.miz#L222-L229) with that same M,g.
Suppose `ev_add_assumption(A,r,C)`.

1. C is a theory iff r is well formed at S,G,0. Necessity follows by
   reading r in C. For sufficiency retain the signature and context
   guards of A and the set-member guard of C. Each member is either
   already formed in A or equal to r.
2. **Models(C) iff Models(A) and Sat(r).** From left to right, restrict
   the universal premise test to A and read r. For the converse, Sat(r)
   entails formation by [FolSemanticValueDef](semantics.miz#L186-L196)
   and the formula case of [FolWfNodeDef](binding.miz#L8-L14), since
   1 ≠ 0. Step 1 supplies the theory guard. Keep the interpretation and
   assignment from Models(A). Every q in C now has its original truth
   witness or the witness for r. Equivalently, separate X = {q ∈ C |
   Sat(q)} inside C. By 91 the outstanding set for C is empty exactly
   when that for A is empty and r ∈ X. This use of separation and the
   typed instantiation of X are outside the mechanical result.
3. By [FolSatisfiableDef](semantics.miz#L248-L254), C is satisfiable iff
   **one** M,g satisfies A and r together. Both directions reuse the
   same existential witnesses from step 2. Satisfiability of A alone
   does not suffice. Adding False to the empty theory illustrates why.

For [refutation](../proof-plan-evidence.md#replay-and-ordered-rup)
take r = Not(p). A countermodel to the goal must supply Sat(Not(p))
before step 2 applies. Failure to find a truth witness for p does not
by itself supply a negative table read. The following explains the
remaining semantic argument under the [stated set-theoretic background](semantics.md#authority-and-assumptions).

* Start with the depth-zero syntax derivation for p. Informally build
  tables along its finite order. At each term row use assignment or
  stack lookup for a variable. At an application choose the least
  matching earlier term row for each argument, read that row at the
  same environment and use the resulting tuple in the function table.
  The formation witnesses, exact domains and total functions are needed
  here. At a formula row separate the environments satisfying the whole
  [truth clause](semantics.miz#L133-L160) using earlier tables.
  The required table constructions and trace induction remain unchecked.
* In such a trace the last table for p must omit (g,0) if Sat(p) fails,
  since a hit would witness Sat(p). Append Not(p) after that row.
  The [formation arm](syntax.miz#L306-L307) uses the old last index.
  Strict earlier reads at old indices do not see the appended row.
  By 88 the new truth test holds at (g,0), so separating the new table
  by the full test would give Sat(Not(p)). This still requires the
  actual syntax and semantic trace extensions.
* Step 2 then puts M,g in C. Replay soundness for the given derivation
  of False would force Sat(False). No truth alternative has the False
  constructor. Formal exclusion needs row functionality, pair decoding
  and distinct tags. [Replay soundness](evidence_lemmas.miz#L8-L11)
  and [model trace existence](semantics_lemmas.miz#L12-L18) remain open
  obligations. Neither was cited as a fact.

## Reproduction and limits

The [specification pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. See
[Chapter 16 §§16.1–5](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md)
and the [predicate-parentheses caveat](semantics.md#authority-and-assumptions).
Only the supplied comparison executable for
`8e2656332727cea9d1db689732bab06e8b6cd202` was used. Its SHA-256 was
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`
before and after every run. No build, installation, network or pin run.

Case `14-outstanding` ran offline on CPU 5 with one worker in a fresh
2026 package with input from the null device. The command uses placeholders.
Exact argv, environment, package, driver, hashes, UTC times, exits and
raw streams are retained per case in
`../evidence/p-assumption-extension/author/<case>`.

```sh
taskset --cpu-list 5 prlimit --cpu=60:60 -- timeout --signal=KILL 60s \
  "$FIXED_COMPARATOR" fol.evidence_assumption indexed < "$NULL_DEVICE"
```

Use the Cargo manifest, lock, empty src/lib.rs and complete
[syntax.miz](syntax.miz) from the retained package. The only public
import is .syntax. Assemble src/fol/evidence_assumption.miz from these
inclusive LF-terminated lines with one additional LF between parts.
G and L are archived under `sources` in the same evidence directory.

| Source | Lines | Entry lines |
| --- | --- | --- |
| Fragment | 1–3 | 1–3 |
| G, graph.miz from #326 case 07, identical range in #323 case 14 | 5–469 | 5–469 |
| foundation/collections.miz | 47–55 | 471–479 |
| L, adjoin.miz from the collection comparison at `d1f29c6f`, case 03-product | 1023–1350 | 481–808 |
| evidence.miz | 121–126 | 810–815 |
| semantics.miz | 96–111 | 817–832 |
| Fragment | 5–282 | 834–1111 |

| Material | SHA-256 |
| --- | --- |
| G | `3151477cb035861949e938e52adce90d99727517ee32af7e9b9df236567efc0e` |
| L | `f2d626a2480395e51e5a544c7da391cad65bbd7a1f151bc08cb8b9d85c872a35` |
| Fragment | `771a3de7cb226a9ef5c5cca6222d0b169080c4f378b893b8f91b051f408af1ec` |
| Entry prefix, first 27080 bytes | `6c5a2bcaf1cf50cc90fdb0cf9ef5baed131d0cfe6ac655e06b2d49cf39e64d65` |
| Entry | `6d54d237ad72d79d483f5e5760631086668ab1ea187da66c4c58a67574924de0` |
| Indexed stdout | `dda8b05c4c32f0bab83d9697e74c874a96879abf49b1d25b479017f48ab0e591` |

At 2026-12-27 00:23:23.411190–00:23:24.418638 UTC the comparison
exited 0 with empty stderr, `collected 92`, `kernel 1 Hash(...)`,
`registration views 0` and steps for all five new and five reused local
proofs. No displayed proof citation uses imported theorem rows 57–59.
The fragment requires assembly. There was no standalone check or linked
check of the complete original semantics and evidence modules.

## Attempts and invalid controls

All failures exited 1. Intake denotes `subset.source.unsupported_or_inconsistent`
before a collection count. Unproved denotes `kernel.theorem.unproved`.
Neither identifies a failing step.

| Cases | Observation |
| --- | --- |
| 01 | Exactness and finite existence passed at 86 items. |
| 02–03 | Joint append and range for supplied C unproved at 87. Separating the arbitrary append characterization from construction stopped at intake. |
| 04–05 | Exploratory set-field expansions of the theory equivalence, then formation transfer alone with the semantic dependencies removed. Both stopped at intake. No typed check. |
| 06–07 | Full earlier-witness truth test unproved at 95. The explicit negation alternative passed at 89. |
| 08–09 | Read transfer unproved at 91. Separating the V witness with its singleton and transferring each pair explicitly passed at 91. |
| 10–11 | Combined truth reads for all members unproved at 92. Factoring graph growth from addition stopped at intake. |
| 12–13 | Negation table inside a supplied table, then filtering valid environments inside an arbitrary bound. Both stopped at intake. |
| 14 | Difference law and the four earlier helpers passed together at 92. |
| 15–16 | Combined finiteness and emptiness test, then a direct missing-member test at Not(p). Both stopped at intake. |

Controls 17–22 used the case 14 prefix. All collected 92 and ended
unproved. They respectively claimed C = A, took A as the extension
witness, replaced absence with presence in V, reversed table inclusion,
applied the unchanged-difference conclusion on a miss and omitted the
new element on a miss. These are altered proof inputs. Rejection gives
no semantic counterexample or evidence-checker verdict.

The private `verify.py` checked all 22 distinct records without replay.
See `attempts.tsv`, `theorems.tsv`, `correspondence.json` and the control
diffs. No older comparison input was rerun. No original definition,
axiom, Kernel, TCB, qualification or acceptance change. No pilot or
checker execution, R generation, P ⇒ R validation or independent audit.
