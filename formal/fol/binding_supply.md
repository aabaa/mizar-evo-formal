# Fresh IDs and occurrence paths for Formal #39 E

**The linked comparison proved 19 auxiliary theorems.** Two results
advance [BindingFreshExists and BindingFvExistsUnique](binding_lemmas.miz#L16-L26).
Both typed statements remain open. This is an unsigned FOL-02/v1 proof
slice of ASSURE-06/v1 for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39).

* [BindingSupplyExists](binding_supply.miz#L692) takes only
  `fol_finite(A)` and `fol_finite(G)`. It constructs one natural b outside
  both sets. For **every** t whose occurrences lie in G, b does not occur
  in t. The quantifier over t is inside the conclusion. No node, support,
  enumeration without repetitions or initial bound is required.
* [BindingOccurrenceClosed](binding_supply.miz#L1054) takes any set X
  containing t and closed under [fol_child](binding.miz#L24-L35).
  If [fol_occurs(t,a)](binding.miz#L37-L47), then `fol_free(a) in X`.
  Neither X nor the collection of paths needs to be finite.

## Proofs in the accepted entry

The new fragment adds eight private predicates and two private separation
functors. Rows 0–164 are dependencies. The indices below refer to trial
11-path only.

| Proof rows | Argument |
| --- | --- |
| [166–169](binding_supply.miz#L16) | A ceiling a satisfies a ∉ x for every natural x in the set. When adjoining x, keep a unless x is natural and a ∈ x. In that case choose x. Transitivity preserves both old ceilings, and x ∉ x handles the new value. |
| [171–173](binding_supply.miz#L218) | At j use the exact image B of the first j positions of R. ModelListingStep (158) adjoins the next value to B. The invariant is existence of a common natural ceiling of A and B. Repeated entries are allowed. |
| [175–178](binding_supply.miz#L353) | Separate failed stages in the successor of the length. Zero succeeds and failure descends, so BridgeInduction (154) makes this set empty. ModelListingEquality (161) identifies the final image. Start with zero for two empty sets, extend by A, swap sides with the same witness, then extend by G. |
| [179, 182–183](binding_supply.miz#L601) | Choose b equal to the successor of the common ceiling a. By BridgeSuccessor (151), b is natural and contains a. Membership of b in either set contradicts its ceiling. The unchanged #231 predicate binding_inside(t,G) says every occurring ID belongs to G. |
| [186, 189–190](binding_supply.miz#L751) | Mark position i if its path has a read there in X. Functionality identifies the parent read. Child closure supplies the child in X and PlanSuccessorUnique (118) aligns its index with the induction step. |
| [192–193](binding_supply.miz#L938) | Mark zero with t. Apply 154 to unmarked positions in the actual path domain. The last read is therefore in X, including when it is also the first read. Instantiate the endpoint with the free code from the original occurrence witness. |

## Boundary and stopped extension

[Formation](syntax.miz#L284-L351) still has to supply a child-closed
carrier containing the root whose natural free codes all have IDs in G.
Informally, one could take the nodes stored in formation judgements.
One must decode each stored judgement, recover the prior row for every
child including every argument slot, and exclude other constructor tags
at a free code. Then 193 would put each occurring free code in that
carrier. The resulting containment would let 183 supply the name for
[FolFreshDef](binding.miz#L57-L62), since both original contexts are
finite. For [FolFvDef](binding.miz#L49-L55), #231 gives bounded separation
and support uniqueness once containment is available. These connections
to arbitrary well-formed nodes are **informal**.

Trials 12-support and 13-subset added a carrier predicate, BindingCarrierInside,
BindingCarrierFvExistsUnique and the #231 support dependencies to 11.
They assumed the immediate child and free-code conditions on X in those
separate comparison lemmas. Trial 13 retained the subset conjunct in the
existential instead of projecting it away. Both collected 214 and exited
1 with `kernel.theorem.unproved`. The probe printed no failing row or
proof step. Neither added theorem receives credit. The branch stopped
there. Both inputs are archived separately from the accepted fragment.

There was no retry of a typed guard failure. The comparison
[block collector](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L3582-L3602)
requires a trivial guard for a proof let. The original S has a structure
guard. The [structure law](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L5970-L6001)
does not specialize below binders. These are static limitations of those
routes. All 19 original statements and all definitions remain unchanged.

## Reproduction and custody

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`.
[Language authority and predicate-parentheses exception](binding.md#authority-and-scope)
at `22d63fd0673b9b00e589ef4c363f67ca350277ec`, A.9–A.14 and Chapters
9, 10, 12–14 and 16. The comparison used the existing imported probe for
[processor #254](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202).
Its fixture snapshot and built-in basis are shared trust dependencies.

The fetched Formal heads were [#249](https://github.com/aabaa/mizar-evo-formal/commit/7e261c868c8d7501f79feb2836524b6be96f53e4)
and [#251](https://github.com/aabaa/mizar-evo-formal/commit/e0d79ec0cac07dd120246ceb3e25a05763df9085).
Both fragments and reports matched the saved sources. Only #249 supplies
listing proofs here. No historical entry was run.

| SHA-256 input or output | Digest |
| --- | --- |
| Prebuilt imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| U, #249 trial 09-domain, binding_finite_leaves.miz | `56caff6ac0fe72d6a367b4289d8e008de2da52a164b8caa771d7f6e326cb99b7` |
| V, #231 trial 57-fresh-image, binding_results.miz | `a119810e5501a5ad51f6a68ba0fefb55414a3e76a0138101b820d94c8a2e78f7` |
| I, #239 trial 19-path, binding_results.miz | `47f0b728092574cff85e42e96bf2d50f86ba3ee000429a09a16cf1fa86d7380f` |
| F, [new fragment](binding_supply.miz) | `57a4c24b57ef6b22566868e146518ea1a866928ca6c66830876f369f791e9400` |
| Entry 11 | `a55b26fc11e2fcd1d17151571f3050486027150782a35ca6bd16eab3215a071a` |
| Stdout 11 | `60b2402afe5cac0490142f9f23b80cf83203dbbb8f221669870739de106dabc3` |

Use U's Cargo.toml, Cargo.lock and empty src/lib.rs. Copy the complete
Formal fol/{syntax,binding} and foundation/{integers,collections} modules
from formal/ to src/ preserving paths and extensions. Assemble
src/fol/binding_supply.miz from these inclusive one-based ranges, keeping
line endings and adding one LF between ranges.

```text
F 1–6
U 11–15, 93–97, 237–263, 269–492, 709–1245, 1263–1302, 1607–1726,
  3123–3134, 3445–3449, 4146–4359
V 7931–7935, 8328–8334
I 13936–13945
F 8–1098
```

The author ran `python3 ../evidence/science/run.py 11-path` from the
checkout. The equivalent command in the saved package, with IMPORTED
set to argv[9] of its invocation.json, was

```sh
env -i HOME=/home/nakasho PATH=/home/nakasho/.local/bin:/usr/bin:/bin \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" fol.binding_supply indexed </dev/null
```

Trial 11 ran 2026-12-26 15:58:00.189628–15:58:02.631384 UTC, 2.442 s
wall and 2.429 s CPU. Loaded, collected 194, Kernel schema 1, zero
registration views, exit 0 and empty stderr. The science archive contains
the exact packages, per-trial drivers, source spans, hashes, argv, environment,
times, exits and streams under author/. See attempts.tsv and theorems.tsv.

## Outcome groups

Seven overlapping passes (01, 04, 06, 08–11), six development failures
(02, 03, 05, 07, 12, 13) and three rejected controls. Only 11 counts.

* 02 and 03 stopped after load at `subset.source.unsupported_or_inconsistent`.
  02 had a surplus proof variable v in BindingSupplyStageAtValue.
  After removing it, 03 still lacked a [required take](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L4021-L4026)
  in BindingSupplyAdvance. 04 supplied k explicitly. Neither failure
  reported a source span.
* 05 collected 175 but failed in the Kernel. 06 unpacked and reused the
  same ceiling when swapping sides. 07 omitted the last line of
  BindingInsideDef in the assembly and failed to load with MissingEnd.
  08 restored V line 7935. 09 checked the edge argument. 10 grouped the
  marked position premises and checked the successor step.
* Controls 14–16 each collected 194, then exited 1 with
  `kernel.theorem.unproved`. For 14, replacing a ∈ b by equality in 179
  permits A = {0}, a = b = 0. For 15, requiring b ∈ A in 183 fails at
  empty A. For 16, testing the child's own membership as the closure
  premise permits X = {Not(Free(0))} without Free(0). The one-edge path
  contradicts 193. These are independently reasoned counterexamples.

No standalone or official-pin acceptance, build, pilot execution,
R generation, P ⇒ R validation or reusable proof artifact. No upstream,
pin, Kernel, TCB, axiom, qualification or HOLD change. Independent root
audit and Draft disposition remain pending.
