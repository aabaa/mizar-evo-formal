# Child order and source identity

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-01/v1.1 · FOL-01/v1 · LIB-01/v1

**The exact [PlanSourceChildEarlier](proof_plan_lemmas.miz#L6-L7) remains
open.** The linked comparison checked the full expansion for arbitrary
I, the named predicate at the original constructor, and an unfolding
law for arbitrary I. The final citation of two checked laws failed.
Keep the milestone open for further work and [independent audit](https://github.com/aabaa/mizar-evo-formal/issues/63).

## The exact boundary

Run 14 accepted all 224 items of the linked package, including the
[comparison entry](child_order.miz). Rows below are zero-based.

| Row | Statement and scope |
| --- | --- |
| [210–211](child_order.miz#L471-L523) | Prove order from the full nine-field condition, then specialize to the projections of any I. |
| [212](child_order.miz#L525-L543) | For arbitrary I, p and c, replace only `src_input(I)` with the entire [defining body](syntax.miz#L564-L576). The internal parent binder p becomes a. Keep `src_child(I.nodes, p, c)` and conclude `c in p`. |
| [222](child_order.miz#L745-L775) | Use `src_input` itself at the original nine-field SrcInput constructor. Every field is arbitrary. Use the child relation on that same N. No reconstruction of an arbitrary I is invoked. |
| [223](child_order.miz#L777-L786) | For arbitrary I, write G for “some SrcInput J equals I”, P for `src_input(I)` and F for the nine-field body at its projections. Prove G ∧ ((G ⇒ (P ⇔ F)) ∨ ¬G). This supplies both the guard and the defining law. |

**Run 15** appended one blank line and the following block to run 14.
The original bytes [275,408) include the open marker and terminator.
The submitted statement changes only those delimiters for the proof.
No other plan statement was imported.

```mizar
theorem PlanSourceChildEarlier:
  for I being SrcInput, p, c being set st src_input(I) & src_child(I.nodes, p, c) holds c in p
  by SrcInputUnfolding, SrcProjectedChildEarlier;
```

The comparator printed `loaded source.child_order` and `collected 225`.
Stderr contained `Error: "kernel.theorem.unproved"`. It gave
no failing leaf, Kernel acceptance or registration result. The exact attempt stopped there.

**Informal composition.** At the given I, row 223 supplies G, excluding
the negative alternative. Thus P gives F. Apply row 211 at the same I, p
and c using the given child relation. This would finish the exact target
without a constructor equation. The comparison has no checked final step.
The [citation loop](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L5900-L5970)
tests whole laws and instances against the current goal. It does not
automatically put both specialized conclusions into the local facts.
The [block collector](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L3582-L3602)
requires a trivial guard for a proof `let`. The variable I has a structure guard.
These are static limits on the two routes, without an internal trace
or a claim that no proof exists. No retry of the stopped selection or
typed trace series was made.

## How the order is obtained

Follow [the plan](../proof-plan.md#ast-and-resolution) and the
[occurrence contract](README.md#occurrence-rows-and-formation-table).
Neither span containment nor a successful lookup by itself orders nodes.

* [Row 197](child_order.miz#L105-L143) uses [SrcLinksDef](syntax.miz#L510-L528)
  and a child read. Extract the actual child length. Graph lookup puts
  the slot in that length. Instantiate the order clause at that slot
  and value. This discharges the exact-domain step left as a hypothesis
  in [PilotChildOrder](../../tests/parsing/subsettrans/reach.miz#L80-L113).
* [Rows 200 and 203](child_order.miz#L164-L344) compare the stored
  [parent node](syntax.miz#L293-L297) with the independently witnessed
  [row](syntax.miz#L530-L545). Functionality identifies the nodes.
  Five pair inversions recover all six fields. Transport the links to
  the actual span, kind, anchors and child table.
* [Row 208](child_order.miz#L346-L468) opens the seven [child witnesses](syntax.miz#L420-L425).
  The first read gives p ∈ count by graph lookup. This licenses the
  row at p. Rows 203 and 197 applied to the two reads give c ∈ p.
  The conclusion retains both bounds. Row 210 then eliminates the
  length, count and root witnesses together. No parent membership, valid
  row, exact lookup, injectivity, link, or ordering theorem is left as
  an added premise of rows 210–212 or 222.

[Rows 214–215](child_order.miz#L545-L617) characterize the
[source ID constructor](syntax.miz#L311-L316) in both directions.
The bundle must be nonempty bytes and the unit natural. [Rows 216
and 219](child_order.miz#L619-L706) recover all span coordinates and
force the identity in a range check to match the stored source.

Two existing SRC-01 expectations have **exact linked comparison proofs**
in this separate entry. [SrcForwardReferenceInvalid](child_order.miz#L145-L162)
uses the singleton read to force zero into zero.
[SrcForeignSourceInvalid](child_order.miz#L709-L743) would equate the
fixture ID with zero, although its pair contains a singleton.
The statements match [examples 355–357](examples.miz#L355-L357)
and [147–148](examples.miz#L147-L148). Both original files remain unchanged.

The entry reuses [collection lemmas 115–188](../foundation/collection_lemmas.miz#L115-L188)
and [the fixture ID](examples.miz#L12-L15) verbatim. The two reused proofs
earn no new credit. The 15 other theorem rows include the two exact
examples and 13 related results, several with overlapping scope. The other definitions are private. SrcSlotDef gives
the singleton of x for every previous argument. Its membership guard
lets successive witnesses be handled in order and always holds at x.
The predicates name the child, node, row, edge, table, position, input,
identity and range clauses. There is no new axiom or open theorem.
The comparison entry is a separate client with copied labels. Do not
combine it with the original example or collection lemma modules.

## Inputs and observations

Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [specification pin](../../docs/upstream-spec.md)
is `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See [SRC-01 authority](README.md#authority-and-three-syntax-layers)
and [Chapter 16](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md).
Parenthesized predicates retain the documented grammar caveat.

All starts on 2026-12-26 UTC. Counts overlap. All inputs loaded and
collected. Exit 0 gave Kernel schema 1 on the comparison TG basis,
zero release registration views, all indexed rows and empty stderr.
Every exit 1 gave only the unproved diagnostic after collection.

| Input | Start | Exit | Items | Wall / CPU seconds |
| --- | --- | --- | --- | --- |
| 01-links | 15:12:59 | 0 | 198 | 1.7531 / 1.734 |
| 02-forward | 15:13:10 | 0 | 199 | 1.7319 / 1.7291 |
| 03-node | 15:13:36 | 0 | 200 | 1.8008 / 1.7939 |
| 04-row | 15:14:30 | 0 | 204 | 1.8911 / 1.8881 |
| 05-position | 15:15:10 | 0 | 209 | 1.9952 / 1.9921 |
| 06-fields | 15:16:08 | 0 | 212 | 2.0448 / 2.0419 |
| 07-expanded | 15:16:21 | 0 | 213 | 2.0695 / 2.0666 |
| 08-identity | 15:17:11 | 1 | 215 | 1.6732 / 1.6678 |
| 09-named-id | 15:17:36 | 0 | 215 | 2.0919 / 2.0891 |
| 10-span | 15:18:04 | 1 | 219 | 1.7185 / 1.7159 |
| 11-endpoints | 15:18:35 | 0 | 220 | 2.1386 / 2.1337 |
| 12-foreign | 15:18:54 | 0 | 222 | 2.1889 / 2.1829 |
| 13-constructor | 15:20:17 | 0 | 223 | 2.2034 / 2.2006 |
| 14-unfold | 15:20:59 | 0 | 224 | 2.2276 / 2.2213 |
| 15-exact | 15:21:30 | 1 | 225 | 1.7966 / 1.7939 |
| 16-slot | 15:21:54 | 1 | 224 | 1.9947 / 1.794 |
| 17-anchors | 15:21:56 | 1 | 224 | 1.7983 / 1.7918 |
| 18-no-row | 15:21:58 | 1 | 224 | 1.7907 / 1.7875 |
| 19-empty-id | 15:22:00 | 1 | 224 | 2.0549 / 1.7953 |
| 20-foreign | 15:22:02 | 1 | 224 | 1.7904 / 1.7846 |
| 21-reverse | 15:22:04 | 1 | 224 | 1.8088 / 1.789 |
| 22-tokens | 15:22:06 | 1 | 224 | 1.7843 / 1.7811 |

01–02 and 04–07 end at lines 143, 162, 344, 468, 523 and 543.
03 used the explicit six equalities before 04 grouped them in SrcFieldsDef.
08 tried the identity equivalence directly. 09 named the pair by id and
carried its equation. 10 added the constructor specialization, span and
range proofs. 11 grouped the existential endpoint witnesses in
SrcEndpointsDef. Both corrected entries passed. Neither failure
identified a specific proof step. 11–14 end at lines 706, 743, 775 and 786.

Each control changes one line of 14. These are proof sensitivity checks.
Rejection alone establishes no countermodel.

| Run | Line | Change and reason |
| --- | --- | --- |
| 16 | 107 | Replace u by j in the conclusion. Slot order need not be node order. |
| 17 | 271 | Use A in place of C. Token anchors cannot supply the child table. |
| 18 | 537 | Replace the row condition by i ∈ count. Parent existence alone supplies no link order. |
| 19 | 602 | Substitute src_bytes for src_nonempty_bytes. An empty bundle fails identity. |
| 20 | 716 | Remove the negation. The fixture ID differs from zero. |
| 21 | 751 | Reverse membership. Children precede their parent. |
| 22 | 784 | Pass tokens in the nodes field. The two tables have distinct obligations. |

## Reproduction and custody

Use the [#263](https://github.com/aabaa/mizar-evo-formal/pull/263) run 05
Cargo fixture from head `9d805443e1b8a35e51a6198cf4c1ffe7894eb9c7`
(Cargo.toml, Cargo.lock, empty src/lib.rs). Under src/ copy complete
formal/ files fol/syntax.miz, foundation/{integers,collections,data}.miz,
source/syntax.miz and source/child_order.miz. No environment or earlier
proof entry participates. The prebuilt [#254 processor](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
uses the [indexed comparison probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L81)
with step reporting and a fixture snapshot. For independent reproduction
place that processor revision beside probe/ as processor/ and use
`cargo build --locked --offline --bin imported` in probe/ with the supplied
lock and historical build environment (Rust and Cargo 1.99.1).
No build in this work. From the package root, with IMPORTED pointing to
the supplied binary, the command was

```sh
env -i HOME="$HOME" PATH="$HOME/.cargo/bin:/usr/bin:/bin" LC_ALL=C TZ=UTC \
  CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RUSTUP_AUTO_INSTALL=0 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" source.child_order indexed </dev/null
```

| Asset | SHA-256 |
| --- | --- |
| imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| 14 entry | `49aa6e24a43607b354a0d43703ea13b67cdec91643d1d56a453a5c34c96d16d8` |
| 14 stdout | `a5d41906c8c5f3b08ab6bab61e10ba07663da09e53fa631e8512a4f59f3a78ab` |
| 15 exact | `504db9c1aa98b316bfe1921e30e0dca842c4355b6318f768d6726930e2056a40` |
| CHILD_RESEARCH_RAW.sha256 (390 files) | `40676348f2c22dcf85b559fa223992aae6b53550bc26f7335e06757bb1d75ee9` |

The parent handoff retains full packages and pre/post inventories,
argv, environment, UTC endpoints, exit and streams in child-research/runs/.
It includes original bytes, probe sources, locks and historical build
records. Shared comparator, fixture and capture errors remain audit risks.
No standalone local or pin check, reusable receipt, parsing fidelity,
source acceptance, pilot execution, R generation or P ⇒ R validation.
Kernel, TCB, axioms, eligibility, release policy, pin and HOLD are unchanged.
