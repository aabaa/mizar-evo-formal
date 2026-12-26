# Truth of a supplied registration conjunction

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-03/v1 · FOL-01/v1 · LIB-01/v1 · unsigned author comparison

**Run 12 checked the endpoint equivalence and agreement of two traces.**
The [fragment](registration_truth.miz) adds 12 proofs and six private
definitions in a 201-item linked comparison. The result is conditional
on two local truth rules for a supplied set T. The original typed
[TypConjunctionCorrespondence and TypObligation targets](type_registration_lemmas.miz#L13-L39)
remain open.

## Statement

Take any [reg_trace(F,c,E,H,n,m)](registration_conjunction.miz#L5-L26)
from #228. Write E[i] = a for fol_value(E,i,a), and likewise for H.
The history starts with H[0] = fol_not(fol_false) and ends with H[n] = c.
For each i in n a transition supplies j, a, p and q together. Here j is
the successor of i, E[i] = a, [typ_fact_formula(a,p)](types.miz#L125-L131),
H[i] = q and H[j] = fol_and(q,p).

[reg_local(E,H,n,T)](registration_truth.miz#L200-L214) requires the seed
to belong to T and, on every such link at i in n, requires

    fol_and(q,p) ∈ T  ⇔  q ∈ T and p ∈ T.

There is no rule about unrelated formulas. With that same T,
[RegConjunctionTruth](registration_truth.miz#L733-L807) gives

    c ∈ T  ⇔  for every set a ∈ F there exists p ∈ T with typ_fact_formula(a,p).

This expands [reg_every and reg_true](registration_truth.miz#L4-L54).
For a given fact there is at most one such formula even without the
membership test, by #223 TypFactFormulaUnique. Each listed fact has
a formula witness in its transition. Truth of the endpoint is therefore
equivalent to truth of those very formulas.

[RegConjunctionTruthAgreement](registration_truth.miz#L809-L848)
applies this result twice. For two supplied traces with exact image F
and both local laws for one T, their endpoints agree in T even with
different orders, repetitions, histories and lengths. This compares
truth only. Both traces are inputs. Their endpoint codes may differ.

## How the induction is discharged

Let U(k) be union_prefix(fol_zero,F,E,k), the facts of F listed before
k. The invariant [reg_agrees](registration_truth.miz#L114-L120) gives
a read H[k] = q such that q belongs to T iff every fact of U(k) has
a true formula. All row numbers are zero-based in run 12.

| Rows | Checked argument |
| --- | --- |
| [184, 186](registration_truth.miz#L11-L112) | RegFactTruth uses row 182 to identify any true image with the formula supplied by the link. RegTruthAdjoin proves that every fact of A ∪ {a} is true iff every fact of A is true and a is true, even if a already belongs to A. |
| [188, 189](registration_truth.miz#L122-L198) | RegTruthRead uses graph functionality at k in m to recover the equivalence for a specified read. RegTruthSeed uses the actual initial read and U(0) = ∅. |
| [192–194](registration_truth.miz#L218-L475) | RegTruthLink specializes the local law. RegTruthAdvance applies PlanUnionPrefixAdjoin (139) to the same E row to obtain U(j) = U(i) adjoining a. The old read is q and the new witness is fol_and(q,p). RegTruthStep opens reg_transition using four distinct reflexive membership guards as in RegKeepTransition. PlanSuccessorUnique (97) aligns j with the requested successor. |
| [195–197](registration_truth.miz#L477-L652) | Separate the failures of reg_agrees **inside m**, including the last possible length n. RegErrorPredecessor excludes zero and uses PlanNaturalMember and PlanNaturalPredecessor (129, 133). For a failing k and predecessor j in k, transitivity gives j in m. Either k in n or k = n, so j in n. Success at j would give success at k by row 194. RegErrorDescent thus gives a strictly smaller failure. |
| [198](registration_truth.miz#L654-L731) | PlanUnionNoDescent (147) uses natural extrema to force the separated subset empty. RegTruthPrefix recovers the equivalence at **any supplied H[k]** for k in m. No induction hypothesis is an input to the theorem. |
| [199–200](registration_truth.miz#L733-L848) | Use n in m and H[n] = c. Finiteness supplies set members, and exact coverage with the sequence gives inc_source. PlanUnionPrefixEnd (136) and object extensionality give U(n) = F. Apply the endpoint law independently to both traces. |

## Typed obligations still open

For a semantic application, fix **one** S, M, G, d, g, b. Membership
of every relevant code r in T must agree with
[fol_satisfies(S,M,G,d,g,b,r)](../fol/semantics.miz#L188-L212).
This includes the seed, both operands and result of each actual link
and the endpoint. For two traces use the same correspondence across
both. The [truth clauses](../fol/semantics.miz#L133-L161) omit a true
case for falsum, require a false inner value for negation and require
two true prior values at the same d, g, b for conjunction. Deriving the
seed and local equivalence from typed satisfaction remains separate.
The proof constructs no model, table or global truth set and imposes
no finiteness condition on T or the model.

[TypConjunctionDef](types.miz#L135-L148) also requires well-formedness
of c and each p. Its typed witnesses must supply the structural trace
and justify all required semantic reads. At d = b = fol_zero,
[TypFactsHoldDef](types.miz#L233-L242) further requires interpretation
and assignment. For every fact a it requires a decomposition
a = typ_fact(t,l), an evaluation of t to v and [typ_literal_holds(M,l,v)](types.miz#L215-L222).
The per-fact equivalence of that condition with reg_true(a,T) remains
open, including negative literals. No state or guard proof follows.
The #228 finite wrapper remains stopped. No typed originals or wrapper
were retried.

## Exact comparison input

Formal parent `ceb91ea04f7eea7857e820defd8742b2d4fe1086`, tree
`d7a4f5f33b6b373b41f3842949c585551bb51ef5`. The
[specification pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. See the [SRC-03 authority
table](types-registration.md#authority-and-selected-fragment) and
[L2 notation caveat](../foundation/README.md#authority-and-reuse).

Use a fresh copy of the [#228 run 08 package](registration_conjunction.md#reproduction).
Keep Cargo.toml, Cargo.lock, empty src/lib.rs and the three complete
dependencies fol/syntax.miz and foundation/{integers,collections}.miz
under src unchanged. Assemble src/foundation/registration_conjunction.miz
by concatenating these complete lines with LF and no inserted bytes.
Lines are inclusive and byte offsets are zero-based, end exclusive.

| Run 12 source | Source bytes | Entry lines | Entry bytes |
| --- | --- | --- | --- |
| #228 08-descent entry, 1–2857 | [0,93587) | 1–2857 | [0,93587) |
| [#223 registration_literals.miz](https://github.com/aabaa/mizar-evo-formal/blob/8c8b890c51c34b94b6bdd42c958534eca1d0c81d/formal/source/registration_literals.miz#L35-L462), 35–462 | [903,16147) | 2858–3285 | [93587,108831) |
| [registration_truth.miz](registration_truth.miz), 1–848 | [0,27088) | 3286–4133 | [108831,135919) |

Rows 0–172 retain #228 exactly. Its five types.miz definitions match
#223 lines 6–20, 22–25 and 27–33. Rows 173–182 add #223's pair helpers,
PlanPairInjective and seven signed fact proofs through TypFactFormulaUnique
once. No #225, #235, #238 or #242 source is appended. The fixed
[comparison processor](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
ran from each package root with only HOME and PATH inherited and
separate raw streams. The command used the supplied prebuilt [imported probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82).

```sh
export CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1
export CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= GPU_DEVICE_ORDINAL=
export NVIDIA_VISIBLE_DEVICES=none
/usr/bin/taskset -c 4 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$imported" foundation.registration_conjunction indexed </dev/null
```

## Author observations

UTC on 2026-12-26. All distinct inputs loaded. Every exit 0 printed
Kernel schema 1, all indexed rows and zero release registration views
with empty stderr. Every exit 1 reported `kernel.theorem.unproved`
without a failing leaf, indexed rows or release verdict. Counts overlap.

| Input | Start | Wall s | Collected | Indexed | Exit |
| --- | --- | ---: | ---: | ---: | ---: |
| 01-listed | 07:29:55.588 | 1.790 | 187 | 0 | 1 |
| 02-adjoin | 07:30:26.605 | 1.997 | 187 | 187 | 0 |
| 03-history | 07:30:51.817 | 2.035 | 190 | 190 | 0 |
| 04-link | 07:31:11.315 | 1.842 | 192 | 0 | 1 |
| 05-law | 07:31:28.067 | 2.112 | 193 | 193 | 0 |
| 06-advance | 07:32:05.881 | 2.194 | 194 | 194 | 0 |
| 07-step | 07:32:31.529 | 2.235 | 195 | 195 | 0 |
| 08-errors | 07:33:13.921 | 2.352 | 198 | 198 | 0 |
| 09-prefix | 07:33:38.848 | 2.395 | 199 | 199 | 0 |
| 10-endpoint | 07:34:00.082 | 2.447 | 200 | 200 | 0 |
| 11-agreement | 07:34:16.234 | 2.189 | 201 | 0 | 1 |
| 12-common | 07:34:25.788 | 2.461 | 201 | 201 | 0 |
| 13-empty-scope | 07:34:50.822 | 2.172 | 200 | 0 | 1 |

* 01 used a quantified split over listed positions. 02 switched to the
  truth law for adjoining one fact to a set. Row 193 later connects
  this to the actual prefix image.
* 04 expanded the conjunction clause in the local rule. 05 named it
  reg_and_law and specialized the guard together with the seed.
* 11 combined both applications in one witness. 12 separated the two
  pairs of premises before applying the unchanged endpoint theorem.
  These changes describe the successful proofs. The diagnostics do
  not locate the earlier failures.
* 13 is a negative control against 10. At fragment lines 737 and 740
  replace n by fol_zero in reg_local only. This retains the seed and
  makes the link law vacuous. For example, take one positive fact and
  put just the seed and its atomic formula in T. The conjunction code
  is absent despite truth of every listed fact. This counterexample is
  informal. The refusal alone establishes no counterexample.

| Record | SHA-256 |
| --- | --- |
| Prebuilt imported | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |
| #228 complete entry | `1749252e7fed223609dcb9b74d62b70e68752cf054782e6b38ad61d768dfcb1d` |
| #223 complete file | `ef18d75b3c06dbae99ff5271a1cbd179ae039fa176b6e72f5344efc8e0550cc4` |
| #223 slice | `a11d9f353448043307c4221e1bab41a5a2eef847b78aa6da577dc1c58842d54b` |
| Delivered fragment | `ce7a4065df81a48d02f482825b8ed688dbe2c9f70805a3e6e783ac3a4db021c1` |
| Run 12 entry | `881d45af3e5acaa484007a66e93599d100349102e2194187d3a7bd8a6633729e` |
| Run 12 before and after manifests | `3c8b1316b0209537da1ad8cb3c5bbd268f659dddaa1aa2bd25fe5e395733a3c1` |
| Run 12 stdout | `54affc81684b4621fe5e0b56e7f0d4e803851a979e775a66879341e1a1283b51` |
| Twelve headers through LF before proof | `d13706a544e60c0e75cdef37df0b658c8bcc25a0ddf0aac252a5ae36e466c924` |
| Raw manifest | `f20e7d9c1176bdc5a2ae3965460c4b98b5e1e7d59799c196d4887f88dc1e643b` |

The private handoff preserves all packages, suffixes, assembly maps,
hashes, argv, environment, UTC intervals, resource records, exits and
raw streams. In the evidence directory `python3 -B verify.py` checked
the saved assemblies, indexed rows and citations without replay and
`sha256sum -c RAW_SHA256SUMS` checked 200 files.

This is linked source checking in a scratch namespace under the
comparison Kernel and its TG basis. The fixture identity is unauthenticated.
Shared inputs and tooling can mask common errors. Independent root audit
is pending. No standalone prior run, build, local-only or official-pin
check, reusable receipt, typed admission, pilot execution, R generation
or P ⇒ R validation. No original definition, import, pin, axiom, Kernel,
TCB, signature or HOLD changed. Issue #39 stays open.
