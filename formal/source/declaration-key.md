# Explicit declaration keys for local availability

**Draft · comparison only · actual hookup STOP.** This specializes
[D270 in the Structure inventory](structure-set.md#what-must-change-together)
to SRC-04/v1 and FOL-01/v1 for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39).
The [static review](declaration-key-review.md) identifies the fixed inputs
and the missing producer. The formulas below are mathematical notation for
a new isolated reference model. They neither type the original call nor
assume it has a truth value. Here P concerns local declaration positions.

## One owner and layout

Freeze Formal `1fa9b9a3fc7c1d8de362843dc55d40f3d5454783`,
module `formal.source.definitions`,
[`formal/source/definitions.miz#local:0:DefDeclaration`](definitions.miz#L11-L22),
no type arguments. In this comparison reserve the set tag τ = `fol_two`
for exactly this owner and layout. This choice is local to the comparison.
Aliases keep the same tag. Any other owner or incompatible layout needs
a distinct tag with established separation before sharing a table.
The tag alone cannot authenticate an owner or distinguish forged data.

Read the **stored sets** of the same typed receiver D in declaration
order, using zero-based ordinals j for the vector v(D).

| j | v(D)ⱼ | j | v(D)ⱼ |
| --- | --- | --- | --- |
| 0 | D.identity | 1 | D.kind |
| 2 | D.symbol | 3 | D.parameter_type |
| 4 | D.assumption | 5 | D.result_type |
| 6 | D.body | 7 | D.coherence_request |

Use [the existing set pair](../fol/syntax.miz#L8-L27) p = `fol_pair`
and the [inventory's tagged construction](structure-set.md#smallest-explicit-extension-of-567).
For v = v(D) write

```text
t₈ = ∅
tⱼ = p(vⱼ, tⱼ₊₁)      for j = 7 down to 0
key(D) = p(τ, t₀)
```

Fix a supplied same-type area C covering **every writer and query**,
including declarations with no row. C describes the scope of comparison.
It need not be a set. On each valid receiver, [§§5.7–5.8.2][fields] give
one set per selector. Starting with the fixed empty tail, each of the
eight steps and the tag application has two set inputs and a unique set
output. Thus for each D in scope there is exactly one key, independently
of whether D occurs in the table. All fields participate even when unused
by a particular kind. No unique-identity, release or well-formed-body
premise is needed. [§§3.4–3.5][types] give no widening of D to set.

### What equal keys recover

Equality of typed values preserves all projections and hence the key.
Conversely apply [PlanPairInjective](../foundation/collection_lemmas.miz#L130-L131)
to the outer pair and then at each of the eight fixed positions.
This recovers the tag and all eight coordinates, in order. Thus key
equality is equivalent to equality of the **encoded representations**
(owner, layout and vector) under the fixed tag agreement.

An inverse on the supplied image checks the tag, eight pairs with set
coordinates, the empty tail and correspondence to a supplied vector.
It returns that unique vector. Encoding it returns the same key.
Reading a freshly encoded vector recovers every coordinate. Shape alone
cannot establish that a receiver in C has this vector. Declarations
with equal `identity` but different bodies have distinct keys.

For **abstract declaration equality**, require exact-instance evidence
under [§§5.8.4–5][exact] for both values in every comparison, or an
existing extensionality result covering all of C. Only then does vector
equality recover D = E and give a unique original on the image. A plain
Structure guard supplies no such evidence. Reconstructing an exact
aggregate from the selectors need not recover a descendant. Do not
restrict the original binder to make this argument work.

## Typed rows and their exact image

Supply a set W of row indices with specified single-valued typed data
at each w, a declaration d(w) in C and a set s(w). W may be empty.
Positions need not be natural for the lookup comparison. W indexes the
given rows, with no assumption of one row per declaration. Its indices
are separate from source positions.

```text
row(D,i)   ⇔  ∃ w ∈ W. d(w) = D ∧ s(w) = i
P_key       =  { p(key(d(w)), s(w)) | w ∈ W }
read(D,i)  ⇔  fol_value(P_key, key(D), i)
```

The first line is a relation with a typed declaration argument and a
set argument. It requires no pair with a Structure coordinate. The second
line sends each row to exactly one pair of sets. Set formation uses only
the image of the supplied set W under the specified set-valued assignment
(with the usual replacement obligation). With an unbounded row predicate
alone no set P_key is obtained. There is no set of all Structures here.

For a candidate set Q require **every** output pair to be present
and **every** member of Q to arise from some w by this equation.
Equivalently, `Q = P_key`. This excludes filtering malformed entries,
inventing defaults, selecting one position or renumbering.
[FolValueDef](../fol/syntax.miz#L213-L217)
and outer pair injectivity give, for arbitrary sets k,i,

```text
fol_value(P_key,k,i)  ⇔  ∃ w ∈ W. key(d(w)) = k ∧ s(w) = i.
```

In particular, a source witness writes the queried pair at the same i.
In reverse, membership supplies a writer and the equation recovers **that
same i**. At k = key(D), reflection on C recovers d(w) = D. Hence
under the abstract equality condition above, for every D in C and set i,

```text
row(D,i)  ⇔  read(D,i).
```

Without that condition the comparison ends at representation rows.

```text
repRow(u,i) ⇔ ∃ w ∈ W. v(d(w)) = u ∧ s(w) = i
repRow(v(D),i) ⇔ read(D,i).
```

This weaker result cannot transfer lookup, absence or availability back
to arbitrary abstract declarations. Use `row` under abstract reflection
and only `repRow` otherwise for the following consequences.

* The set of positions at each key is exactly the source set of positions.
  This covers absence and multiple distinct answers. The domain is precisely
  the keys of writers, the range precisely their original positions.
  Repeated identical rows give one pair. No occurrence count is encoded.
* Functionality means at most one position for each source declaration
  (respectively representation), or each table key. If the source is
  functional, any two reads at one key give writers equal in the justified
  sense, so their positions coincide. Conversely two positions for one
  source give two reads at the same key, so table functionality forces
  them equal. Neither total coverage of C nor distinct positions across
  different keys follows. [FolGraphDef](../fol/syntax.miz#L219-L229)
  adds domain requirements absent from the availability site.

## The availability comparison

Keep D typed and fix the same sets J, visible, imported and site throughout.
For a supplied relation L write the following common context from
[lines 266–270](definitions.miz#L266-L270).

```text
available(L,D) ⇔
    D ∈ J ∧ D ∈ visible ∧ fol_natural(site) ∧
    (D ∈ imported ∨
     ∃ i : set. L(D,i) ∧ fol_natural(i) ∧ i ∈ site)
```

Compare L = row with L = read under the abstract correspondence.
The common conjuncts and imported alternative use the original inputs.
An import requires no lookup, position or local row. In the local branch
carry the very same witness i in either direction, preserving naturalness
and strict precedence. This gives equivalence of the two reference
conditions even for a nonfunctional input. It confers no receipt,
authentication, release or conditional-use permission.

The fixed originals supply neither the actual position writer nor an
association of its table with these rows. Connecting a real table would
require its authenticated population and positions, full equality evidence
on writers and readers, and exact agreement of all writes and reads,
including any proposed reuse of unchanged P. **STOP** at that boundary.
No original definition, rule, guard, Kernel, TCB, G/F, Formal pin or
adoption changes. Common pairing and set-image mathematics stay separate
with Base. No shared proof is duplicated here.

[fields]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md#L312-L361
[types]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md#L131-L160
[exact]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md#L404-L457
