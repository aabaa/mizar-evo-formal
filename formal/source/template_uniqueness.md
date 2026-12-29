# Unique template instances from independent substitution histories

**Hand proof candidate for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39).**
The two original declarations below remain open. The argument compares
already supplied histories. In particular it needs neither a constructor
for a history on every leaf key nor totality of shifting or substitution.
It gives [alpha agreement](#the-two-instances) for both output formulas.
See the [witness examples and audit](template_uniqueness_audit.md).

Formal `f1febaca2b4d240002b02afa307f7bff54f2faa1`, FOL-01/02, LIB-01,
SRC-03/05 v1. The [explicit value fragment](elaboration.md#capture-safe-explicit-value-templates)
uses [§§18.2.5–6][scope] and [§18.10][use] at the unchanged pin. The
relations below are Formal's independent definitions. No source-level
instantiation, constraint discharge or declaration receipt follows.

## Exact goals

[FOL-02](../fol/binding_lemmas.miz#L52-L55)

```mizar
open theorem BindingSubstUnique:
  for S being FolSignature, G, H, d, A, R, s, t, u, v being set st
    fol_subst(S, G, H, d, A, R, s, t, u) &
    fol_subst(S, G, H, d, A, R, s, t, v) holds u = v;
```

[SRC-05](elaboration_lemmas.miz#L68-L71)

```mizar
open theorem TplInstanceUnique:
  for S being FolSignature, V being TypVocabulary, D being TplSchema,
    H, d, R, c, p, e, q being set st tpl_instance(S, V, D, H, d, R, c, p) &
    tpl_instance(S, V, D, H, d, R, e, q) holds c = e & p = q;
```

For each statement introduce the binders in order and assume its full
antecedent. Use [typed defining equivalences][pred] under these guards.
For example the witnesses for
`ex S1 being FolSignature st S1 = S`,
`ex V1 being TypVocabulary st V1 = V` and
`ex D1 being TplSchema st D1 = D` are respectively
[S](../fol/syntax.miz#L252-L259), [V](types.miz#L36-L45) and
[D](template_instances.miz#L11-L19). Only S occurs in the first proof.
Eliminate any such copies by equality **before** projecting fields.
Set arguments come from the set binders, set-valued fields and functions,
or fresh set witnesses in the defining clauses. No record-to-set
conversion or equality from selector agreement is needed.

## Comparing reads

Work in the [ordinary extensional set background](../fol/README.md#mathematical-background-and-representation)
of the draft. Write 0 and 1 for the two sort codes, and read a graph at
a key to mean [FolValueDef](../fol/syntax.miz#L213-L235).

* [Pairs and tags](../fol/syntax.miz#L8-L163). In {{x},{x,y}}, the unique
  object in every member is x. Once x is recovered, y is the unique
  other object in some member if there is one, and x otherwise. Hence
  equal pairs give both coordinates, also for nested rows. Unequal tag
  positions cannot agree since cancelling common singleton layers would
  equate the empty set with a singleton. This separates all constructors
  and also distinguishes 0 from 1.
* Every read of a graph on B has key in B. Apply the all-object row
  clause to its pair and cancel coordinates. Conversely every key in B
  has a read and the last graph clause makes it unique. Thus two domains
  for one graph coincide by both inclusions, including object members
  by `fol_set_members`. On a common domain, pointwise equal reads give
  equal graphs. Decompose **each object** of either graph and use the
  matching pair in the other.
* [Indices](../fol/syntax.miz#L172-L211). Successors of the same set
  agree by their membership equivalences for all objects. In a sequence
  of length N, an earlier index inside a current index is in N by
  transitivity. For a nonempty set of bad indices separated from N,
  FolNaturalDef supplies a least one. No strictly earlier index is bad.
  Indeed a bad predecessor would equal or contain the least index,
  contradicting irreflexivity directly or by transitivity of that index.
  This uses only finite separation on the supplied domains, with no
  assumption of regularity for arbitrary inputs.

**Addition at a read.** Open two [LibNatAddDef](../foundation/integers.miz#L6-L15)
witnesses for the same a,b. Their lengths coincide with the supplied
successor N of b. Separate the indices of N with unequal reads. A least
one j cannot be 0 by the two initial reads. Hence j is nonempty and a
subset of N. Take its greatest member i using FolNaturalDef on N.
Every member of j is i or in i, and i is a subset of j by transitivity
of j. Also i belongs to b since j is b or in b, and b is transitive.
At i the two transition clauses therefore apply. Their next indices
both equal j by the membership equation just obtained. Their old values
agree by minimality and functionality, so their new values agree by
successor uniqueness. This contradicts the reads at j. In particular
the two final reads at b agree, including when b is 0.

## Agreement of two rebuilds

Open [FolRebuildDef](../fol/binding.miz#L130-L138) twice at the same
sort, local depth and input. Use separate leaf graphs E and F, with
their own finite key sets, and separate sequences X,Y with last indices
k,l and lengths N,M. For this paragraph suppose that **whenever both
graphs read the key (h,z), their values agree**. This condition is
derived twice below. There is no requirement to read the same keys.

Separate from N the i for which there is a j in M and there are
[rows](../fol/binding.miz#L65-L85)
`(s,h,z,x)` at X[i] and `(s,h,z,y)` at Y[j] with x different from y.
The separation concerns just two fixed sequences. All row coordinates
can be bounded by following membership through their nested pairs.
Take the least such i and any witnessing j and rows. At each index,
open [FolRewriteStepDef](../fol/binding.miz#L121-L128). Functionality
identifies the step's stored row with the displayed read. Pair
cancellation identifies **all four** coordinates, so the two steps
use the same sort branch and input constructor.

Each paired prior read below has a left index in i and a right index
in j by FolRewritePriorDef. They are in N and M. Once sort, depth and
input agree, their outputs agree by minimality on the left, uniformly
over the right index. Apply this to the [actual cases](../fol/binding.miz#L87-L119).

| Input | Why x and y agree |
| --- | --- |
| Free or Bound | The term steps read the common leaf key (h,z). |
| App or Atom | Both keep the recovered head. Compare their argument graphs as below. |
| Eq | Pair the first operands and then the second, each at sort 0 and depth h. Rebuild the same ordered equality. |
| False | Both steps return False. |
| Not | Compare the sole formula child at sort 1 and depth h. |
| And, Or, Imp, Iff | The input tag fixes the output tag in the same disjunct. Compare both ordered children at sort 1 and depth h. |
| All or Ex | The input fixes which binder is returned. Both witnesses for the successor of h coincide. Compare the formula bodies at that depth. |

For App and Atom, pair cancellation gives the same input argument
sequence. Both length witnesses are its domain, hence equal. At every
key the two FolRewriteArgsDef witnesses read the same input term by
functionality. Their prior rows have sort 0 and depth h. The preceding
argument gives equal output terms at this key. The output sequences have
exactly this domain, so the graph argument gives equality even at arity
zero. No common traversal order is used.

Each case contradicts the chosen discrepancy. Finally k is in N and l
in M by their successor clauses. The required last reads have common
sort, depth and input, so their outputs agree. The conclusion mentions
none of the local history witnesses.

## Discharging the leaf condition

1. **Shift.** Compare two [FolShiftDef](../fol/binding.miz#L141-L163)
   witnesses with the same S, context, ambient depth, amount n, sort
   and input. Retain each output-depth and formation witness separately.
   For a common key (h,z) specialize each universal leaf clause at its
   own read. FolShiftLeafDef fixes Free unchanged. For Bound the index
   a is common by cancellation. If a is in h both keep z. Otherwise
   both give Bound of an endpoint of addition of n to a. The read
   argument above identifies the endpoints. Thus rebuild agreement
   applies at local depth 0, giving equal shift outputs.
2. **Substitution.** Expand both [FolSubstDef](../fol/binding.miz#L190-L200)
   hypotheses of BindingSubstUnique. Each has the same
   [substitution contract](../fol/binding.miz#L168-L176), input formation
   at G,d, output formation at H,d and its own leaf graph, rebuild,
   universal leaf law and all-object row shape. The contract supplies
   signature, contexts G,H,A, natural d, the graph R on A, formation of
   every image at H,d and retention in H of IDs in G outside A.
   For reads at (h,z), [FolSubstLeafDef](../fol/binding.miz#L178-L188)
   keeps Bound unchanged. Free has the same ID a on both sides. Outside
   A each value is z. Inside A open the two image witnesses. Functionality
   of R at a identifies them with a single r. For each output w the
   remaining call is `fol_shift(S, H, d, h, fol_zero, r, w)`.
   Here h is the shift **amount** and the shift rebuild starts at 0.
   Step 1 identifies the outputs without substituting inside r.
   This discharges the second leaf condition. Apply rebuild agreement
   at (s,0,t) to get u = v. Close both existential scopes, discharge the
   conjunction and generalize the original binders in reverse order.

## The two instances

Expand [TplInstanceDef](template_instances.miz#L35-L46) under the same
S,V,D for both hypotheses. Keep [TplSchemaDef](template_instances.miz#L23-L31)
intact, including the [typed vector](specificity.miz#L51-L58) and both
formula guards at depth zero. Ambient formation at d comes independently
from the substitution calls. Pair the remaining conjuncts by field.
The following are the two specializations of the argument just derived.

```text
fol_subst(S, D.parameter_count, H, d, D.parameter_count, R, fol_one, D.constraint_formula, c) &
fol_subst(S, D.parameter_count, H, d, D.parameter_count, R, fol_one, D.constraint_formula, e) holds c = e
```

```text
fol_subst(S, D.parameter_count, H, d, D.parameter_count, R, fol_one, D.body_formula, p) &
fol_subst(S, D.parameter_count, H, d, D.parameter_count, R, fol_one, D.body_formula, q) holds p = q
```

In each pair use the same S witness, the set-valued count for both G
and A, and the indicated set-valued formula for t. Neither V nor D is
an extra argument to substitution. Conjoin the two equalities in order,
discharge the two calls and generalize q,e,p,c,R,d,H,D,V,S. This closes
the hand argument for TplInstanceUnique without importing an open theorem.

Under the same hypotheses, take the two target formation conjuncts from
the **first** instance's substitutions. Pair each with the corresponding
equality above and introduce [FolAlphaDef](../fol/binding.miz#L17-L22)
under S. The resulting consequence is

```text
fol_alpha(S, H, d, fol_one, c, e) & fol_alpha(S, H, d, fol_one, p, q)
```

This uses H and the actual ambient depth d. It neither changes a free ID
nor requires a prior alpha-equivalence theorem.

[scope]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/18.templates.md#L363-L410
[use]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/18.templates.md#L954-L968
[pred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L442
