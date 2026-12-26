# Shift through a unary application · Formal #39

[BindingUnaryShiftExists](binding_unary_shift.miz#L479) proves existence
of the **graph and reconstruction** for App(h,[t]) with one variable
argument. The linked comparison accepted the proof at index 204.
[BindingShiftExistsUnique](binding_lemmas.miz#L29-L34) stays open.

## Statement and construction

For every natural shift amount n, natural local cutoff c, set h and
variable t, there exist u and E such that

* [fol_shift_leaf(n,c,t,u)](binding.miz#L141-L152) holds,
* [fol_rebuild](binding.miz#L131-L139) with E at term sort and cutoff c
  takes App(h,[t]) to App(h,[u]),
* every read of E at a paired key (i,x) returns a y satisfying
  fol_shift_leaf(n,i,x,y), and
* every **object** in E has the form ((i,x),y) with set coordinates.

Here [t] denotes the singleton graph with row (0,t). A variable is
Free(a) or Bound(a) for natural a. The last three conditions are
the existing #231 predicate `binding_shifting_graph`. At c = 0 these
are exactly the term graph conditions of [FolShiftDef](binding.miz#L154-L164).
No image, leaf graph, argument rewrite or trace is supplied. Free IDs
and indices below c are retained. External indices k use k + n, including
the boundary k = c. This is a structural prerequisite of FOL-02/v1 in
ASSURE-06/v1, [#39](https://github.com/aabaa/mizar-evo-formal/issues/39).

Trial 13 checks nine auxiliary theorem rows and four private definitions
in the [fragment](binding_unary_shift.miz). Rows 0–191 are providers.
The four definitions name the singleton argument list, two-row listing,
leaf premises and existential conclusion. Original definitions are unchanged.

| Trial 13 proof indices | Argument |
| --- | --- |
| [192, 194–195](binding_unary_shift.miz#L9) | The variable read justifies the first rewrite. Both argument sequences have length {0}. The only slot has its two reads and cites that first term judgement strictly before {0}. |
| [197–198](binding_unary_shift.miz#L142) | Start with the singleton listing and store the second judgement at its length. The argument proof justifies the application with the same head. |
| [200–201](binding_unary_shift.miz#L253) | Split every index of the final listing into 0 or {0}. Check both against that listing and exhibit it in FolRebuildDef. Instantiate the two rows with the argument and application codes. |
| [202, 204](binding_unary_shift.miz#L392) | BindingLeafGraph supplies the finite singleton E with row ((c,t),u). Its exact read law identifies all three coordinates at any lookup. Use that same E for reconstruction and object shape. BindingShiftLeafTotal supplies u, including the addition witness for external indices. |

## Typed gap

The original typed theorem ranges over arbitrary well-formed nodes of
both sorts. This construction does not establish source formation,
signature membership or arity of h, target formation over G at d+n,
arbitrary argument lists, nested reconstruction or typed uniqueness.
The comparison [block collector](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L3582-L3602)
requires a trivial guard on a proof let. The original S has a FolSignature
guard. No typed guard retry or substitution of a weaker theorem for an
original was made. All [19 original targets](binding_lemmas.miz) remain open.

For substitution a mapped image r would still need its **root** shift
with amount equal to the local binder count, with both formation guards,
and insertion once without cascading. No simultaneous substitution,
composition, FV, freshness, opening or closing result follows here.
The [#271](https://github.com/aabaa/mizar-evo-formal/pull/271) supply
and occurrence results are separate. The stopped general trace,
finite shared-variable reconstruction, Close and induction paths
were excluded.

## Linked comparison and reproduction

Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`.
[Language pin and approved parentheses exception](binding.md#authority-and-scope)
at `22d63fd0673b9b00e589ef4c363f67ca350277ec`, A.9–A.14, Chapters
9, 10, 12–14 and 16. The existing imported probe uses [processor #254](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202),
a fixture snapshot and the built-in basis. The unsigned local research
archive is `../evidence/binding-unary-shift-science.tar.gz`.

| SHA-256 input or output | Digest |
| --- | --- |
| syntax.miz | `1996bf06b367143de011eb81c755a9cf00e5f291ecf8d10bb52b6aeaf2884f2c` |
| binding.miz | `1f3cd80cab0b77a08ae9ac21ca41371d7a444fe282d21de14530331cf31ee895` |
| binding_lemmas.miz | `4ded4f1b4cdc007802f6b321bb76cb18653456108cfe841be9aba915c5f7998d` |
| U, [#249](https://github.com/aabaa/mizar-evo-formal/pull/249) trial 09-domain entry | `56caff6ac0fe72d6a367b4289d8e008de2da52a164b8caa771d7f6e326cb99b7` |
| V, [#231](https://github.com/aabaa/mizar-evo-formal/pull/231) trial 57-fresh-image entry | `a119810e5501a5ad51f6a68ba0fefb55414a3e76a0138101b820d94c8a2e78f7` |
| F, binding_unary_shift.miz | `e356a6131561b67e69f30f9ae48695bb430cb3fcd202ceeb362237a452e213a5` |
| Assembled entry 13 | `20e336b0b5d1eb945d09d53e55fc8e10f1ce24dfbedf51ae5ce134af8802221a` |
| Prebuilt imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| Stdout 13 | `9717d6d177f7957e20aa6b8a41fa1b63bef32ac198d72a312694b0a6ea755b00` |

Use U's Cargo.toml, Cargo.lock and empty src/lib.rs. Copy the complete
Formal fol/{syntax,binding} and foundation/{integers,collections} modules
under src with paths and extensions preserved. The open lemma file is
only a reference. Under prior/, U and V are respectively
`binding249/package/src/fol/binding_finite_leaves.miz` and
`binding231/package/src/fol/binding_results.miz`. Concatenate the
following inclusive lines for src/fol/binding_unary_shift.miz, keeping
line endings and adding one LF between successive ranges.

```text
F 1–6
U 8–39, 93–97, 237–1824, 2524–2720
V 3609–3722, 3730–3734, 3817–3883, 6207–6215
F 8–534
```

Author command `python3 ../evidence/science/run.py 13-existence` from
the checkout. In the saved package with IMPORTED set to argv[9] from
author/13-existence/invocation.json the equivalent command is

```sh
env -i HOME=/home/nakasho PATH=/home/nakasho/.local/bin:/usr/bin:/bin \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" fol.binding_unary_shift indexed </dev/null
```

Trial 13 ran 2026-12-26 18:49:34.478951–18:49:37.185624 UTC,
2.706 s wall and 2.703 s CPU. Loaded, collected 205, Kernel schema 1,
release registration views 0, exit 0, empty stderr. This is a linked
source proof under the stated comparison. No separate standalone check,
official-pin acceptance, reusable proof receipt, build, solver, runtime,
pilot execution, R generation or P ⇒ R validation. No upstream, pin,
Kernel, TCB, axiom, qualification or HOLD changes. Independent root
audit and Draft disposition remain pending.

## Trial groups and stops

The science archive records all 16 distinct entries in attempts.tsv
with per-trial driver, spans, manifests, package, candidate, argv, env,
UTC interval, exit and raw streams in author/. The diagnostics reported
no failing line. Eight passes overlap. Only 13 counts for the result above.

* **01–06, separate stopped quantified equality experiment.** 01 was
  unproved. 02 separated the retained reads and first successor.
  03 checked the three-row listing and individual variable, equality
  and binder rules at 211 items. 04 stopped at collection with
  `subset.source.unsupported_or_inconsistent`. The position proof lacked
  a [required take](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L4021-L4026).
  05 supplied the zero witness. 06 separated empty membership, cutoff
  order and coverage specialization. Both collected 215 and exited 1
  with `kernel.theorem.unproved`. Stopped there. No quantified rebuild
  or shift credit. Only the variable row is reused in 13.
* **07–13, unary application.** 07–09 checked the argument, two-row
  construction and reconstruction given the listing. 10 failed in the
  Kernel with an existential listing. 11 used the explicit two-row graph.
  12 checked the singleton graph and 13 supplied its output. This goes
  beyond [#251](https://github.com/aabaa/mizar-evo-formal/pull/251)'s
  empty lists and empty E.
* **14–16, invalid conclusions with proofs retained.** Each collected
  205 and exited 1 with `kernel.theorem.unproved`. 14 changes the leaf
  cutoff to zero. For n = c = 1 the original keeps Bound(0) local and
  the mutation requires Bound(1). 15 changes the output head to zero,
  impossible for h = 1 even with Free(0). 16 requires argument rewriting
  at position zero, which has no prior position for the sole slot.
  These are mathematical counterexamples, not generated models.
