# Least and unique fixed endpoints of registration runs

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-03/v1 · FOL-01/v1 · unsigned author comparison

**Run 14 checked ten proofs and seven private predicates** in the
[set fragment](registration_closure.miz), rows 186–202 of a 203-item
linked entry. The step is inflationary and monotone. Every stored state
of a supplied run lies between its seed and any fixed point above that
seed. Two runs from the same seed with fixed endpoints have equal
endpoints, even with different histories and lengths.

These proofs use the comparison Kernel and its TG basis. The original
[TypStepInflationaryMonotone](type_registration_lemmas.miz#L63-L66),
[TypClosureLeast and TypClosureUnique](type_registration_lemmas.miz#L81-L88)
remain open. The typed application still needs a common instance
relation and a proof connecting the two presentations.

## Step and typed correspondence

Write ⊆ for [fol_subset](../fol/syntax.miz#L172-L184), quantified over
objects. Fix W, symbols p and q, and a relation J for the entire
comparison. Write f(t,u) for typ_fact(t, typ_positive(u)), using the
original [positive sign and fact codes](types.miz#L16-L35) in #242.
[RegStepDef](registration_closure.miz#L5-L24) requires fol_set_members
of F and H. For every set b, membership in H is equivalent to at least
one of the following conditions.

1. b ∈ F.
2. Some t ∈ W has b = f(t,q) and f(t,p) ∈ F.
3. Some set A has fol_pair(A,b) ∈ J and A ⊆ F.

The source combines 2 and 3 in reg_rule and requires its **same** A
to be a subset of F in reg_infer. In case 2 the rule sets A to
lib_row_singleton(f(t,p)). [RegWidenRequirement](registration_closure.miz#L26-L68)
proves the singleton subset test equivalent to the displayed membership.
Thus a widening witness supplies that singleton, and a widening rule
with its subset test supplies the positive set fact. This expansion is
an informal reading of the predicates using the checked singleton law.
There is no conclusion from absence of a fact.

For the [original step](registrations.miz#L205-L215), fix S,V,G,R,W,
take p = V.set_symbol and q = V.object_symbol and require, for every
set A and b,

    fol_pair(A,b) ∈ J  iff  ∃ r,t. r ∈ R and typ_instance(S,V,G,W,r,t,A,b).

This J records requirement and conclusion pairs. It is separate from
the evidence set in TypActivationDef. The [two instance clauses](registrations.miz#L189-L201)
use a conditional registration with its full antecedent or a ground
functorial registration at its own term. Both use [the full type
requirements](types.miz#L150-L157) and one consequent literal. An
existential registration supplies no propagation instance. No clause
of this characterization depends on F. A typed witness r,t,A gives
the pair for clause 3. The reverse implication recovers r,t for that
same A,b. The proof neither constructs J nor checks this characterization
or its lifting to typed inputs.

[TypStateDef](registrations.miz#L162-L170) gives fol_finite for each
state, hence fol_set_members by [FolFiniteDef](../fol/syntax.miz#L237-L245).
This applies to both sides of each step and to the seed even at zero
transitions. The guards allow passage from set facts to arbitrary member
objects. No finiteness of a model is assumed. Database validity, vocabulary,
well-formed terms, literal shape and finiteness are additional typed
obligations. The set predicates alone do not establish them.

## Trace argument

Write D[i] = B for fol_value(D,i,B). The [run](registration_closure.miz#L227-L247)
exposes s with fol_successor(k,s), a sequence D of length s and D[0] = F.
For each i ∈ k it requires a successor j and actual reads D[i] = B,
D[j] = C together with the exact step B → C. A [closure](registration_closure.miz#L575-L581)
adds D[k] = H and H → H. No inclusion, monotonicity or leastness
assumption occurs in either predicate.

| Rows | Checked argument |
| --- | --- |
| [189–192](registration_closure.miz#L26-L225) | RegInferTransfer reuses the same rule and A by transitivity of A ⊆ F ⊆ K. RegStepInflation uses retention. RegStepInflationaryMonotone takes F → H, K → L and F ⊆ K and derives F ⊆ H and H ⊆ L. The member guards on F and H lift the two conclusions to object-level subsets. |
| [196](registration_closure.miz#L249-L307) | RegRunChain derives #238's reg_chain using the actual successor and reads, with inflation from row 191. |
| [197](registration_closure.miz#L309-L410) | RegFixedPreserves uses RegInsideAt (175) at both reads. If B ⊆ K and K → K, row 192 gives C ⊆ K. PlanSuccessorUnique (92) identifies the stored successor with the requested one. |
| [198](registration_closure.miz#L412-L489) | RegRunLeast applies RegBoundExit (176) to a hypothetical endpoint outside K. Row 197 contradicts the resulting adjacent exit. H need not be fixed here. |
| [199](registration_closure.miz#L491-L573) | RegRunRows obtains D[k] = H from k ∈ s and graph totality. For **any** read D[r] = B, RegBetween (153) yields F ⊆ B ⊆ H. Apply row 198 and transitivity to get F ⊆ B ⊆ K. |
| [201–202](registration_closure.miz#L583-L703) | RegClosureLeast derives F ⊆ H from RegBetween at k, independently of K. It also gives H ⊆ K whenever F ⊆ K and K → K. RegClosureUnique cites 201 twice with the endpoints exchanged, derives both inclusions and applies extensionality over objects. |

The induction is in [#238's bounded exit proof](registration_growth.miz#L1481-L1620).
For T = reg_inside(D,s,K), zero belongs to T by the seed bound.
A failing endpoint would give a nonempty subset of s consisting of
missing keys after zero. [RegMissingEdge](registration_growth.miz#L211-L291)
takes its minimum using PlanUnionFirst. The minimum has a predecessor
in k, which must still be in T. This uses minimality directly, without
a new prefix lemma or a separate use of PlanUnionNoDescent.

[TypTraceDef](registrations.miz#L217-L227) supplies the same witnesses
after the step correspondence, and additionally requires nonconflict
before each step and strict change. Neither restriction is needed for
the order argument. [TypClosureDef](registrations.miz#L229-L247) adds
endpoint nonconflict and the fixed step. TypFatalDef supplies a conflicting
endpoint without requiring a fixed step. The run bound can cover such a
prefix under its hypotheses. Uniqueness here concerns fixed endpoints
only. No trace existence, termination, conflict exclusion, success/fatal
disjointness or semantic soundness follows.

## Reproduction

Formal parent `7e173afb68164611cd3fe872ddbe03560d09d87b`, tree
`490733e1cfce20d01d31ae71ffec9d3240665af3`. The [specification pin](../../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See the
[SRC-03 authorities](types-registration.md#authority-and-selected-fragment),
especially §§3.4 and 17.7, and the [notation boundary](../foundation/README.md#authority-and-reuse).

Use a fresh copy P of the [#242 run 05 package](registration_bound.md#reproducing-the-successful-entry).
Keep the manifest, lock, empty src/lib.rs and complete fol/syntax,
foundation/integers and foundation/collections sources unchanged. From
the Formal root, concatenate with no inserted bytes. Line numbers are
inclusive and byte offsets are zero-based with exclusive ends.

| Source | Entry lines | Entry bytes |
| --- | --- | --- |
| #242 registration_bound.miz, 1–2898 | 1–2898 | [0,87011) |
| registration_closure.miz, 1–703 | 2899–3601 | [87011,108807) |

The fixed prebuilt [imported probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
used [comparison revision 6a41df21](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
per the supplied provenance. Only HOME and PATH were inherited. The
following reproduces the assembly and invocation with empty stdin and
separate raw streams in an external evidence directory E.

```sh
entry="$P/src/foundation/registration_closure.miz"
mv "$P/src/foundation/registration_bound.miz" "$entry"
cat formal/source/registration_closure.miz >> "$entry"
cd "$P"
: > "$E/stdin.txt"
env -i HOME="$HOME" PATH="$PATH" CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= \
  ROCR_VISIBLE_DEVICES= GPU_DEVICE_ORDINAL= NVIDIA_VISIBLE_DEVICES=none \
  taskset -c 4 prlimit --cpu=60:60 -- timeout --signal=KILL 60s \
  "$imported" foundation.registration_closure indexed \
  < "$E/stdin.txt" > "$E/stdout.txt" 2> "$E/stderr.txt"
```

| Identity | SHA-256 |
| --- | --- |
| Prebuilt probe | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |
| #242 prefix | `c416a6fa4949ffd0c94c2979d295b63a5d7c073e9d6aa898d9c7317a9b22d060` |
| Delivered fragment | `a80b3bd9ec3fa13f158a27c37b53947dc6dd87d75f60f3e7288c48688d3aa496` |
| Run 14 entry | `2f2bc417b165391a2579c766cbdda58405fdaccd0c4a8644986ae7b5d6083314` |
| Ten headers through LF before proof | `a63517b14e0d2abdfad258ca11a6d326809c48eb00f82e699f583607a9ea1127` |
| Run 14 before and after manifests | `b6dccf72cf452f5ef52340cad66e76fe77607910204af5baced6cc8871ca10f6` |
| Run 14 stdout | `723a0bbfb2e43bd53b8da58a38538a1dfa3c875b49177e3ee9fafe819439c35d` |
| Run 15 negative entry | `0dbe92d69d6be37c400a7a5c23371178464ddeaddd45246226456c61e4352b2a` |
| Raw evidence manifest | `1b9811ca709e0f7bf4da494a5555827d1ca5f05c17f7301258c735eb23531852` |

## Author observations

UTC on 2026-12-26. All distinct entries loaded and collected. Counts
overlap. Each exit 0 returned Kernel schema 1, all indexed rows, zero
release registration views and empty stderr. Each exit 1 reported
`kernel.theorem.unproved` without a failing leaf, indexed rows or a
release verdict.

| Input | Start | Wall s | Collected | Indexed | Exit |
| --- | --- | ---: | ---: | ---: | ---: |
| 01-widen | 07:40:30.287 | 1.534 | 190 | 0 | 1 |
| 02-cast | 07:40:51.149 | 1.543 | 191 | 0 | 1 |
| 03-singleton | 07:41:20.305 | 1.747 | 190 | 190 | 0 |
| 04-infer | 07:41:34.176 | 1.776 | 191 | 191 | 0 |
| 05-inflation | 07:41:45.911 | 1.803 | 192 | 192 | 0 |
| 06-step | 07:42:04.878 | 1.842 | 193 | 193 | 0 |
| 07-chain | 07:42:38.853 | 1.894 | 197 | 197 | 0 |
| 08-preserve | 07:43:03.638 | 1.723 | 198 | 0 | 1 |
| 09-read | 07:43:19.904 | 1.953 | 198 | 198 | 0 |
| 10-least | 07:43:47.278 | 2.004 | 199 | 199 | 0 |
| 11-rows | 07:44:16.206 | 2.062 | 200 | 200 | 0 |
| 12-closure | 07:44:45.491 | 1.860 | 203 | 0 | 1 |
| 13-supplied | 07:45:00.238 | 2.082 | 202 | 202 | 0 |
| 14-unique | 07:45:20.266 | 2.134 | 203 | 203 | 0 |
| 15-unfixed | 07:45:40.510 | 1.891 | 203 | 0 | 1 |

* 01–02 stopped the direct widening transfer branch after naming the
  two facts in a separate predicate failed to settle it. 03 introduced
  a single relation for both rule forms and checked the singleton law.
* 08–09 separated the bound on C, the current read with its sequence
  and the requested successor in the preservation proof.
* 12 packaged D,k,s existentially. 13 keeps them explicit throughout.
  The diagnostics do not identify which earlier proof step failed.
* 15 deletes only ` & reg_step(W, p, q, J, H, H)` at fragment line
  580 of 14. By hand, take distinct p,q, W = {t}, empty J and
  F = {f(t,p)}. The runs [F] and [F, F ∪ {f(t,q)}] then both qualify
  and have different endpoints. The first endpoint fails the original
  fixed-point guard. This counterexample follows from the definitions
  independently of the refusal.

For another boundary check by hand, put a single pair ({a},b) in J
with a ≠ b and W empty. From {a}, the first round adds b and further
rounds leave {a,b} fixed. From ∅, the zero-round run already ends at
a fixed point. Using ∅ as a bound for the first run would violate the
seed premise. This is an abstract rule example with no typed database
claim.

The private handoff retains all packages, suffixes, source maps, argv,
environment, UTC intervals, resource use, exits and raw streams.
`python3 -B verify.py` checked the saved inputs, rows and citations.
`sha256sum -c RAW_SHA256SUMS` checked 240 files. The fixture identity
is unauthenticated. Shared inputs, capture tools and processor could
mask common errors. Independent root audit and owner disposition remain
pending. No old entry ran alone, no build or typed retry ran, and there
was no local-only or official-pin check, reusable proof receipt, pilot
execution, R generation or P ⇒ R validation. No change to original
definitions, imports, Kernel, TCB, axioms, formal pin or either HOLD.
Issue #39 remains open.
