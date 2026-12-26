# Extending the three coercion tables

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · SRC-05/v1 ·
unsigned author comparison · 2026-12-26 UTC

**STOP at the split between old and new edges.** The comparison checked
[CoeGrowTable](coercion_extension.miz#L14-L176) for an arbitrary bounded
table. The proof constructs the output graph, identifies its new read
and preserves **every** old read. Both attempts at the next lemma,
`CoeEdgeCut`, returned `kernel.theorem.unproved`. The complete path
extension below is an informal argument. No typed original closed.

## Checked construction

Use the exact [#270](https://github.com/aabaa/mizar-evo-formal/pull/270)
field projection. A table D is a [graph on n](../fol/syntax.miz#L213-L229)
whose every value is a subset of B. Its read D[i] collects the elements
of B in every stored value at i. Only use this notation at an occupied key.

Given that table, [successor](../fol/syntax.miz#L206-L211) m of n and
v ⊆ B, the witness is [pilot_push(D,n,v)](../../tests/parsing/subsettrans/singleton.miz#L502-L715),
the old graph with the pair (n,v) adjoined. The sole new private predicate
[coe_growth](coercion_extension.miz#L5-L10) packages the table on m, its
read v at n and agreement of reads at all i ∈ n.

* PilotPush supplies a sequence on m and the fresh row. For the bound,
  split membership of an arbitrary pair in the union. The old branch
  uses the original table bound. The other branch transports membership
  in the singleton of the new pair code to recover both coordinates.
* For each old key, totality supplies x. The old pair is still present.
  CoeTableAt identifies both reads with this same x, using the respective
  graph and bound. The guard x ∈ {i,x} follows from pairing. At n the
  same read lemma gives v. No output table, read equality or open
  append theorem is assumed.

## Path construction by hand

Write S for ordinal successor in this section. Start with #270's
`coe_path(p,q,X,B,P,C,T,k,n)`, so n = S(k). Take the **actual last
reads** r = P[k], H = C[k], t = T[k]. For proposed target fields s,K,u
bounded by B, put m = S(n) and form

```text
P' = pilot_push(P,n,s)    C' = pilot_push(C,n,K)    T' = pilot_push(T,n,u)
```

Then `coe_path(p,q,X,B,P',C',T',n,m)` holds exactly when
`coe_implicit_fields(p,q,r,H,s,K,X,t,u)` holds. In particular the
length grows from k to n edges, the old endpoint remains at k and the
new endpoint at n reads (s,K,u). This statement concerns construction,
whereas CoeFinitePath and CoePathGuards reason from an existing path.

For the argument, [PilotMakeSuccessor](../../tests/parsing/subsettrans/singleton.miz#L329-L501)
supplies m since n is natural. Apply CoeGrowTable three times with that
same m. The missing mechanical step is the following implication.

```text
S(k) = n, S(n) = m, j ∈ n, h ∈ m, S(j) = h
    imply (j ∈ k and h ∈ n) or (j = k and h = n).
```

Indeed j = k gives h = n by extensionality. Otherwise j ∈ k, so j ⊆ k
by transitivity. Hence k ∉ j and k ≠ j since k ∉ k. Thus k ∉ h,
ruling out h = n since k ∈ n. Now h ∈ m gives h ∈ n. In the old case
all six reads of the two positions are unchanged, so the old adjacent
link suffices. In the last case the proposed step is exactly the link
on the new tables. Conversely k ∈ n and n ∈ m force that particular
link in any such extended path, recovering the test. This covers k = 0
without requiring a link from the initial row to itself.

### Correspondence and limits

Under [the pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, §§19.2–19.3.1 and 13.8.7,
retain [the exclusions and §19.3.2 ambiguity](elaboration.md#authority-and-exclusions).
[coercions.miz](coercions.miz) defines only implicit, qua and use.
The graphs are mathematical data. There is no source path rule.

Fix the same signature, vocabulary, active conditional database and
context throughout. Supply the actual well-formed types at all positions,
including precisely the previous target U as the next source. At k and n
supply [decompositions](types.miz#L104-L112) U = typ_type(r,A) and
V' = typ_type(s,D), and exactly their unique successful
[spc_closure](specificity.miz#L8-L28) results H,K. These use the signed
requirements on Free(0), no extra antecedent and the
[conflict-free fixed point](registrations.miz#L218-L238). Supply p,q as
the vocabulary's set and object symbols, and membership in X equivalent
to term formation at depth zero on the terms considered.

With those conditions, the two existentials of [SpcLeDef](specificity.miz#L30-L41)
give r = s or (r = p and s = q), and K ⊆ H. This uses unique pair
coordinates and unique closures. Conversely the supplied witnesses
establish both existentials from those tests. Adding t ∈ X and u = t
recovers precisely the [implicit test](coercions.miz#L9-L14).
A `coe_qua` step also needs r = s. The `coe_use` predicate requires known-type
evidence. The graphs cannot recover A or identify U from (r,H) alone.
No typed lifting, closure existence or authentication, guard soundness,
structure conversion, [CoeCannotNarrow or CoeIdentity](elaboration_lemmas.miz#L60-L66)
was proved here.

### Hand controls

* Starting at k = 0 with a single row (p,{a},t), t ∈ X, append
  (q,∅,t) with p ≠ q and a covering B. The only edge is 0 to 1.
  This passes implicit widening and fails the same-radix qua test.
* For a same-radix path with closures {a}, ∅, an attempted next target
  {a} fails at k = 1. Using the initial closure would wrongly admit it.
  Changing the term also fails, even if the new term belongs to X.
* With B = ∅ and v = {a}, the pushed graph still stores v but its
  bounded read is empty. Omitting v ⊆ B invalidates the checked claim.

These are projected examples only. No comparator controls ran after STOP.

## Comparison and reproduction

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`. The supplied
[imported probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
matches the hash attributed in #277 to comparison revision
`8e2656332727cea9d1db689732bab06e8b6cd202`. Binary provenance is shared,
with no rebuild or processor adoption. The earlier #270 check used a
different binary. The present input rechecks the selected source spans.

Use the unchanged Cargo.toml, Cargo.lock, empty src/lib.rs and full
[fol.syntax](../fol/syntax.miz) from #302 case 02. The only entry is
src/source/coercion_extension.miz. Join the following inclusive LF spans
with **one extra LF between spans**. F is the 787-line coercion_fields.miz
from the supplied #270 candidate patch. P is [singleton.miz](../../tests/parsing/subsettrans/singleton.miz).

```text
F 3 | P 11–21 | P 292–715 | F 5–18 | F 26–30 | F 267–333 | F 468–520
| coercion_extension.miz 1–176 (case 02)
```

From each fresh package with the recorded environment and supplied binary
path, the driver invoked the following command.

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$binary" source.coercion_extension indexed </dev/null
```

Offline Cargo, one build job and one thread per library, GPU visibility
disabled. All four inputs loaded and collected. Times are UTC.

| Case | Start–end | Items | Exit | Observation |
| --- | --- | ---: | ---: | --- |
| 01 | 21:03:15.436–21:03:16.139 | 86 | 1 | Direct pair split and combined read argument unproved |
| 02 | 21:03:40.239–21:03:40.968 | 86 | 0 | Explicit singleton transport and separate read equations passed |
| 03 | 21:04:05.143–21:04:05.878 | 87 | 1 | Added CoeEdgeCut, unproved |
| 04 | 21:04:29.357–21:04:29.993 | 87 | 1 | Isolated ordinal premises, transported membership and aligned successor bases before extensionality, unproved again. STOP |

Case 02 returned Kernel schema 1, zero registration views and empty
stderr. Index 84 is the private predicate and 85 the new proof, citing
PilotPush (73) and CoeTableAt (81). The other runs returned only
`kernel.theorem.unproved` after collection. Cases 03 and 04 append to the
identical successful input. The diagnostic identifies no failing leaf
and establishes no counterexample or processor defect.

| Case 02 input | SHA-256 |
| --- | --- |
| imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| F | `07dea9c7324f46e63a19f6c49aa43b1aa914eb0e3206feb9a4abdca184cb7694` |
| fol.syntax | `1996bf06b367143de011eb81c755a9cf00e5f291ecf8d10bb52b6aeaf2884f2c` |
| Prefix through line 582 | `4235679c0fbd142cdaf5a133f00b526f8fa37e97147eb13eff0a90210a6a0aa2` |
| Delivered continuation | `9c14ac6109b25926e99dc36f76e4e75709f7788004a3199651b1450b9b7892bf` |
| Assembled entry | `47db8fb82b99c44037598942cbea44d64ab1e3175cfc081571cb0b602bd47cf0` |

The separate author evidence in `evidence/extension` preserves all four
packages, snapshots, mappings, hashes, commands, UTC intervals, exits and
original streams. Only assembled linked comparisons ran. No standalone
or official-pin check, pilot or semantic execution, R generation or
P ⇒ R validation. No existing definition, acceptance rule, pin, Kernel,
TCB, axiom or HOLD changed. Independent root audit and owner disposition
remain pending. #39 stays open.
