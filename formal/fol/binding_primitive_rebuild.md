# Primitive reconstruction for Formal #39 B

**The linked comparison proved the three empty-graph cases. The finite
variable graph extension remains unproved.** This unsigned FOL-02/v1
slice of ASSURE-06/v1 adds [one private predicate and six auxiliary
proofs](binding_primitive_rebuild.miz). All [19 typed targets](binding_lemmas.miz)
remain open. Independent parent audit is pending.

## Checked statements and argument

For any natural cutoff c, each row below satisfies the original
[FolRebuildDef](binding.miz#L131-L139) with E equal to fol_zero and the
same node as input and output. The head h is any set.

| Trial 09 index | Node | Sort |
| --- | --- | --- |
| [149](binding_primitive_rebuild.miz#L89) | fol_false | fol_one |
| [151](binding_primitive_rebuild.miz#L153) | fol_app(h, fol_zero) | fol_zero |
| [152](binding_primitive_rebuild.miz#L216) | fol_atom(h, fol_zero) | fol_one |

[148](binding_primitive_rebuild.miz#L17) witnesses the finite domain by
the empty set. For row r = fol_rewrite_row(s,c,t,t), BindingListing gives
the singleton trace containing the pair (0,r), last index 0 and length
{0}. The private binding_primitive_start condition requires the original
rewrite step at that row. Each constructor proves it with the displayed
sort and cutoff. [150](binding_primitive_rebuild.miz#L128) witnesses the
[argument rule](binding.miz#L78-L85) at length 0 for any D, i and c.
No j belongs to that length. App and Atom use h and the two empty lists.
The Atom proof checks equivalence to the full formula disjunction.

[153](binding_primitive_rebuild.miz#L302) constructs a single E = fol_zero
for all three roots at cutoff zero, with independent function and predicate
heads. It proves the lookup clauses of [shift](binding.miz#L154-L164) and
[close](binding.miz#L266-L274) and their object-level row shape. No pair
or object belongs to E. This explains why the graph clauses alone require
no restriction on n or a. No signatures, arities, formation at either
depth, typed operation, output uniqueness or general reconstruction follow.

## Finite variable keys

The prior finite-leaves trial 09-domain proves BindingShiftLeafGraphExistsUnique
at 268. **Informal composition only.** Given natural n and binding_leaf_domain(K),
choose its E once. For each pair (c,t) in K, FolGraphDef supplies u.
BindingLeafGraphDef supplies both graph clauses and the shift leaf at that
read. [#239](https://github.com/aabaa/mizar-evo-formal/pull/239) BindingShiftInput
recovers natural c and the variable guard. Finiteness of K and the graph
give binding_finite(E), so [#231](https://github.com/aabaa/mizar-evo-formal/pull/231)
BindingRebuildLeaf supplies the one-row term rebuild for that same u.
The intended order is one E for all keys, with a separate trace per key.

Author trials 01-output and 02-filled collected 277 and exited 1 with
`kernel.theorem.unproved`. The only correction factored totality through
lib_filled. Both stopped in the entry containing BindingPrimitiveRead and
BindingPrimitiveAtKey. The diagnostic gives no failing line. A specific
remaining risk is line 53 of both candidates. Its cited facts and goal
involve eight distinct propositional atoms. The comparison's propositional
test caps them at six (tool/checker.rs lines 4963–5000, 5457–5494).
Other proof rules exist, so this observation alone does not locate the
failure. The second failure ended this branch before the outer existence
proof or singleton specialization. Neither failed candidate is a dependency
of the checked family.

## Reproduction and controls

Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`.
[Language authority and predicate-parentheses exception](binding.md#authority-and-scope)
at `22d63fd0673b9b00e589ef4c363f67ca350277ec`, A.9–A.14 and Chapters
9, 10, 12–14 and 16. Comparison processor
`6a41df21970ca98c7549e5c134069dd03f91e567`, prebuilt imported SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.

In the evidence bundle take V from prior/231/package/src/fol/binding_results.miz
(trial 57, SHA-256 `a119810e5501a5ad51f6a68ba0fefb55414a3e76a0138101b820d94c8a2e78f7`).
P is the new fragment, SHA-256
`4cd786b4f71a357d5b6d7e68846c4c1d19990b6e79eeaa28cc44e796a749af1d`.
Use prior/09-domain/package's Cargo.toml, Cargo.lock and src/lib.rs and
the four complete imports from inputs/formal under src. Form
src/fol/binding_primitive_rebuild.miz from these inclusive lines, preserving
endings and inserting one LF between ranges.

```text
P 1–6
V 93–97, 269–492, 1263–1302, 3140–3192, 3609–3722, 11–15,
  6334–6344, 6685–6697, 6757–6769, 6826–6831, 6891–6904, 6980–7002, 7123–7139
P 8–343
```

The author ran `python3 ../evidence/run.py 09-roots` from the checkout.
Exact argv, offline environment and UTC times are in
author/09-roots/invocation.json. CPU 3, one worker, GPUs hidden, hard
CPU and wall limits 60 s each. Entry SHA-256
`896579dc3a1115f32423f09bda4ad6a0c9c60a36a2fd92e6c3edc87149aacdfe`.
On 2026-12-26 at 07:51:32 UTC it loaded, collected 154, passed Kernel
schema 1 and the release-policy registration check with zero views,
exit 0, empty stderr, 1.585 s wall and 1.582 s CPU. The probe uses a
fixture snapshot. This is a linked source check with its built-in basis.
No standalone check, reusable receipt or official-pin acceptance is claimed.

Trials 03, 05 and 07 returned the same unproved diagnostic. Their respective
single corrections exposed the stored-row implication (04), introduced
the App code via a set equality (06) and split the Atom alternatives (08).
The passing prefixes overlap 09. Controls 10–12 each collected 154 and
exited 1 with that diagnostic. They respectively put False at term sort,
allowed a different output predicate head (choose f distinct from p),
or replaced the output argument list by fol_one, which contains an
unpaired zero. These explanations come from the grammar.

No changes to originals, product, official pin, upstream, Kernel, TCB,
axioms or HOLD. No pilot execution, R generation or P ⇒ R validation.
