# Application graphs and strict term priors

Unsigned author comparison for [#39 B](https://github.com/aabaa/mizar-evo-formal/issues/39),
2026-12-26 UTC. FOL-03/v1 over FOL-01/v1 and LIB-01/v1, Formal Draft #262
`3f6049c38bcc1c53996f08cbd461dde7bcb62a5f`, tree
`1f6478bd0decc1f911c3985dd4f7c55db490ab65`. The [independent semantics,
grammar references and predicate-parentheses caveat](semantics.md#authority-and-assumptions)
apply at unchanged pin `22d63fd0673b9b00e589ef4c363f67ca350277ec`.
The pin was not run.

**The comparison Kernel checked 20 new theorems in case 49.**
[ModelGeneratedPrior](model_term_tables.miz#L1216) (328) constructs two
sets and obtains an actual function output in D and a strict term prior
in the extended history. No output value, current table or graph of tuples
is supplied to 328. [ModelCompositionGraph](model_term_tables.miz#L416)
(311) proves exact domain, totality and functionality for the second set
given a graph of valid tuples. The proof that the first set meets that
premise globally and the combined sort-zero semantic table proof remain open.

## The two witnesses

Use the following notation for the [actual set expressions](model_term_tables.miz#L1111).
Here C is supplied, T interprets a function of arity n, and R selects
an earlier term row for each argument position. Write x for fol_pair(g,b).

```text
r(g,b) = model_arguments(D,R,H,i,g,b,n)
Q      = term_inputs(C,D,R,H,i,n,T)
V      = term_composition(C,D,Q,T)
J      = pilot_push(H,i,V)
```

Q and V are fixed before g and b vary. The following are separate
checked results. Indices are zero based.

* [321, 324–326](model_term_tables.miz#L1075) use the first projection
  of **T**. Every D-tuple of length n belongs to model_keys(T) because
  ModelFunctionRead (101) supplies an output. Q separates pairs in
  C × model_keys(T). At x in C, if r(g,b) is a D-tuple of length n,
  Q stores it and every Q lookup there equals it. This bound needs no
  enumeration of D and no prior semantic table for the parent.
* [306–309, 311](model_term_tables.miz#L201) separate V in C × D.
  At arbitrary x,v the lookup holds iff x is in C, v is in D and
  some r has Q(x) = r and T(r) = v. For Q a graph on C, a supplied Q
  lookup identifies the intermediate tuple on every such path.
  Totality at x uses one valid Q row and the function table. Uniqueness
  uses Q functionality and T functionality. In 311,
  [term_tuple_graph](model_term_tables.miz#L408) requires an exact
  graph Q on C with all values D-tuples of length n. Together with
  fol_function_table(D,n,T) this gives **fol_graph(V,C)**, including
  the exclusion of junk objects.
* [302](model_term_tables.miz#L70) proves model_term_shape for the
  **entire grid** C × D under [eval_space](model_evaluation.miz#L46-L57).
  Every member has the nested pair shape with a valid assignment and
  stack and a value in D. [313](model_term_tables.miz#L568) inverts
  a sort-zero read of V given fol_graph(Q,C) and Q(x) = r. It derives
  x in C, v in D and T(r) = v. Neither theorem assumes the target
  semantic table.
* [312](model_term_tables.miz#L507) uses i and V as the actual witnesses
  of [FolSemanticPriorDef](semantics.miz#L105-L111) in J at pilot_succ(i).
  [328](model_term_tables.miz#L1206) supplies both the Q row and v.
  Its precise premises are the term judgement at i in E, x in C,
  x = fol_pair(g,b), r = r(g,b), fol_tuple(D,n,r) and
  fol_function_table(D,n,T). It makes no assertion about the syntax
  of t, the choice of R, or a global graph law. The judgement can be
  instantiated with fol_app(f,a). It does not exclude older matching rows.

### Selection, clause and append

[315](model_term_tables.miz#L694) takes
R = model_indices(E,i,d,a,n). Require [earlier storage](model_environments.miz#L399-L417),
a valid environment, [syntax children](model_environments.miz#L299-L303),
t = fol_app(f,a), U(f) = T, a graph Q on C storing r(g,b) at x, and
a sort-zero read of V. It obtains the original fol_semantic_args at i
in H by [ModelConstructArguments](model_environments.miz#L1179) (142),
recovers the interpretation output and its D bound, and proves
[model_term_test](model_induction.miz#L170-L180) **in J**.
[314](model_term_tables.miz#L636) transfers the actual arguments through
the push via ModelArgsTransfer (280), then takes f,a,n,r,T in the
application disjunct. This proves the projected clause in the required
direction. It does not eliminate competing constructors.

**Informal assembly.** With exact C and a valid environment, x belongs
to C. Under the coverage assumptions of 315, 142 gives the tuple
premise of 326 and 328 for the least indices. Thus each key gets the
specified input and output. For global graph formation one must open
every key of C, collect these reads into term_tuple_graph for Q and
apply 311. The shape of V follows mathematically by restriction of 302.
Packaging these steps into [FolSemanticTableDef](semantics.miz#L81-L94)
was unsuccessful. For H of length i, instantiate the already checked
[ModelNextHistory](model_constructor.miz#L50) (286) with V. This gives
lib_append, the successor length, the write and preservation of strict
priors and arguments through cut i. The specialization together with
the graph result was not checked as a single theorem. 312 and 328
establish the actual prior directly. No preservation of all semantic
steps or finite trace induction follows.

## Independent choices

* [317](model_term_tables.miz#L761) takes two graphs on exact C whose
  rows satisfy the original argument predicates for a common list a
  and n in independent histories. For any common x in C, Q(x) = r
  and the other graph's lookup s give **r = s**. It opens x and uses
  only [strict inputs](model_induction.miz#L106-L114) and
  ModelSemanticArgsAgreement (190). It assumes no agreement of the
  selected rows at i,k.
* [318](model_term_tables.miz#L863) takes the actual left application
  judgement, graph U on A, independent U(f) = T and U(f) = W,
  fol_function_table(D,n,T), W(r) = w and the graph Q with Q(x) = r
  at x in C. It proves w in D, the strict prior in J and **every**
  sort-zero read of V there equals w. PlanGraphLookup (185) identifies
  T and W. This theorem uses the same r. Applying 317 first to a
  competitor's s is an informal inference. The combined comparison,
  graph equality, independent constructor decoding and the general
  row rule remain open.
* [300](model_term_tables.miz#L4) and [320](model_term_tables.miz#L979)
  use a total single-valued source lookup with an in-domain witness.
  For each candidate require the exact equivalence between storing v at
  (g,b) and v in D with that source lookup. Two independent candidates
  then have a common actual in-domain source value and all their
  sort-zero reads at the pair agree. For a free variable use g at an ID
  in G, for a bound variable use b at an index in d. The [source
  laws](model_table.miz#L926-L1004) are separate earlier results.
  Constructing both variable tables and the combined variable clause
  remain open.
* [303](model_term_tables.miz#L137) compares a strict left formula row
  with one right prior w under strict formula value agreement. The
  selected key belongs to the left truth set iff w is one. Absence
  gives a zero prior. Derivation of [#257's](https://github.com/aabaa/mizar-evo-formal/blob/ef6bad2563b9f58a546d0c0dd0c8405b05c8f99c/formal/fol/model_quantifier_tables.miz#L397-L480)
  whole child agreement and the pushed transfer remain open.

The recorded theorem citation closure of the new proofs excludes 241–249.
No finite D assumption, new axiom, original definition change, typed
import check, Kernel, TCB or pin change. The suffix adds ten private
definitions. [ModelTraceExists and ModelValueExistsUnique](semantics_lemmas.miz#L12-L28)
remain open, including unconditional carrier formation, all-environment
coverage, case isolation and lifting to typed interpretations. No semantic
or pilot execution, production check, R generation or P ⇒ R validation.
Independent audit remains with the parent.

## Reproduction

Use the [#262 case 50 package](model_constructor.md#reproduction-of-case-50)
with the same manifest, lock, empty lib.rs and complete linked fol.syntax.
Append the two indicated spans to src/fol/model_induction.miz with one
empty line between spans and the final LF retained.

| Input | Inclusive lines | Entry lines | SHA-256 of span |
| --- | --- | --- | --- |
| #262 assembled entry | 1–7165 | 1–7165 | `5850e69b23c239dec531c30cf94c0b9f4cd53910877774b3e6af84ebad08f8b9` |
| [model_table.miz](model_table.miz#L494-L498) | 494–498 | 7167–7171 | `be56828f50607325175dfff69c5bffc4c0bfc12917f83e65578a77654e26b891` |
| [model_term_tables.miz](model_term_tables.miz) | 1–1291 | 7173–8463 | `b25e93146cbdd1885af0aada8de011106c640e754f739eaabc048327fe9c5873` |

Case 49 used [comparison 6a41df21970ca98c7549e5c134069dd03f91e567](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567),
fixed dev3 imported binary SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.

```sh
env -i HOME="$HOME" PATH="$HOME/.cargo/bin:/usr/bin:/bin" \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 7 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$PROBE" fol.model_induction indexed </dev/null
```

15:15:59.372642–15:16:06.252872 UTC, exit 0, user 6.789596 s,
system 0.101074 s. Collected 329, Kernel schema 1, 124 block records,
zero registration views and empty stderr. Syntax occupies 0–59.
The remaining items were checked locally in the assembled entry.
No standalone replay or rebuild. Entry 305911 bytes, SHA-256
`34060769440cf08771a87e9cfb67b697f7e437eb19b9d02136ae5ae0d84b7c7c`,
stdout `6aab3246b47b653ac36384f9cd703b897757259bc641f590e0f1a455e8a7a5c3`.

## Attempts and controls

The unsigned evidence has 55 distinct inputs. The 17 passes overlap.
Only 49 is counted. Intake means `subset.source.unsupported_or_inconsistent`.
The other refusals returned `kernel.theorem.unproved`. Neither diagnostic
gives a failing proof line or a countermodel.

| Cases | Outcome |
| --- | --- |
| 01–05 | Source transfer and grid passed in 02 and 05. The cut did not close. |
| 06–14 | Direct application and variable constructions stopped at intake. Child image passed in 10. Duplicate and pushed comparisons stopped at intake. |
| 15–23 | Composition and paths passed in 15, totality in 18, functionality in 20, graph in 21. 16 and 19 stopped at intake. 17 and both full semantic table attempts were unproved. |
| 24–30 | Combined append unproved then intake. Prior passed in 26. Inversion stopped at intake then passed in 28. Extended clause and selection passed in 29–30. |
| 31–39 | Direct two-read comparison unproved. Input tuple equality passed in 33. Whole graph equality unproved. Transport passed in 37 after 36. Combined comparison unproved. |
| 40–51 | Common source passed in 41 after 40. Combined variable clause unproved. Key bound and exact input passed in 44–45. Tuple packaging stopped at intake then unproved. Generated prior passed in 49 after 48. Direct least-selection assembly unproved in 50–51. |
| 52–55 | The first three controls collected 329 and were unproved. They read T at x instead of r, bounded tuples by T instead of its keys, or wrote Q instead of V. Changing only the second source key in the statement of 320 left a mismatched assumption and stopped at intake. |
