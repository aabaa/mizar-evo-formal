# Agreement at earlier term occurrences

Unsigned [#39](https://github.com/aabaa/mizar-evo-formal/issues/39) author comparison,
FOL-03/v1 over FOL-01/v1, 2026-12-26 UTC. Formal parent
`d6e0727bd9010c10722f54ee4ed9a192765cf9aa` (#230, after #229), tree
`c4f44a91569ef95f8bd6e6ec2f9a7153245c0f23`. The [independent semantics and
language references](semantics.md#authority-and-assumptions) retain the
predicate-parentheses caveat at pin `22d63fd0673b9b00e589ef4c363f67ca350277ec`.

**Two semantic argument tuples agree if every pair of earlier reads of
the same term agrees.** The [induction hypothesis](model_agreement.miz#L4-L9)
compares a read before i in (E,H) with a read before k in (F,J), at the
same depth d and environment (g,b). It quantifies over all terms and both
values. It gives neither existence nor agreement at the current rows.
It remains to prove this hypothesis for the histories of interest.

## Proof in the assembled entry

The [suffix](model_agreement.miz) adds eight proved conditional or auxiliary
theorems and five private predicates. Indices below are zero based.

| Index | Theorem | Argument |
| --- | --- | --- |
| 156 | [ModelArgumentPrior](model_agreement.miz#L12) | At x in n, open the term and value witnesses from [FolSemanticArgsDef](semantics.miz#L113-L120). Functionality of a and r identifies both with the supplied reads. |
| 158 | [ModelLabelledGraphs](model_agreement.miz#L79) | Given pointwise equality under a common label, obtain the label from a and the other value from s by totality. Transfer every row of r to s. [PlanGraphEquality](model_push.miz#L126) uses exact domain n and graph shape to exclude extra rows and junk. |
| 159 | [ModelSemanticArgsAgreement](model_agreement.miz#L156) | Apply 156 twice to the same syntax read. The induction hypothesis gives pointwise equality, then 158 gives r = s. The two original argument predicates share D, d, g, b, a and n. |
| 160 | [ModelApplicationAgreement](model_agreement.miz#L234) | For two [application outputs](semantics.miz#L122-L130), the same function symbol in the same interpretation graph U gives T = W by [PlanGraphLookup](../foundation/collection_lemmas.miz#L157). Apply 159 and [ModelFunctionRead](model_table.miz#L1031) to the actual reads at r and s. |
| 161 | [ModelAtomAgreement](model_agreement.miz#L304) | For the same predicate symbol and graph, the second lookup gives the same extension. The [atom membership test](semantics.miz#L133-L140) agrees in both directions, including absence. |
| 164, 166 | [ModelPriorOccurrence](model_agreement.miz#L375), [ModelOccurrenceAgreement](model_agreement.miz#L428) | Expose both strict row indices and their own table witnesses. The [explicit row hypothesis](model_agreement.miz#L420-L426) for all j in i and h in k implies the prior hypothesis. No equality of indices is needed. |
| 167 | [ModelArgumentTransport](model_agreement.miz#L493) | Given the row hypothesis and a source tuple, use [ModelConstructArguments](model_environments.miz#L1179) on the destination. Its independent tuple equals the source tuple, so the source tuple itself satisfies the destination argument predicate. |

Only 167 requires a valid environment and destination coverage. It uses
[model_earlier](model_environments.miz#L399-L417) with J of length k, a term
table for each earlier depth-d term row, and [model_children](model_environments.miz#L299-L303)
for F at k. The other comparisons take supplied witnesses. They impose no
choice of derivation, common row numbering, global trace or finiteness of D
or the tables. Empty and repeated arguments are allowed.

The graph U and its domain A stand for the corresponding fields of the
[interpretation and signature](semantics.miz#L40-L52). The table law at n
is supplied for T. Extracting matching symbols, lists, lengths and table
laws from arbitrary typed clause witnesses remains open. These proofs
do not invert all constructors or establish the induction through the
semantic steps. [ModelTraceExists and ModelValueExistsUnique](semantics_lemmas.miz#L12-L28)
remain **open**, including independent environment formation and trace
construction. No original target closed. Original definitions and
declarations are unchanged.

## Reproducing attempt 12

Use the 2026 comparison package of [attempt 23](model_environments.md#reproduction-and-limits)
with unchanged complete `src/fol/syntax.miz` and one entry
`src/fol/model_agreement.miz`. The first 70,238 bytes (lines 1–2013) are
the entire previous entry, SHA-256
`6941c573d87510a6626186bc9e116de35feb9e50cce33beffa44e179c5a47130`.
The map below gives inclusive source and destination lines. Copy each range
verbatim in order and append one blank line after each except the final
suffix. Paths are relative to `formal/fol`.

| File | Source | Entry |
| --- | --- | --- |
| model_table.miz | 1–3 | 1–3 |
| semantics.miz | 8–13, 54–65, 78–103, 105–111, 113–120 | 5–10, 12–23, 25–50, 52–58, 60–67 |
| model_push.miz | 714–733, 402–432, 545–613, 1133–1183 | 69–88, 90–120, 122–190, 192–242 |
| model_table.miz | 52–71, 184–258, 273–406, 605–651 | 244–263, 265–339, 341–474, 476–522 |
| semantics.miz | 15–24 | 524–533 |
| model_table.miz | 866–924, 1006–1070 | 535–593, 595–659 |
| model_environments.miz | 1–1353 | 661–2013 |
| model_push.miz | 5–157 | 2015–2167 |
| semantics.miz | 26–31 | 2169–2174 |
| model_table.miz | 548–552 | 2176–2180 |
| ../foundation/collection_lemmas.miz | 148–188 | 2182–2222 |
| model_agreement.miz | 1–549 | 2224–2772 |

Suffix SHA-256 `84b546642095ebc07160a31a231e4c7554c8ac01eb6fde47aa5fb710a843d37a`.
Full entry SHA-256 `1cd6463d6872ff198ecda850b60dc8212f8f3d3dc51130b04bcdb63b07a6373f`.
The frozen imported probe at comparison
[6a41df21970ca98c7549e5c134069dd03f91e567](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
had SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
From each scratch package, offline, one thread, GPU visibility disabled,
with PROBE denoting that existing binary, the command was

```sh
/usr/bin/taskset --cpu-list 5 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$PROBE" fol.model_agreement indexed
```

**12 loaded and collected 168 items.** Kernel schema 1, release registration
views 0, empty stderr, exit 0. Syntax was linked. All excerpts and their
proofs were checked locally in this entry. No standalone suffix, full
typed semantics import or official tool run. No earlier standalone replay.

01 stopped at intake. The [comparison proof profile](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3570-L3577)
requires an explicit witness in a block. 02 passed with explicit witnesses.
Direct semantic row transfer remained unproved in 03–04 and was abandoned.
The independent graph criterion in 05 passed in 06 after keeping the key
guard with the pointwise implication. Extensions 07–12 passed.

Each control collected 168 and exited 1 at `kernel.theorem.unproved`.
13 compared only the first history with itself. 14 restricted the row
hypothesis to equal indices. 15 allowed a different function symbol.
A single term can have different reads in unrelated histories or appear
at different indices. Distinct functions can disagree even at arity zero.
The refusals identify no proof line and supply no countermodel.

The unsigned evidence includes 15 distinct packages, pretest sources,
constructor versions, span maps, argv, times, hashes, raw streams and
results. Independent root audit remains pending. Comparison only under
#188 HOLD/NO-RETEST. No rebuild, repin, upstream, Kernel, axiom or TCB
change, pilot execution, R generation or P ⇒ R validation.
