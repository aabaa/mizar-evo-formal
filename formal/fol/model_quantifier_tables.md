# Quantifier tables from one child truth set

Unsigned author comparison for [#39 B](https://github.com/aabaa/mizar-evo-formal/issues/39#issuecomment-8088421850),
2026-12-26 UTC. FOL-03/v1 over FOL-01/v1 and LIB-01/v1 at #255,
parent `cc2b513dd80d7fff6c0f71c4fa5288c3fddb7ac6`, tree
`a81d93cca80c6254abef846b447ba40ec59ce27a`. The [language references
and predicate-parentheses caveat](semantics.md#authority-and-assumptions)
apply at unchanged Formal pin `22d63fd0673b9b00e589ef4c363f67ca350277ec`.
The pin was not run.

**The comparison Kernel checked 12 new theorems.** Given the exact parent
carrier C and a child formula table V, the [two separations](model_quantifier_tables.miz#L4-L36)
construct both truth sets without consulting a semantic history. The seven
new definitions are private. Original definitions and targets are unchanged.

## Direct construction

Use `eval_space(D,G,d,C)` from [#255](model_carrier.md). C contains exactly
the pairs (g,b) satisfying [the environment guard](semantics.miz#L54-L65).
For a child at successor depth e use V of sort `fol_one` there. The cuts
work for arbitrary V, so no proof of its origin, size bound, child carrier
or successor witness is required to form them. Neither D nor any
table needs to be finite.

Write Hit(v) for the existence of **one** c with
`fol_push(D,d,b,v,c)` and `fol_pair(g,c) in V`. The assignment g stays
fixed. [FolPushDef](semantics.miz#L67-L76) already entails v in D.

| Parent set | Membership of (g,b), for every g and b |
| --- | --- |
| A = `quant_all_table(D,d,C,V)` | Valid environment and Hit(v) for every set v in D |
| X = `quant_ex_table(D,d,C,V)` | Valid environment and Hit(v) for some set v |

* [276–279](model_quantifier_tables.miz#L38-L139) prove the two pair
  lookups, construct A and X together, prove both [formula-table shapes](semantics.miz#L81-L94)
  for all objects, and recover the exact guard. The witness equalities
  fix the same sets at every lookup.
* [280–281](model_quantifier_tables.miz#L141-L259) give a read in
  `fol_two` and uniqueness among **all** reads of each table at every pair.
  One means membership and zero means absence. On C the one and zero
  tests are respectively the matrix and its negation. Outside C both
  tables read zero by 279 and 280. Such a read supplies no valid environment.
* [282–283](model_quantifier_tables.miz#L261-L395) compare any candidate
  push with the canonical stack, then construct a push for each v in D
  at a valid environment and `fol_successor(d,e)`. The very same c gives
  a valid child environment (g,c), a one read of V iff Hit(v), and a
  zero read iff Hit(v) fails. This uses [ModelStackPush](model_push.miz#L1962),
  [ModelPushLength](model_push.miz#L2049) and [ModelPushCanonical](model_push.miz#L2120)
  at 263, 264 and 266. The [Boolean rules](model_table.miz#L52-L182)
  and [push existence and uniqueness](model_push.miz#L2186) also check in
  this entry at 228–231 and 267.

**Empty domain, informal consequence.** For D empty the universal
condition is vacuous and no push can witness the existential. Thus A = C
and X is empty, even if C is empty too. At any valid parent the bits
are one and zero respectively. [Interpretations](semantics.miz#L42-L51)
exclude this domain. A separate empty-domain theorem and complement
duality were not checked successfully.

## What an earlier row must supply

The [original matrices](semantics.miz#L153-L159) search *all* matching
strict priors. For the chosen p and successor e,
[quant_source](model_quantifier_tables.miz#L473-L480) requires a j in i
with that formula judgement in E and V stored there in H. At every
actual push from b, **every** matching k in i and table T at k must agree
with V on membership of (g,c). This permits different tables elsewhere.
No functionality of H is presumed.

[285](model_quantifier_tables.miz#L397-L471) eliminates an arbitrary
prior witness and uses the selected row for the converse. [287–289](model_quantifier_tables.miz#L482-L707)
transfer that equivalence through the same c and v to both complete
matrices with p and e fixed. For instance, if V omits a pushed key and
another matching earlier table contains it, the prior one search succeeds
there. Using V alone would lose that witness.

This proves the conditional matrix correspondence. Identifying the
whole [#247](https://github.com/aabaa/mizar-evo-formal/pull/247)
`eval_extension` still requires constructor inversion and exclusion of
the other disjuncts, and establishing coverage and agreement from actual
earlier steps. The [subset cover](model_carrier.md) is still conditional.
History construction, agreement across derivations, typed lifting,
[ModelTraceExists, ModelValueExistsUnique](semantics_lemmas.miz#L12-L28)
and both [typed quantifier equations](semantics_lemmas.miz#L77-L91)
remain open. No original target closed. No semantic or pilot execution,
R generation, P ⇒ R validation, pin, Kernel, TCB, axiom, typing,
admission or HOLD change. Independent audit remains with the parent.

## Reproducing 16-local-bits

Start with the [#255 attempt 21 package](model_carrier.md#reproduction-of-attempt-21),
retaining Cargo.toml, Cargo.lock, empty src/lib.rs and the complete linked
syntax, integers and collections sources. Replace its entry with
`src/foundation/model_quantifier_tables.miz`. Use the following inclusive
ranges with final LF and a single blank line between ranges.

| Source | Lines | Entry lines |
| --- | --- | --- |
| Assembled #255 entry | 1–4682 | 1–4682 |
| model_table.miz | 52–182 | 4684–4814 |
| model_push.miz | 735–1362 | 4816–5443 |
| model_push.miz | 1382–2239 | 5445–6302 |
| model_formula_agreement.miz | 313–318 | 6304–6309 |
| model_formula_agreement.miz | 419–424 | 6311–6316 |
| model_formula_agreement.miz | 493–499 | 6318–6324 |
| model_quantifier_tables.miz | 1–707 | 6326–7032 |

Byte comparison with semantics.miz gives 8–13 at 1857–1862, 54–65 at
1864–1875, 67–76 at 4089–4098, 78–103 at 4025–4050, 105–111 at
4052–4058 and 113–120 at 4060–4067. Lines 138–159 occur at 4108–4129
after the existing D and P field substitutions. The three excerpts from
model_formula_agreement.miz supply only the matrices with p and e fixed.

| Input | SHA-256 |
| --- | --- |
| #255 entry | `d03b5014383280f4bcfa4c398f74601c404e801e8922280c20563607629f2f85` |
| Through blank line 6325 | `ea8971f7f26f2a223cf59281388c233d14c38f747247b2e45540a078255502df` |
| New suffix | `96d9419e8cac73d0705f9a113c1b2874c946482a43e9eead8adffa601b7efec4` |
| Entry, 227135 bytes | `c4b71999104027650c150b172c9b632a24df8579edf380e8ca4eebe18e584329` |
| Existing imported probe | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |
| Raw stdout | `3d08b256e585d45a630a098771e7b27f36b13243960bd8c2d41b3db1b42442f4` |

From the scratch package with PROBE pointing to the existing binary at
[comparison 6a41df21970ca98c7549e5c134069dd03f91e567](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)

```sh
env -i HOME="$HOME" PATH="$HOME/.cargo/bin:/usr/bin:/bin" LC_ALL=C TZ=UTC \
  CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 4 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$PROBE" foundation.model_quantifier_tables indexed < /dev/null
```

16 ran 12:59:05.417418–12:59:09.730824 UTC, loaded and collected 290,
Kernel schema 1, 99 block step records, release registration views 0,
empty stderr, exit 0. The proofs are local to this assembled entry with
linked dependencies. No standalone suffix check, typed semantics import,
prior package replay, proof artifact reuse or rebuild.

## Attempts and controls

The unsigned author bundle beside the repository in `../evidence/` includes the 21 distinct
packages, maps, argv, environment, UTC, resources, exits, raw streams,
control diffs, before and after hashes, index and SHA-256 manifest.
Passes 01, 03, 04, 07, 11–14 and 16 overlap. Only 16 is counted.

* 02 stopped at `subset.source.unsupported_or_inconsistent` before
  03 gave explicit table witnesses. Empty-domain attempts 05–06 stopped
  at intake. Complement attempts 08–09 reached `kernel.theorem.unproved`
  and intake respectively. Both branches stopped.
* 10 was unproved before 11 split the child assignment and read cases.
  15 was unproved with all four guarded bits together. 16 separates
  the on-carrier bits from the unrestricted lookup and Boolean laws.
* Five single edits of 16 each collected 290, exited 1 and returned
  `kernel.theorem.unproved`. The probe gives no failing line or countermodel.

| Input | Edit | Mathematical boundary |
| --- | --- | --- |
| 17 | Read V at b instead of c | V contains only the pushed key. |
| 18 | Drop the universal environment guard | An invalid pair passes a vacuous matrix. |
| 19 | Test ALL in the EX lookup | Exactly one of two pushed keys is present. |
| 20 | Check agreement only at j | A different matching row supplies a missing one. |
| 21 | Reverse the zero reading of EX | A valid pair has no true child. |
