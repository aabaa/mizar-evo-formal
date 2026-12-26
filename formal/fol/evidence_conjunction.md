# Finite conjunction evidence

Formal [#39](https://github.com/aabaa/mizar-evo-formal/issues/39), order 221,
ASSURE-06/v1, FOL-04/v1 and FOL-03/v1. Unsigned local author comparison
on `94a252c69d40df8a67623819ed0169b890e5fdd4`.

**Three new local theorems checked in one comparison entry.** The
[proof fragment](evidence_conjunction.miz) constructs two independent
histories and a semantic prefix. Its only parameters are set codes.
No target graph, row, rule, truth value or open theorem is a premise.
The proofs cover the expanded local clauses. **Typed replay and all
nine original evidence targets remain OPEN.**

## The two histories

Each line below describes a complete pair of length-two sequences.
An entry of J is an [ev_sequent](evidence.miz#L104-L112) and an entry
of K is an `ev_step`. Write h = And(p,q).

| Proof | J[0] | K[0] | J[1] | K[1] |
| --- | --- | --- | --- | --- |
| [Introduction](evidence_conjunction.miz#L7-L80) | {p} ⊢ p | Hyp, 0 | {p} ⊢ And(p,p) | AndI, pair(0,0) |
| [Left projection](evidence_conjunction.miz#L84-L151) | {h} ⊢ h | Hyp, 0 | {h} ⊢ p | AndL, 0 |

In the assembled entry, `binding_two(D,a,b)` (638–644) requires
`fol_successor(u,n)`, `fol_sequence(D,n)`, `fol_value(D,0,a)` and
`fol_value(D,u,b)`, where u = {0} and n = u ∪ {u}. The original
[sequence and graph definitions](syntax.miz#L206-L244) require natural
length, exact domain, totality and functionality. For each D the proof
takes `pilot_push(binding_unary(a),u,b)`. The local proof of
`BindingTwoRows` at index 82 uses `PilotPush` to extend the singleton
graph at its length. `BindingListing` at 78 supplies an actual singleton
enumeration for each finite assumption set.

Both proofs take J, K and the two steps s,t together. They recover the
parent sequent from **the completed J**, prove 0 ∈ u and use
[EvAtDef](evidence.miz#L114-L119). The step terms in the arms are
the same s,t stored at indices 0,u of K. The following indices refer
to indexed output for case 07, separate from row positions.

* **93, EvidenceConjunctionIntroduction.** [Hyp and AndI](evidence.miz#L160-L165)
  specialize to [lines 12 and 16–19](evidence_conjunction.miz#L12-L19).
  At i = u the witnesses j,l,q,r of the original introduction arm are
  0,0,p,p. Both strict reads hold in {p}. The rule has no j ≠ l guard.
  This establishes the repeated-parent case only.
* **94, EvidenceConjunctionLeft.** The compound and context witnesses are
  h = `fol_and(p,q)` and A = {h}. [Lines 89 and 92–95](evidence_conjunction.miz#L89-L95)
  retain Hyp and the [entire elimination disjunction](evidence.miz#L166-L168).
  With operands renamed x,y, the witnesses are j = 0, x = p, y = q.
  The theorem also fixes t to AndL with payload 0. The operands vary
  independently, including equality. No right projection follows from
  this witness alone.

The tag chain and constructors are the originals in
[evidence.miz](evidence.miz#L8-L26) and [syntax.miz](syntax.miz#L131-L134).
These are new instances of the [earlier-row plan](../proof-plan-evidence.md#replay-and-ordered-rup).
There is no discharge as in #323's implication example and no validation
premise fold as in #292. Only the graph support from #323 is reused.
No previous success or stopped entry was rerun.

## Two semantic reads

**95, [EvidenceConjunctionTruth](evidence_conjunction.miz#L156-L259).**
For arbitrary p,q,g the proof constructs E = [judgement(1,0,p),
judgement(1,0,q)] and H = [V,V] with V = {pair(g,0)}. Both are actual
length-two graphs. For the prospective index n = 2 it proves 0 ∈ n
and u ∈ n. It takes j = 0 for p and j = u for q, using the corresponding
formula and table at each index. Even if p = q these proof witnesses
use different positions. [FolTableValueDef and FolSemanticPriorDef](semantics.miz#L96-L111)
give value 1 at formula sort 1, depth 0, assignment code g and empty
stack for each read. The [conjunction alternative](semantics.miz#L146-L152)
at [lines 165–168](evidence_conjunction.miz#L165-L168) has witnesses
p,q,1,1. It applies also to the diagonal formula of the first history.

This calculation uses a chosen singleton truth table. No interpretation
realizing it, well-formed environment, syntax derivation, table validity,
stored result at index 2 or [semantic trace](semantics.miz#L162-L183)
is asserted. The semantic prefix is separate from J and K.

## Comparison and reproduction

The Formal [specification and tool pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. See [Chapter 16 §§16.1–5](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md)
and the [pending predicate-parentheses convention](evidence.md#authority-and-limits).
The offline comparison executable supplied for
`8e2656332727cea9d1db689732bab06e8b6cd202` had SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`
before and after each invocation. No pin run, build or installation.

The retained author material is under `../evidence/science` relative
to the repository. Each `author/<case>` contains its candidate, complete
package, driver, inputs, spans, start and invocation records, stdout and
stderr. The comparison ran from each new package with offline Cargo,
one worker and the absolute path resolved from `../fixed/imported`.

```sh
taskset -c 7 prlimit --cpu=60:60 -- timeout --signal=KILL 60s /home/nakasho/dot-f39-p-conjunction-evidence.wwkuukG6/fixed/imported fol.evidence_conjunction indexed </dev/null
```

The proof file is a fragment. Case `07-truth` uses the 2026 package
manifest, lockfile, empty src/lib.rs and complete src/fol/syntax.miz
from `../prior/14-present/package`. Its new src/fol/evidence_conjunction.miz
imports only .syntax. Concatenate the following inclusive LF-terminated
ranges with one extra LF between ranges. B is the prior package's
src/fol/evidence_identity.miz, SHA-256
`276ae38bc8a06ef75720cc593b82ea135ce6d062fa6ded99e678c1de9c1cb105`.

| Source | Lines | Entry lines |
| --- | --- | --- |
| Fragment | 1–3 | 1–3 |
| B | 5–696 | 5–696 |
| evidence.miz | 8–26, 104–119 | 698–716, 718–733 |
| semantics.miz | 96–111 | 735–750 |
| Fragment | 5–259 | 752–1006 |

| Case 07 material | SHA-256 |
| --- | --- |
| Fragment | `750a7470569b5d707c7b7abf03b500e6ca80bf9b5c1f6d8e6046b70a2a8c4828` |
| Basis through byte 25918 inclusive, counting from 1 | `61914bd3b205e06d1c130e85559c9c6264a2fcc90f4b8ecaa0e2b9941e791f77` |
| Entry | `3151477cb035861949e938e52adce90d99727517ee32af7e9b9df236567efc0e` |
| syntax.miz | `1996bf06b367143de011eb81c755a9cf00e5f291ecf8d10bb52b6aeaf2884f2c` |
| Indexed stdout | `520f7f70f38c9a0c56aca37ce72506c5572c74ed123d56c1875a7dbd01292fba` |

Case 07 exited 0 with empty stderr, `collected 96`, `kernel 1 Hash(...)`,
`registration views 0` and steps for eight local dependency proofs
and all three new proofs. No displayed citation uses the imported theorem
rows 57–59. This checks a scratch entry with a public syntax dependency.
The complete original evidence and semantics modules remain unchecked here.

`python3 ../evidence/science/verify.py` checked 14 distinct retained inputs
and their records without invoking the comparator. See `attempts.tsv`,
`theorems.tsv`, the control diffs and `correspondence.json`. Five source
comparisons match the selected clauses by simultaneous whole-identifier
substitution, ignoring whitespace and outer disjunction punctuation.
The initial text comparison retained an opening parenthesis for the
unselected binary alternatives. Removing that delimiter fixed the text
comparison without changing any proof input. Source matching alone
establishes no mathematical result.

## Failures and stopping points

All unsuccessful comparisons exited 1. The diagnostics give no failing
proof step or precise source location.

| Cases | Result |
| --- | --- |
| 01–02 | Three-row graph extension via a named triple, then explicit pushes and separate retained reads. Collected 96 and 95, both `kernel.theorem.unproved`. Stopped the extension and dependent four-row construction. |
| 03–04 | Right projection with the full elimination disjunction, then its selected side. Both stopped at `subset.source.unsupported_or_inconsistent` before collection. |
| 05–07 | Introduction, then left projection, then truth, cumulatively. Exit 0 at 94, 95 and 96 items. |
| 08 | Use 0 as the current index while reading parent 0 in the introduction proof. |
| 09 | Store (0,1) for AndI while giving earlier witnesses (0,0). |
| 10 | Supply an empty context in the constructed final J row of left projection. |
| 11 | Select AndR while still concluding the arbitrary left operand. |
| 12 | Use row 0 for the second operand's semantic witness. |
| 13 | Give the second truth witness value 0. |
| 14 | Typed introduction with the original full EvRuleDef stopped at `checker.definition.operand_type` before a collection count or Kernel result. |

Controls 08–13 all collected 96 and ended `kernel.theorem.unproved`
on the case 07 basis. They test altered proof inputs. Their rejection
supplies neither a counterexample nor an evidence-checker verdict.

Case `14-typed` retains the stronger attempted proof with explicit
`ev_rule` goals at both indices. Its entry uses candidate lines 1–3,
evidence.miz 5, B 5–696, semantics.miz 214–220 (FolTheoryDef),
evidence.miz 8–221 and candidate 5–96, with the same LF convention.
The package also includes the original binding and foundation integers
modules. The diagnostic does not isolate a particular definition.
Entry SHA-256 is `c0d2d3d866664b77e59284ec2da0a58ad77a7cf51786fe2a883361a15c26b932`.

**STOP at expanded clauses.** No typed whole `ev_rule` or
`fol_truth_clause` proof, fixed signature and context, theory or formula
formation, [ev_trace or ev_derives](evidence.miz#L223-L241), general
soundness, qualification or independent audit follows. No original
definition, pin, axiom, Kernel or TCB changed. No RUP/SAT intake,
pilot or checker execution, R generation or P ⇒ R validation occurred.

All [nine original targets](evidence_lemmas.miz) remain **OPEN** —
`EvidenceReplaySound`, `EvidenceRefutationSound`,
`EvidenceSequentSubstitution`, `EvidenceUniversalEigenvariable`,
`EvidenceExistentialEigenvariable`, `EvidenceEqualityReplacement`,
`RupOrderedSound`, `RupTransitionPreservesModels` and `RupRefutationSound`.
No original #39 obligation closes.
