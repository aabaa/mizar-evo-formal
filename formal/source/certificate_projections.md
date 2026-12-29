# Root coverage and the original byte partition

**Hand derivation for both [TR-02/P0 originals](parsing_lemmas.miz#L15-L22).**
The only hypothesis is `pc_certificate(I, Y)` at the original `I : SrcInput`
and `Y : set`. Both declarations stay open. This is a proof-body candidate
for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39) at Formal
`e54cedd4bc76bfc0fd81b41583aef2d94b564099`, with SRC-01/v1.1,
LIB-01/v1 and FOL-01/v1 unchanged.

## One guarded instance, two projections

Fix the two binders in source order. Write `G(X)` for
`ex J being SrcInput st J = X`. The [#367 owner argument](inventory_unique.miz#L56-L83)
at X = I has witness I by reflexivity. For any formula F on a typed
owner, `ex J being SrcInput st J = I & F(J)` gives F(I) by equality
elimination. Conversely F(I) gives the existential with witness I.
This keeps the [same owner for every call](missing_root.miz#L70-L116),
including the calls inside the rule and lexical quantifiers. As in
[#368][alpha] and [#370](unknown_owner.miz#L76-L112), the guard stays
on the equivalence until the owner is supplied. Only the SrcInput guard
matches here. No signature or environment theorem is a premise.

Let C be the certificate call and M the **entire** right side of
[PcCertificateDef](parsing.miz#L4868-L4877). Instantiate the guarded
definition at I,Y, discharging the set guard with the binder for Y.
Apply `G(I) → (C ↔ M)` to the witness above. Take the forward implication
of the resulting equivalence and apply it to C. Only now project from M.
The node-count existential and lexical universal stay intact.

* **PcCertificateRootCoverage.** The fifth conjunct is the goal verbatim.
  The inner index uses I.nodes and the outer read uses Y. There is no
  substitution of a count, proof of a successful read or appeal to
  inventory uniqueness.
* **PcCertificateOriginalPartition.** The first conjunct supplies
  `src_s0_input(I)`. Specialize [SrcS0InputDef](syntax.miz#L580-L593)
  with the same guard, apply its forward implication and take its first
  conjunct. Apply [SrcInputDef](syntax.miz#L561-L577) likewise. Open
  its seventh conjunct with [fresh sets][choice] n, count and last. The first two
  facts in [the table matrix](missing_root.miz#L7-L22) use the same n.
  Pair them and introduce the target existential with witness n **inside**
  that scope. Its conclusion contains none of the three fresh variables
  free, so the elimination closes. Neither count nor last is identified
  with a witness from the certificate.

Discharge C and generalize Y and I for each result. This uses only
[typed definitions][pred], [quantification][quant] and
[natural deduction][proof]. The second projection retains all of
[SrcTokensDef](syntax.miz#L386-L404), including layout, the original
source identity and the empty-table branch. The first concerns only
[ordered code occurrences](parsing.miz#L4854-L4866). Neither requires a
nonempty yield or establishes [source fidelity](parsing.md#independent-relation-and-implementation).

## Candidate proof bodies

In a copy of `formal/source/parsing_lemmas.miz`, replace only the final
semicolon of each original with a newline, the common block below and
its corresponding ending. Keep the mixed binders, imports, labels,
`open` status and declaration order. [Matrix()][inline] captures I and Y
locally and expands by substitution. It adds no symbol or axiom.

```mizar
proof
  let I be SrcInput;
  let Y be set;
  assume Call: pc_certificate(I, Y);
  defpred Matrix() means
    src_s0_input(I) & I.environment = pc_environment &
    (ex count being set st fol_sequence(I.nodes, count) & fol_graph(Y, count) &
      (for i being set st i in count holds pc_rule(I, Y, i))) &
    (for t being set st t in pc_length(I.tokens) holds pc_lexical_token(I, t)) &
    pc_inventory(I, pc_get(Y, pc_get_last_index(I.nodes)));
  Owner: (ex J being SrcInput st J = I)
  proof
    take I;
    thus thesis;
  end;
  Law: ((ex J being SrcInput st J = I) implies
    (pc_certificate(I, Y) iff Matrix())) by PcCertificateDef;
  AtOwner: (pc_certificate(I, Y) iff Matrix()) by Owner, Law;
  Whole: Matrix() by Call, AtOwner;
```

### PcCertificateRootCoverage

```mizar
  thus pc_inventory(I, pc_get(Y, pc_get_last_index(I.nodes))) by Whole;
end;
```

### PcCertificateOriginalPartition

```mizar
  Core: src_s0_input(I) by Whole;
  Input: src_input(I) by Core, SrcS0InputDef;
  consider n, count, last being set such that
    Tables: (lib_byte_sequence(I.source_bytes, n)) &
      (src_tokens(I.tokens, I.source_bytes, I.source_id, n)) &
      (fol_sequence(I.nodes, count)) & (fol_successor(last, count)) &
      (src_node_sort(I.nodes, last, src_unit)) &
      (src_node_range(I.nodes, last, src_span(I.source_id, fol_zero, n))) &
      (for i being set st i in count holds (src_row(I.nodes, I.tokens, I.source_id, n, i))) &
      (for i being set st i in last holds
        (ex p being set st p in count & (src_child(I.nodes, p, i))) &
        (for p, r being set st p in count & r in count &
          (src_child(I.nodes, p, i)) & (src_child(I.nodes, r, i)) holds p = r))
    by Input, SrcInputDef;
  take n;
  thus lib_byte_sequence(I.source_bytes, n) by Tables;
  thus src_tokens(I.tokens, I.source_bytes, I.source_id, n) by Tables;
end;
```

## Boundary cases and source checks

* If the original table has a Code row for a semicolon and the root
  yield omits its ID, the second quantified clause of PcInventoryDef
  has no witness for that row. A span covering the semicolon cannot
  supply the missing read.
* If the byte length is nonzero and the token graph is empty,
  SrcTokensDef's zero branch requires zero length. Its other branch
  requires a first token range, hence a token read in the empty graph.
  Both fail even if the proposed code inventory is empty.

An independent read-only reviewer derived both projections and boundary
cases before seeing the candidate. The reviewer then checked the
guard applications, witness scope and both defining matrices against
the pin and Git sources. Removing the proof bodies restored all 1,445
original bytes. This was an unsigned review of the hand argument.

The author assembled the three blocks with `python3 "$D/assemble.py"`
and checked seven Git blobs with `python3 "$D/audit.py"` (exit 0),
from the repository root with D the extracted evidence directory.
The text checks detected all seven individual edits below. These are
source mismatches, with no processor verdict.

| Line | Edit | Lost identity |
| ---: | --- | --- |
| 17 | I.nodes to I.tokens | Original statement |
| 30 | take Y | Owner witness |
| 37 | Read I.nodes instead of Y | Yield graph |
| 51 | Use I.nodes as the second argument of pc_rule | Certificate body |
| 67 | Use I.nodes for I.tokens | Table matrix |
| 77 | take count | Byte length witness |
| 79 | Use last for n | Common length |

SHA-256 of `formal/source/parsing_lemmas.miz` in each copy

```text
3ff948244eecc3cb90252341048a7162c35bad841a0f199d2ce7a0e70ebebdbc  raw
8a87e00e5d33686aa9a35f22d5279a93a8284ee43850e5e6c656d4da403daf66  candidate
```

## Comparison boundary

The [#748 stop](https://github.com/aabaa/mizar-evo-formal/issues/39#issuecomment-8171326014)
stands. The direct Boolean step counts the owner guard, call and five
conjuncts. Even the displayed `AtOwner` can expose all seven after inline
expansion. The hand application of implication elimination gives no
evidence of a [six-atom][limit] comparison. The [Structure let][let]
and [original mixed binder](inventory_projection.md#reproduction-and-observations)
also remain comparison obstacles. See the [pin notation caveat](syntax.miz#L1-L6).

The [existing comparator](support_direct.md#sha-256) at
`b909a5faba5cb31877c17e0d6f6359db3972eb55` calls
[LockedWorkspace::read][dispatch], which [loads the workspace][read]
via [Cargo metadata][cargo] even offline. No invocation under the #842
gate. No parser, local or linked comparison, solver, execution, R
generation, P ⇒ R validation or admission is claimed.

[pred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L442
[quant]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L574-L592
[proof]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L237-L321
[inline]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/15.statements.md#L163-L194
[choice]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/15.statements.md#L277-L296
[alpha]: https://github.com/aabaa/mizar-evo-formal/blob/0287b609155cbb7a131419524f5017ac73339c8f/formal/fol/alpha_equivalence.miz#L45-L73
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4993-L5006
[let]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3564-L3580
[dispatch]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-driver/src/bin/cargo-mizar.rs#L1044-L1053
[read]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-resolve/src/imports/interface.rs#L86-L99
[cargo]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-build/src/planner.rs#L949-L957
