# Recovering a graph key from the row inside support

[TrSupportDomain](support_domain.miz) passed one isolated linked development
comparison for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39),
SRC-06/v1 and FOL-01/v1. Given `tr_support(O,D,K)`, every set d in D
has a five-field row in O and belongs to **every U on which O is a graph**.
Graph existence is conditional. The caller supplies no row, dependency
field, origin or domain membership. No original theorem was changed or
closed. There is no admission or reusable proof artifact.

## The local proof object

1. `Row` cites the [whole TrSupportDef](proof_obligations.miz#L65-L74).
   Its direct-key universal joins with d ∈ D. Keep the complete existential,
   including origin. The four normalized conjuncts, key membership and
   existential goal fit the [six-atom limit][limit]. The [join][join]
   retires the used universal before recurring. The last equivalence's
   inner d is a different binder.
2. Fix any U with [fol_graph(O,U)](../fol/syntax.miz#L219-L229).
   `Shape` takes O itself. Graph shape and extensionality give equality
   with [the restriction to keys in U](../foundation/collection_lemmas.miz#L148-L155).
3. `Stored` cites just `Row`, `Shape` and four definitions. Open the five
   [local witnesses][elim]. The value in the actual pair is the whole
   `tr_row(G,A,p,L,origin)`. Use that value for r by the [row witness
   rule][anchor], transporting the pair across the proved graph equality.
   [The two pair presentations](../foundation/collection_lemmas.miz#L115-L128)
   agree. Keep the restriction opaque here. Unfold it at the next step,
   where [pair equality][pair] identifies the first coordinate with d.
   Neither r nor any field escapes into the domain conclusion.

This reconstructs the argument from the rules. The CLI gives no step trace.
See pinned [predicate guards][pred], [typed quantification][quant] and
[witness scope][scope]. The proof uses the existing [claim and take
instructions][steps]. It includes no prior proof bodies.

## Where this applies

In [#359, step 3](../validation_reflection.md#where-the-witnesses-come-from),
instantiate O,D,K with R,E,T. For each d in E the domain step d ∈ U
now follows under `fol_graph(R,U)` before selecting the contributing row.
Keep the actual contribution for its k ∈ M. The new existential need not
select those fields. This gives neither basis coverage nor alignment.

At [declaration introduction](conditional_obligations.miz#L167-L192),
the [#312 source comparison][match] locates the call at bytes [8885,8917)
with bindings O, static_keys and **stat**, the fifth local witness at
[8779,8783). All are sets. Its predicate at [2683,3054) in
`proof_obligations.miz` has ordered slots 0,1,2. Its row L is distinct
from the declaration site L. These are original source coordinates.
The isolated package checks copied definition blocks with its own slots.
Applying the result there still requires the actual support fact and,
for domain membership, the graph on that same O. Neither event bound in
[the original goal](translation_lemmas.miz#L139-L145) follows from domain
membership. The [comparison callback][callback] supplies hypothetical
instances only. The nonpositional loci and [stamp operands](structure-set.md)
still block ordinary introduction replay.

For [PlanResolutionUnique](proof_plan_lemmas.miz#L9-L11), each
[resolution call](environments.miz#L335-L346) needs a separate guarded
forward implication at its own (I,E,R) or (I,E,T). [Specialization][spec]
leaves two owner guards, one call, four outer clauses and the domain
existential in one eight-atom law. A [claim][block] must first prove its
formula. Splitting a goal cannot project a fact out of that law. The
missing producer must check the exact instantiated right side against
the guarded call, expose its conjuncts and pass each existential as a
top-level fact to fresh elimination. The [source reader][reader] has no
`given` arm and cannot introduce a guarded Structure with proof `let`.
The separate [formula certificate](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/formula_evidence.rs#L363-L368)
has no quantifier node. [VC definitional reduction][vc] requires an
existing goal-linked fact and an allowed unfolding request. It cannot
populate a claim in the [locked definition sequence][locked] from comparison
metadata. [Exact Structure equality][exact] also supplies no such implication.
No resolution or earlier stopped input was run.

## Evidence

Formal #359 `08601a5851b4b181ef8d93b3b376f83c6b80818a`, unchanged pin
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. Existing comparator
`b909a5faba5cb31877c17e0d6f6359db3972eb55`, [binary and lock digests](support_direct.md#sha-256).
Use the [manifest, lock, empty lib.rs and two dependency slices](support_direct.md#inputs-and-prior-evidence)
without the direct-key client. Construct `src/source/support_domain.miz`
from the repository root as follows. Each package has 15 definitions and
one theorem by source count.

```sh
echo 'import ..fol.syntax, .proof_obligations;'
echo
sed -n '118,129p;150,156p' formal/foundation/collection_lemmas.miz
cat formal/source/support_domain.miz
```

Ran the [exact bounded command](resolution_witness.md#fixed-comparison-evidence)
once per fresh package, `cargo-mizar mizar verify --offline --locked`, CPU 6,
55 s CPU, 59 s wall, 2 GiB address space. UTC on 2026-12-28. Each mutation
applies independently to all occurrences in the new fragment.

| Input | Change | Start–end | Exit |
| --- | --- | --- | ---: |
| domain | Unchanged | 21:40:23.701086366–24.150341284 | 0 |
| indirect | `d in D` to `d in K` | 21:40:27.666149490–28.089907363 | 1 |
| other | `fol_graph(O, U)` to `fol_graph(D, U)` | 21:40:28.095727488–28.510448400 | 1 |
| missing | Remove `Shape, ` from the citation in Stored | 21:40:28.516339610–28.936133361 | 1 |

All stdout and successful stderr empty. Each refusal gave exactly
`cargo mizar: formal: source.support_domain: kernel.theorem.unproved`
and LF on stderr. Entry SHA-256 in order

```text
00a5d502cf7ccbbd5e092d245fba7e2ba7ae979b9b0ba41049898f0146075e82
6325e80b61475e41da8014c18a8f8b54daa70d8b4d6f167dc586f9571bb4e09c
138774bff094fb95dd86f4ecae130faa4f698960b7e25a54f2aabc615fd73975
23d47383daf1c0f4dc10b6125f300fb589471a0f12b88f94fff2f265526ec927
```

For indirect, let D = {1} with the sole row at 1 recording {0}.
Then K = {0,1} and 0 has no row. For other, let D = K = {pair(0,0)}
and O store one row with empty dependencies at pair(0,0). D is a graph
on {0}, which excludes that key. Missing leaves the statement true but
withholds the equality that justifies transport.

A separate author audit reconstructed definitions by name from Git,
checked all 17 original file hashes against the preserved comparison
inventory, checked the support binding sites, reversed the mutations
and read all exits, times and both streams. Its first literal comparison
stopped on a line break after `st`. Accounting for that one whitespace
change verified both occurrences and all **50/50** manifested files.
No verifier retry. Local handoff `formal-support-domain.ZCBCBUVH.tar.gz`
SHA-256 `99d3a4dbd61e3b678f835231e9e06752ade02152c03aaaac491607a5a39d10df`.
Shared captures and binary leave capture and build errors possible.
Independent reviewer reproduction remains pending. No rebuild, standalone
local check, full check, solver, pilot execution, R generation or P ⇒ R validation.

[pred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L442
[quant]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L574-L592
[scope]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L310-L321
[match]: https://github.com/aabaa/mizar-evo/blob/f45f5b836eb694e7c84eb434075aa2564a7333c4/tests/isolated/eo_witness_projection.py
[callback]: https://github.com/aabaa/mizar-evo/blob/f45f5b836eb694e7c84eb434075aa2564a7333c4/crates/mizar-resolve/src/imports.rs#L1564-L1665
[exact]: https://github.com/aabaa/mizar-evo/pull/311
[vc]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-vc/src/discharge.rs#L1487-L1519
[locked]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-proof/src/status.rs#L103-L139
[steps]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L1960-L1973
[reader]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3550-L3654
[block]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5651-L5704
[spec]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5970-L6001
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4963-L5006
[pair]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6781-L6802
[elim]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6948-L6972
[anchor]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L7015-L7067
[join]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L7103-L7156
