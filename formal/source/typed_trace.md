# A typed trace seed and three source resolution proofs

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-03/v1 · SRC-02/v2 · FOL-01/v1 · LIB-01/v1 · Draft for parent review

**The actual trace gives the zero read, database and seed state in the
linked comparison. The quantified projection stopped unproved.** No
strict chain, endpoint inclusion or growth bound follows from this check.
A separate linked entry proves three published SRC-02 expectations.
Keep #39 open. Independent [#63 audit](https://github.com/aabaa/mizar-evo-formal/issues/63)
and owner disposition are pending.

## Trace result and stopping point

[TypTraceSeed](typed_trace.miz#L7-L22) has exactly one logical premise,
[typ_trace](registrations.miz#L217-L227). S and V are the two original
constructors applied to nine arbitrary set fields. No reconstruction
principle for structure variables is assumed. Run 01 row 92 cites only
row 89, TypTraceDef. At the same S, V, G, R, W, F, D and k it yields
fol_value(D, fol_zero, F), typ_database(S,V,R) and typ_state(S,V,G,W,F).
This works even at k = 0 and supplies the seed guard needed by
[#261](https://github.com/aabaa/mizar-evo-formal/pull/261).

Run 02 appended just TypTraceLengthAndEdges. It kept the premise and
asked for both remaining clauses of TypTraceDef by the same citation.
The first gives a successor n of k with fol_sequence(D,n). The second
requires for every i ∈ k a common j,H,K with successor(i,j), D[i] = H,
D[j] = K, no conflict at H, H ≠ K and the original typed step H → K.
Here D[i] = H abbreviates fol_value(D,i,H). The attempted proof requires
no post-state conflict exclusion. The check stopped after collection.
It did not identify a failing clause or leaf. The complete failed entry
is in `02-length-edges/package/src/source/typed_trace.miz`, lines 1–39.

Static comparison gives a reason to stop at this boundary. The
[structure rule](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L5970-L6001)
adds a guarded equivalence. With constructor guards reduced, the trace
atom and its five conjuncts already use the
[six propositional atoms](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L4990-L5005).
[Boolean lowering](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L5458-L5497)
treats quantified formulas as opaque. A caller's fresh bound occurrences
can introduce distinct atoms there. The [separate matching rules](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L6882-L6928)
can use whole quantified assumptions. The clauses here occur inside an
equivalence. This is a static explanation consistent with the prior
guarded projection difficulty. No internal failure trace was emitted.
No further trace repair or historical input replay was attempted.

**Informal dependencies only.** Given the length clause, k belongs to n
and graph totality gives D[k]. For k = 0 functionality identifies this
read with F. Otherwise natural k has a predecessor i. Successor uniqueness
identifies the edge's j with k, functionality identifies K with the read,
and [TypStepDef](registrations.miz#L205-L215) supplies its state. This
would yield finiteness and set members, still leaving coverage by U.
Each strict edge also needs H ⊆ K for
[#238](https://github.com/aabaa/mizar-evo-formal/pull/238)'s strict chain.
The set-only step in [#250](https://github.com/aabaa/mizar-evo-formal/pull/250)
does not discharge typed inflation. [#258](https://github.com/aabaa/mizar-evo-formal/pull/258)'s
retention and stored-subject work and [#252](https://github.com/aabaa/mizar-evo-formal/pull/252)'s
combined step remain stopped. [PlanStateInUniverse, PlanStepExistsUnique
and PlanTraceUniverse](proof_plan_lemmas.miz#L18-L33) and
[TypStrictGrowthBound](type_registration_lemmas.miz#L68-L74) remain open.
No chain, endpoint inclusion or open theorem was used as a premise.

## Independent name-resolution results

The [#37 inventory](../proof-plan-inventory.md#L145-L155) includes the
50 SRC-02 examples. Run 05 checks the following exact statements in
[a separate caller](scope_identity.miz). Each header matches its original
after removing `open ` and replacing the terminating semicolon with a
proof. The original files remain unchanged. Row numbers are zero-based.

| Row | Published statement | Checked argument |
| --- | --- | --- |
| 227 | [EnvQuantifierBodyVisible](environment_examples.miz#L265-L268) | [Take q and body](scope_identity.miz#L7-L30) in the first alternative of [EnvVisibleDef](environments.miz#L110-L121), using the given slot one and descendant. No well-formed input or ordering by node number is added. |
| 232 | [EnvIdentityIgnoresSpelling](environment_examples.miz#L252-L255) | At one source, equality of identifiers would identify the two unequal occurrence ordinals. All original source and naturalness guards remain. |
| 233 | [EnvSourceIdentitySeparated](environment_examples.miz#L257-L259) | At a common occurrence, equality would identify the two different source sets. |

[Row 231](scope_identity.miz#L66-L108) proves both coordinates agree for
equal [local identifiers](environments.miz#L27-L31). It transports membership
in the singleton of the outer pair and applies PlanPairInjective first
to the tagged pair and then to its payload. Rows 228–230 copy
[collection_lemmas lines 115–146](../foundation/collection_lemmas.miz#L115-L146)
verbatim, including the two private functions. This existing proof earns
no new credit. No semantic definition changed. No external tag separation,
selection, resolution determinacy, parser fidelity or resolver execution
is established.

## Inputs and observations

Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [language pin](../../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See
[SRC-03](types-registration.md#authority-and-selected-fragment) §§17.7.1–3,
[SRC-02](environments.md#authority-and-supported-constructs) §§4.6, 12.1,
12.6.2, 14.4 and Chapter 16 for proof rules. Parenthesized predicate
notation retains the documented grammar caveat. The prebuilt
[comparison processor](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
uses a fixture snapshot. Historical build records list Rust and Cargo
1.99.1. No build here.

| Run on 2026-12-26 UTC | Start | Collected | Exit | Wall / CPU seconds |
| --- | --- | ---: | ---: | ---: |
| 01 Seed | 14:45:11 | 93 | 0 | 0.8184 / 0.8157 |
| 02 Added length and edges | 14:45:29 | 94 | 1 | 0.6596 / 0.6566 |
| 03 Quantifier body | 14:46:20 | 228 | 0 | 2.2326 / 2.2220 |
| 04 Added local identity proofs | 14:47:00 | — | 1 | 1.6191 / 1.6141 |
| 05 Explicit occurrence witnesses | 14:47:09 | 234 | 0 | 2.2821 / 2.2633 |
| 06 Negated zero read | 14:47:31 | 93 | 1 | 0.6487 / 0.6459 |
| 07 Changed variable role to proposition | 14:47:32 | 234 | 1 | 1.7327 / 1.7305 |
| 08 Compared the same local ID to itself | 14:47:33 | 234 | 1 | 1.7385 / 1.7356 |

All eight loaded. Exit 0 gave Kernel schema 1 on the comparison TG
basis, zero release registration views, every indexed row and empty
stderr. Counts overlap. Run 04 stopped at
`subset.source.unsupported_or_inconsistent`. Its last two proof blocks
lacked the [explicit witness required by this collector](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L4016-L4029).
Run 05 takes d itself. Other exit 1 runs gave `kernel.theorem.unproved`.
No failure gave a Kernel acceptance or release result.

Controls change only 01 line 13 or 05 lines 10 and 132 respectively.
The trace requires the zero read. A quantifier with a binder and body
but no proof or module declarations supplies variable visibility alone.
For distinct s and t, the same local ID at s still equals itself.
These are hand reasons for the controls. Rejection supplies no model or
counterexample.

## Reproduction and custody

Use the 2026 Cargo fixture (Cargo.toml, Cargo.lock, empty src/lib.rs) from
#261 run 10 at `b0fc9e1d6d2c04c9d719d25bfce01ea9da82d9bc`. No prior
proof entry is needed or included. Both new entries use full
`formal/fol/syntax.miz`. Under src/ preserve paths relative to formal/.

* For 01 use typed_trace.miz and retain types.miz lines 1–5 and 10–157,
  registrations.miz lines 1–4, 6–66, 154–176, 189–227 and 249–269,
  all under source/. Replace omitted bytes except LF with spaces through
  the last retained line and drop any suffix. Relative to #261 the only
  restored regions are 171–176 and 216–227. TypTraceDef lines 217–227
  occupy bytes [9135,9643) in both base and excerpt.
* For 05 use scope_identity.miz and complete source/syntax.miz,
  source/environments.miz and foundation/{integers,collections,data}.miz.
  No examples module or open declarations are imported.

From each package root the command was equivalent to the following with
MODULE set to `source.typed_trace` or `source.scope_identity` and IMPORTED
set to the supplied executable. Exact per-input commands and both streams
are under `trace-research/runs/` in the author handoff.

```sh
env -i HOME="$HOME" PATH="$HOME/.cargo/bin:/usr/bin:/bin" LC_ALL=C TZ=UTC \
  CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RUSTUP_AUTO_INSTALL=0 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" "$MODULE" indexed </dev/null
```

| Asset | SHA-256 |
| --- | --- |
| imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| TypTraceDef block | `7ca69654523df61de846b09b011b446f77327edc730256711c2b5784de42925f` |
| 01 entry | `c1a6a751d65a703ec85f6954901a67e4434a5ff021f6e98aa7cfd8ec59b47544` |
| 01 stdout | `99aa5ae0ae70921eab7ec62c2724c4f426f27ef2782978b6a2a29f5ce2cf0f8d` |
| 02 entry | `0743bae2ea7a560c1b432a2aad918ae8ff3dfa708af0a49abd16ff7afbf08ff9` |
| 05 entry | `315e47fc2027967b08d58d19397b9f539f392f6c0f8d65ce27588c0a170d6d43` |
| 05 stdout | `65fc20ce76fc5a970fef78c23ed9627dbcce9ff0dc5fc1f92c385947ab8a7cff` |
| TRACE_RESEARCH_RAW.sha256, 173 files | `dc1b8d545d5f2d6da3f94a8cec64ae0efb2072319e99a84c7551f764747c727e` |

The handoff retains complete packages, original inputs, spans, pre/post
hashes, argv, timings, streams, historical probe sources and locks.
Shared processor, fixture and capture errors remain audit risks.
These linked comparisons give no standalone local check, full-project
or pin acceptance, reusable receipt, pilot execution, R generation or
P ⇒ R validation. Kernel, TCB, axioms, signatures, binder rules, pin,
HOLD and release qualification remain unchanged.
