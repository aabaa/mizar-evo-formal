# Reversing a graph in Base and Formal · [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

**HOLD.** Two source proofs passed a linked comparison for ASSURE-06/v1,
LIB-01/v1 and FOL-01/v1. The checked result is agreement on **every
object** with the expanded Base cut. Equality of the two separately
named private terms follows by hand. No original target count changes.

## Checked statements

Let R be a [Formal graph on A](../fol/syntax.miz#L213-L229). Write
P(x,y) for Base's ordered_pair(x,y). Take G = graph_range(R) × A
in Base and I = reverse_cut(lib_grid(ec_image(R), A), R) in Formal.

* [BaseReverseRows](base_relations.miz#L88-L112) takes that specific I.
  For every object p it proves

      p ∈ I  ⇔  p ∈ G ∧ ∃ objects y,x (p = P(y,x) ∧ P(x,y) ∈ R).

* [BaseReverseCoordinates](base_relations.miz#L116-L144) takes G. For
  **any** objects y,x with P(y,x) ∈ G, it proves y ∈ ec_image(R),
  x ∈ A, and gives sets v,k with y = v and x = k. This includes
  rectangle cells with no corresponding edge.

The two witnesses explain how an object pair gives Formal coordinates.
Kuratowski injectivity identifies the coordinates with the product
witnesses, even on the diagonal. Substitute v,k. The output code becomes
lib_code(v,k), while the input edge gives fol_value(R,k,v). Conversely
the Formal grid supplies sets, which are objects, and the same codes
give the two Base tests. Both proofs derive the set-member guards.
The first checks the biconditional directly from definitions, without
citing the second. No injectivity of R is needed. Two keys with a shared
value give two reversed edges. Empty A gives two empty cuts.

## Identifying the Base set

The [Base inverse candidate](https://github.com/aabaa/mizar-evo-base/blob/7ac2f1efe5be6ce1f883e50004ff6496d9ac822a/foundation/src/bounded_inverse.miz#L7-L19)
defines its own private reverse_cut(G,R). At [the witness on line 51](https://github.com/aabaa/mizar-evo-base/blob/7ac2f1efe5be6ce1f883e50004ff6496d9ac822a/foundation/src/bounded_inverse.miz#L51)
its defining test expands to

    p ∈ G ∧ ∃ objects x,y (P(x,y) ∈ R ∧ p = P(y,x)).

Exchange the two existential binders and commute the conjunction inside.
This keeps each value in its original argument position. The result is
exactly the checked right side above. Hence by extensionality the Base
cut on G equals I. This permutation and final equality are **informal**.
Only the Formal cut has a local declaration under that name. The separate
universal equality attempts stopped at intake. No theorem assumes that
the two symbols coincide or takes the desired equality as a premise.

## Sources and check boundary

The [entry](base_relations.miz) imports only the complete [FOL syntax](../fol/syntax.miz).
The following blocks were checked from source with local identities.
No Base package, published dependency or proof receipt was used.

| Entry lines | Exact origin | Linked rows |
| --- | --- | --- |
| 6–36 | [Base relations](https://github.com/aabaa/mizar-evo-base/blob/966bd357269e7e20ad62211fa444f634ef034749/foundation/src/relations.miz), 1–31, blob `e14586db5a9e0d86b2cb027e4375e1c38188bb7b` | 60–64 |
| 39–50, 51–74 | [AG order 253](base_correspondence.miz#L39-L81), 39–50 and 58–81 at `c9af60a66016ae311bcc9c94814d1a673a264c36` | 65–70 |
| 76–83 | Order 173 trial 14, cut.miz 1–8, prior row 111, SHA-256 `015bb436ccf6db4b8371df5e8669547cc89a74923503b06d444541329d1b9318` | 71 |
| 88–112, 116–144 | New proofs | 72–73 |

Base excerpts are copyright (c) 2026 Kazuhisa Nakasho under the
[MIT license](../../LICENSE). The three bounded files are separate
candidates on `966bd357269e7e20ad62211fa444f634ef034749`. None is
merged into that baseline. The common relations file also matches
`ca3074d17cee8fbc40600fc5a8e624cb906375c1`. The order 173 graph
and identity theorems and the [earlier AG results](base_correspondence.md)
are outside the new entry.

The [language pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, §§10.3, 13.4, Chapters 14
and 16, with the [predicate notation caveat](README.md#authority-and-reuse).
The supplied indexed comparison binary is attributed to
`8e2656332727cea9d1db689732bab06e8b6cd202`, SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
From the AG package shell with only src/lib.rs, src/fol/syntax.miz and
src/foundation/base_relations.miz under src, offline on dev-linux2,
one thread, the command was

```sh
/usr/bin/taskset --cpu-list 4 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$comparator" foundation.base_relations indexed </dev/null
```

Trial 11 passed 74 items with Kernel schema 1 and zero release
registration views. Trials 12 and 13 changed only the statement,
respectively testing P(y,x) in R and requiring the old key to be in
the image. Both collected 74 and returned `kernel.theorem.unproved`.
A graph with only 0 ↦ 1 refutes both changes at P(1,0).
The domain and composition attempts remain unproved. The unsigned
[#63](https://github.com/aabaa/mizar-evo-formal/issues/63) handoff records
all 13 trials, failed inputs included. No official-pin acceptance,
standalone local check, audit, qualification, pilot execution, R generation
or P ⇒ R validation. AB's eleven originals, prior stops and all holds stand.
