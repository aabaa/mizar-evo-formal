# Evaluating a nullary application over all environments

[Formal #39 B](https://github.com/aabaa/mizar-evo-formal/issues/39), FOL-03/v1.
Unsigned author comparison for independent root audit. The
[proof suffix](model_application_table.miz) constructs the evaluation graph
for `fol_app(f, fol_zero)`. **The comparison Kernel checked the object shape
and all-environment totality and single-valuedness separately for the same
graph.** The combined conclusion spelling `fol_semantic_table` remains
mechanically unproved. The exact sort-zero read equivalence and the
application clause with projected fields both checked.

## Inputs and construction

Use the [independent semantics](semantics.md#authority-and-assumptions).
Write D for M.domain, U for M.function_values, F for S.functions and A for
S.function_arities. D can be any nonempty set of sets, including an infinite
one. The proof uses only the following parts of the model and declaration.

* U is a graph on F, f belongs to F and A reads zero at f.
* For every h, n, T, if A reads n at h and U reads T at h, then
  `fol_function_table(D,n,T)`. [NullaryFields](model_application_table.miz#L589-L633)
  specializes [the function rule](semantics.miz#L41-L52) to f. No output
  or table lookup is supplied to the constructor.
* Supply a set C such that for **every object** z, z belongs to C iff
  there are sets g,b with z = fol_pair(g,b) and
  [fol_environment(D,G,d,g,b)](semantics.miz#L54-L65). The auxiliary Q
  theorem explicitly takes `fol_set_members(C)`. This follows by hand
  from each member being a set-coded pair. The V theorems use exact C
  directly. No enumeration, environment witness or separate product
  cover is required for V. Construction of C remains external.

Write 0 for fol_zero, x for fol_pair(g,b) and R(k) = v for fol_value(R,k,v).
These are mathematical abbreviations. The two products use the existing
`lib_grid` with Kuratowski codes. It bounds both coordinates of each cell.

```text
Q = C × {0}
V = { (x,v) in C × D | there exists T with U(f) = T and T(0) = v }
```

[PR #319](https://github.com/aabaa/mizar-evo-formal/pull/319) constructs
a possible interpretation table T on empty tuples. Here the model supplies
U, and the argument is always the empty tuple. T can be any table meeting
the rule. V is indexed by environments. Its [definition](model_application_table.miz#L70-L82)
uses the empty tuple directly, so Q is constructed independently and never
assumed. The [#265](https://github.com/aabaa/mizar-evo-formal/pull/265)
general composition theorem would need a certified input graph.

## What checked in case 64

The 12 new theorems use five new private definitions. Index numbers refer
to the assembled entry. No original definition or target changed.

| Indices | Result |
| --- | --- |
| 213–214, 218 | [NullaryCell and NullaryGraph](model_application_table.miz#L4-L68) give exact lookup and a graph on C for any singleton range. [NullaryWitness](model_application_table.miz#L90-L136) constructs Q and proves the original semantic arguments at every pair in C for arbitrary E,H,i. Syntax list, length and tuple are all 0. No earlier row is needed. |
| 215–217, 219 | [NullaryLookup](model_application_table.miz#L84-L88) gives exact lookup for arbitrary keys. [NullaryRows](model_application_table.miz#L138-L169) bounds V by the full grid and uses ModelTermGrid to exclude junk objects and out-of-domain results. |
| 220 | [NullaryClause](model_application_table.miz#L171-L239) takes any sort-zero table read and t = fol_app(f,0). It derives v in D and witnesses [the third disjunct](semantics.miz#L122-L131) with f,0,0,0,T. The same T occurs in both reads. The clause body matches after replacing M.domain by D and M.function_values by U. |
| 221–224 | [NullaryPathRead](model_application_table.miz#L241-L291) identifies any competing table by graph functionality. [NullaryAt](model_application_table.miz#L293-L363) applies ModelFunctionRead and ModelSourceRead. [NullaryAll](model_application_table.miz#L365-L453) obtains T by totality of U and proves existence and single-valuedness at every valid environment. |
| 225 | [NullaryTableValue](model_application_table.miz#L455-L501) proves for arbitrary g,b,v that the original [sort-zero read](semantics.miz#L96-L103) holds iff the environment is valid, v belongs to D and some T satisfies both model reads above. |
| 226–227 | [NullaryCommon](model_application_table.miz#L503-L587) additionally takes one valid g,b. It obtains a single v in D with the model path and a table read at **every** valid environment. This extra premise is confined to the common witness result. |
| 228–229 | [NullaryFields](model_application_table.miz#L589-L633) derives the local symbol premise from the full projected function rule and declaration. |

**Assembly by hand.** Fix V to the displayed separation. Eliminate the equality
in 219 to obtain its shape. For the very same V, expand `model_term_reads`
in 224 and then `model_read`. This gives exactly the two quantified
conjuncts of [FolSemanticTableDef](semantics.miz#L81-L94). Reflexivity
of 0 supplies the sort equality, hence the left disjunct. A source comparison
also matched that disjunct after expansion and whitespace removal. The
comparison is textual. Cases 49 and 51 failed to check the combined proof,
and 54–55 failed on the separate introduction rule. No failing leaf was
reported.

The typed interpretation bridge, history construction and agreement across
derivations remain open. No [ModelTraceExists or ModelValueExistsUnique](semantics_lemmas.miz#L12-L28)
credit, general application, model existence or upstream acceptance follows.
No semantic or pilot execution, normal-return check, R generation or P ⇒ R
validation was performed. No pin, axiom, Kernel, TCB or release change.

## Reproducing the comparison

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. [Specification pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, especially §§9.1, 10.3,
13–14 and 16.1. The parenthesized predicate extension remains outside
the pinned grammar. The pin was not run. Supplied comparator provenance
comes from the prior reports. Neither binary was rebuilt.

Use the saved edition 2026 #319 case 11 package, keeping its manifest,
lock, empty lib.rs, syntax, binding, integers and collections. In
src/fol/binding_finite_leaves.miz concatenate the following byte slices
with one extra LF between successive slices and keep the final LF.
Lines are inclusive. The accepted entry and selected proofs are rechecked
locally in the assembled module with its linked imports. The suffix was
never checked standalone.

| Source | Lines in source order of assembly |
| --- | --- |
| #319 case 11 binding_finite_leaves.miz | 1–2603 |
| #265 case 49 model_induction.miz | 12–67, 82–88, 245–263, 266–285, 392–396, 543–659, 2182–2193, 3004–3008, 4818–4826, 7241–7307, 865–869, 7178–7239 |
| [New suffix](model_application_table.miz) | 1–633, entry lines 3001–3633 |

Run inside the scratch package with PROBE set to the absolute path of
the supplied [#254 comparator](https://github.com/aabaa/mizar-evo/pull/254)
at `8e2656332727cea9d1db689732bab06e8b6cd202`.

```sh
env -i HOME="$HOME" PATH="$HOME/.cargo/bin:/usr/bin:/bin" LC_ALL=C TZ=UTC \
  CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RUSTUP_AUTO_INSTALL=0 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 7 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$PROBE" fol.binding_finite_leaves indexed </dev/null
```

2026-12-26 21:16:57.243933–21:16:59.768188 UTC, exit 0, 230 collected,
Kernel schema 1, 47 block records, zero registration views, empty stderr.
The first 185 index rows match the supplied case 11. Items 185–212 are
dependencies. No reusable proof artifact was consumed or issued.

| Input or stream | SHA-256 |
| --- | --- |
| #319 entry | `217bfede087221c6df99be119810441fceac5a3baab9708fe2f8971db6fb1fbe` |
| #265 entry | `34060769440cf08771a87e9cfb67b697f7e437eb19b9d02136ae5ae0d84b7c7c` |
| imported319 | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| Suffix | `0fe0f5c7bad0bad44d9c93c7e81a69a40f2ef8f8753a1b50227e8cb02aad5403` |
| Assembled entry | `e75101cff6db2fd49d4a639004d62c1a6088502a17d610f25d8f22868d8f02af` |
| Stdout | `5bfefdb2332d61b6ce485cca2972135ace1b2a30b3734701262ffc91300810ba` |

## Stops and invalid inputs

The unsigned job evidence contains 37 distinct inputs, full packages,
suffixes, spans, UTC invocations, streams, checksums and control diffs.
The ten passes overlap. Only 64 counts above. Intake means
`subset.source.unsupported_or_inconsistent`. Unproved means
`kernel.theorem.unproved`. Both returned exit 1.

* Through 30 the full #265 prefix plus BridgeEmpty used
  [6a41df21970ca98c7549e5c134069dd03f91e567](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567),
  imported265 SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
  The singleton graph checked in 12 after 07 was unproved. Key,
  tuple, inclusion, selector and read attempts 09, 11, 13, 15, 16,
  22, 24, 25 and 30 stopped at intake. The singleton semantic table
  attempts 19 and 21 were unproved.
* The direct model separation in 34 used imported319 on the longer
  #265 package and was unproved. From 36 the base package was #319.
  36 and 63 stopped at intake. 39–41 checked the argument graph, shape
  and clause. Source transfer 43 and the combined symbol proof 47
  were unproved. 45, 46 and 48 checked the corresponding split steps.
  The combined table and introduction stops are recorded above.
  53, 57 and 64 checked the read equivalence, uniform output and fields.

Controls 58–62 each changed 57 and collected 228. Control 65 changed
64 and collected 230. All six were unproved. The following independent
hand cases explain the intended refusals. Take D = {1}, empty context
and depth zero, f a function symbol, U(f) = T and T(0) = 1 with just
these rows. The empty assignment and stack give a valid key.

| Case | Invalid change and reason |
| --- | --- |
| 58 | Drop the carrier guard from 217. With C empty the path exists but V is empty. |
| 59 | Read T at one in 215. T has no such row. |
| 60 | Drop f ∈ F in 223. Empty F and U with A(f) = 0 satisfy the remaining local premises but give no result. |
| 61 | Demand one from Q in 218. Its only result at a valid key is zero. |
| 62 | Use formula sort in 225. Absence at an invalid pair gives a formula zero while the environment guard fails. |
| 65 | Read U at n in 228. With f distinct from zero, A(f) = 0 and U(f) empty, the changed rule is vacuous and the table lacks its required row. |
