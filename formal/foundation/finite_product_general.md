# Finite-product enumeration reduction (#39)

Three new comparison lemmas, in two same-entry assemblies.
**PlanFiniteProduct remains open.** The original statement in
[collection_lemmas.miz](collection_lemmas.miz#L412-L414) is unchanged.
No general finite union closure or induction has been asserted.

* PlanProductCutAtRow (row 64/65) constructs the exact image of a
  successor-length prefix as the shorter image with the last value
  adjoined, with explicit graph, membership and carrier premises. It
  permits repeated source values.
* PlanProductDropOne (row 124/125) uses an actual enumeration deletion
  at any given y in A and successor length. It supplies a shorter
  enumeration of A without y, the finite grid of the singleton y times
  finite B, and the exact object-level split of the original grid.
* PlanProductEnumeratedSuccessor (row 129/130) proves the successor
  step from the shorter-length statement over all enumerated carriers
  and explicit finite union closure. ProdBasisDef and ProdLengthDef
  are premises, not new assumptions of the library. The step does
  not supply that global union closure or discharge finite-length
  induction.

The prefix image and the delete-one route are independent. The latter
reuses #201/full DropOne, #207 singleton-product construction and #211
exact adjoin decomposition. The earlier #215 finite single adjoin and
conditional union results were consulted, but adding one point does
not prove finite union with an arbitrary finite strip. General finite
union and the induction base/closure over all natural lengths remain
to be proved.

## Exact comparison assemblies

Local fixed clone 94a252c69d40df8a67623819ed0169b890e5fdd4,
tree e2266a27ea95aac77056e7513046e82547390684. Later reviewed sources
were reused from fixed local originals. No public module was changed.
The new file consists of fragments, not a separately verified module.
Use the existing edition 2026 formal fixture and the exact full
fol.syntax, foundation.integers and foundation.collections of that
parent. Each assembly joins the listed inclusive line slices with one
additional LF, retaining the original final LF.

| Label | Previous fixed source | SHA-256 |
|---|---|---|
| P | #207 finite_product.miz (8fc6d77) | 810ade8994759805ab52292ee8420d8fff6d94f686ff0517609f11efc36aed50 |
| A | #211 finite_product_adjoin.miz (a0c3059) | 3cd540b0d4ba358d328754df2559e448c6caf27365fb26eae3793fe99c4754ba |
| D | full DropOne accepted same entry | f332803328d00f035344ac35191ff91e6cf628781137c8e1075847dbaeab493f |
| O | injection_bound ordered assembly | 84a723316329ca217ebf3d743c4ae76ac1a4ebe8d66071a1cfb8e198c5a02fab |

For cut: P:3, P:117–121, A:27–31, new:1–151. Assembly
SHA 025a3a5f9c0ca1dc23ad2333ca1885904b7b5e49d8cc61daa02330c74098891c.
For dropping: D:1–636, O:638–786, P:26–85, P:96–426, A:27–135,
new:153–273. Assembly SHA a6c09f4971fec4d103dc6ac6ff8119109a1656e8c163ed5b01625aff373c265b.
For instances: same old slices plus new:153–396. Assembly SHA
ae41a49b7815ddd0d0789b7e7cc15c9ac6052b86814a7a0e3fb48df846bda8db.
Final fragment SHA e15558019422cf3ed1ae8feab9361e8ddaafae8c5b22a0b692f5d94dd94ab2c6.

Comparison revision 6a41df21970ca98c7549e5c134069dd03f91e567 and
binary SHA f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23.
Each invocation used offline CPU 1, one Cargo/Rayon/OpenMP thread,
60s CPU and wall limits; no rebuild or old standalone rerun.

```sh
taskset -c 1 prlimit --cpu=60:60 -- timeout --signal=KILL 60s "$COMPARISON_PROBE" foundation.finite_product_general indexed
```

UTC 2026-12-25; comparison results (all raw captures preserved):

| UTC start | case | collected | exit | status |
|---|---|---:|---:|---|
| 23:07:58.699 | step | — | 1 | subset.source.unsupported_or_inconsistent |
| 23:08:17.771 | named | — | 1 | subset.source.unsupported_or_inconsistent |
| 23:09:38.740 | cut | 65 | 0 | Kernel 1, registration 0 |
| 23:10:16.392 | layer | — | 1 | subset.source.unsupported_or_inconsistent |
| 23:10:30.870 | distinct | 82 | 1 | kernel.theorem.unproved |
| 23:11:12.295 | descent | 83 | 1 | kernel.theorem.unproved |
| 23:11:36.135 | predecessor | 84 | 1 | kernel.theorem.unproved |
| 23:12:49.734 | minimum | 82 | 1 | kernel.theorem.unproved |
| 23:13:08.218 | guarded | 82 | 1 | kernel.theorem.unproved |
| 23:13:54.023 | dropping | 125 | 0 | Kernel 1, registration 0 |
| 23:14:38.182 | successor | 130 | 1 | kernel.theorem.unproved |
| 23:14:51.440 | instances | 130 | 0 | Kernel 1, registration 0 |

The collection-before-Kernel refusals and Kernel unproved attempts
remain distinct. The corrected successor used a membership guard to
specialize the supplied closure. No diagnostic identified the failed
leaf in other cases; the step, prefix decomposition, descent and
minimal-counterexample variants were stopped after their corrective
attempts. The local assistant invocation was interrupted after the
three accepted originals were fixed, before any further comparison;
the accepted fragment is exactly the final successful new.miz. All
inputs and stderr/stdout are preserved, including those failures.
No previous standalone check was rerun. Independent audit pending.

Formal language pin 22d63fd0673b9b00e589ef4c363f67ca350277ec, Kernel,
TCB, axioms, qualification, public definitions, signatures, #188 HOLD
and NO-RETEST remain unchanged. Formal pin acceptance, module
integration and the general PlanFiniteProduct conclusion are not
established.
