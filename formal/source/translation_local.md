# Local translation and source reads for old S0

Unsigned author comparison for [#39 R](https://github.com/aabaa/mizar-evo-formal/issues/39),
2026-12-26 UTC. Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`,
tree `e2266a27ea95aac77056e7513046e82547390684`. Case 39 checked
**16 new local proofs** in [the assembled fragment](translation_local.miz).
The strongest result is existence and whole-graph uniqueness for the
projected term clause on one resolved variable. Independent parent audit
is pending. All 19 [original targets](translation_lemmas.miz) stay open.

This uses [SRC-06/v1](translation.md#authority-and-fragment), SRC-01/v1.1,
SRC-02/v2 with E1, and FOL-01/03 at the unchanged
[specification pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, especially §§4.6, 13.10,
14.5.2, 14.7 and A.13–14. The predicate-parentheses caveat remains.
No equivalence to current language semantics, production resolution,
[proposed migration](../../docs/migration-assurance.md#source-and-judgment-changes)
or source parsing was tested. The owner supplied the offline scope.
Live issue state was not queried.

## What was checked

Indices below are zero-based in case 39. The 17 private predicates
factor existing conditions or package witnesses and row restrictions.
The only selector substitutions in [the term clauses](translation_local.miz#L473)
are N for I.nodes and id for I.source_id. Expanding tr_resolved and
tr_through in tr_local_term gives [TrTermClauseDef](translation.miz#L51-L59).
Expanding tr_read and tr_inside in tr_local_source gives
[TrSourceTermDef](meaning.miz#L49-L57). Both keep the two kind tests,
both existential alternatives and slot zero. This correspondence is by
inspection of the formulas. The typed originals were not imported.

* [157–158](translation_local.miz#L4) use graph functionality and pair
  injectivity. Two local IDs read at one key of R agree on **both**
  source and declaration occurrence. Two decodings of the same node in
  N agree on sort, kind and child graph. [161 and 165](translation_local.miz#L154)
  characterize env_kind and env_slot against any such node row. Their
  existential witnesses need not be the supplied decoding.
  [174](translation_local.miz#L560) proves that for a child sequence C
  with C[j] = c, env_slot(N,u,j,b) holds exactly when b = c.
* Assume fol_graph(R,U), R[u] = env_local_id(id,a), env_kind(N,u,src_var)
  and exclusion of env_kind(N,u,src_term_paren). Write S for the singleton
  of u and L for the singleton of pilot_code(u,fol_free(a)), using the
  accepted binding package's pair presentation.
  [167](translation_local.miz#L389) constructs finite S and fol_graph(L,S).
  At u, L stores t iff the variable resolution existential holds.
  [183](translation_local.miz#L951) proves the quantified resolution
  condition and **every** L read satisfies the full projected term clause
  with T = L. Construction does not need the exclusion.
  [182](translation_local.miz#L846) uses PlanGraphEquality for arbitrary
  competitors satisfying the resolution condition. [188](translation_local.miz#L1181)
  gets T = L directly from fol_graph(T,S) and the two-arm projected row
  condition on S. There is no supplied value for T. Exclusion is explicit
  here and in 186. Given a node row, 161 reduces exclusion to constructor
  inequality. The concrete tag inequality was not discharged.
* [173](translation_local.miz#L508) identifies the independent variable
  read existential exactly with g[a] = v. [185](translation_local.miz#L1032)
  needs a variable kind, the resolution row, fol_assignment(D,G,g)
  and a in G. It obtains w in D with g[a] = w satisfying the full
  projected source term clause for arbitrary H. No value or table is
  supplied. [186](translation_local.miz#L1100) uses the exclusive kind,
  functional R and a graph g on G with a in G and g[a] = w. For **every**
  v the source clause is equivalent to the sort-zero FolTableValueDef
  read at (g,0) of the singleton storing w there.
  [189](translation_local.miz#L1249) proves model_output and #265's
  term_source for that same cell given the graph, key, read and w in D.
  This is a one-assignment result. No finite D, global semantic table,
  storage in H, fol_eval or agreement across traces follows.
* [177](translation_local.miz#L616) constructs the equality alternative
  of [TrFormulaClauseDef](translation.miz#L66-L82) from a src_eq row
  in a node graph, C[0] = a, C[1] = b, T[a] = t and T[b] = v. It supplies
  both slots and the ordered code fol_eq(t,v). [178](translation_local.miz#L678)
  uses one functional prior T and fixed ordered a,b. Two tr_eq_row
  witnesses may independently choose both term codes and the output.
  All three agree. Correct child translations remain the caller's
  obligation. The result does not compare arbitrary T graphs or eliminate
  the other formula alternatives.
* [180](translation_local.miz#L772) characterizes the negation arm of
  [TrSourceTruthDef](meaning.miz#L64-L71) at a fixed slot witness.
  Given the slot, kind and a child row H[a] = V on a graph with a in
  its domain, the test holds iff (g,0) is absent from V. Functionality
  rules out an alternative child table returning a different bit.

The singleton domain does not assert that a valid S0 unit has only one
term. Full finite occurrence coverage, lexical selection, typing, exact
binder context, guarded closing, formula case separation and induction
remain open. In particular the row law of TrSourceMeaningDef only
requires stored term reads to satisfy the clause. The converse needs
table formation and totality. No typed TrTranslationExists/Unique or
TrTerm/FormulaMeaningPreserved proof, semantic or pilot execution, R
generation, production comparison or P ⇒ R validation occurred.
No original source, pin, TCB, axiom, Kernel, acceptance, HOLD or
qualification change. Stopped typed, binding and Template routes were
not run.

## Reproduction and custody

Use the exact #265 case 49 package, including Cargo.toml, Cargo.lock,
empty src/lib.rs and complete src/fol/syntax.miz. Replace only
src/fol/model_induction.miz by concatenation in this order, with no
inserted separators. Intervals are zero-based bytes, end exclusive.
The candidate is a suffix for this entry. Only fol.syntax is linked.
There is no standalone or typed source-package result.

| Input | Source intervals, in order | Destination |
| --- | --- | --- |
| #265 case 49 model_induction.miz | [0,2987), [8010,8445), [12732,12873), [18119,18352), [101874,106851), [106998,108349), [175733,176324), [259443,259777), [294113,297482) | [0,14418) |
| Closure run14-unique registration_closure.miz | [26535,27113) | [14418,14996) |
| Binding trial 24 binding_children.miz | [2363,10010), [16895,22767) | [14996,28515) |
| [Original syntax](syntax.miz) | [435,4589), [5242,5422), [9060,9238) | [28515,33027) |
| [Original environments](environments.miz) | [349,620), [715,893), [1059,1429) | [33027,33846) |
| [Original meaning](meaning.miz) | [337,553) | [33846,34062) |
| [Candidate](translation_local.miz) | [0,46330) | [34062,80392) |

The first 7165 lines of #265 match #262 case 50 byte for byte.
The closure span is also [PlanPairInjective](../foundation/collection_lemmas.miz#L130-L147).
The mathematical dependencies were checked in the same entry.
Source declarations from the official tree were newly included as
exact excerpts. No earlier success for their combined intake is assumed.
The external evidence includes assembly.tsv with absolute paths,
per-piece hashes and offsets, inputs.sha256 with all four frozen inputs,
and the actual prefix and full packages.

The fixed dev3 comparison executable is recorded against upstream
`6a41df21970ca98c7549e5c134069dd03f91e567`. Its SHA-256 is
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
The official pin was not run. From the assembled package the command was

```sh
env -i HOME=/home/nakasho PATH=/home/nakasho/.cargo/bin:/usr/bin:/bin \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 7 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s \
  /home/nakasho/dot-f39-evaltable.aLExR01a/fixed/imported fol.model_induction indexed </dev/null
```

Case 39 ran 17:04:15.224–17:04:16.865 UTC, user 1.60 s, system 0.03 s.
Exit 0, 190 collected, Kernel schema 1, 28 block records, zero registration
views and empty stderr. Entry SHA-256
`20700a592d83b5393e650a537b06fbd1ebaad707a91b76679201a619d77a01e3`,
stdout `f4ea7052ce40869cba05c2274739fb1a622c0aa60ad76602e42acf8fff2798b7`.
All 16 new theorems have indexed rows and block records.

## Limits observed in the series

All 44 distinct entries are retained. The 16 passing comparisons overlap.
Seven stopped at `subset.source.unsupported_or_inconsistent` and 21
returned `kernel.theorem.unproved`, including the three negative controls.
Neither diagnostic identifies the first failing proof line.

| Cases | Observations |
| --- | --- |
| 01–07 | Direct ID decoding unproved, singleton transport passed in 02. Node fields passed in 03. Grouping existential witnesses and slot codes passed in 05 and 07 after 04 and 06 were unproved. |
| 08–15 | FOL free-tag separation unproved twice. Variable head and kind corollary stopped at intake. Resolution and source read passed. Combined kind specialization stopped at intake. Child-slot characterization passed. |
| 16–23 | Combined parenthesis transfer and strict operand inversion each unproved twice. Equality construction passed with explicit node witnesses in 21 after 20 was unproved. Combined independent slot and T choices unproved twice. |
| 24–31 | Equality choices passed with separate coordinate transport in 25 after 24 was unproved. Combined FOL variable clause unproved twice. Negative source read passed. Nested negation test stopped at intake and both history constructions were unproved. |
| 32–41 | Graph equality stopped at intake before the quantified row abbreviation in 33. Construction passed in 34. Assignment packaging unproved in 35, witness passed in 36. Cell, whole graph and projection passed in 37–39. Both comparisons with an independently supplied second table stopped at intake. |
| 42–44 | Swapping equality operands, dropping kind exclusion in TrLocalGraph and storing the binder instead of its assigned value in TrSourceCell each collected 190 and returned unproved. |

The last accepted package is 39. Each case retains its own suffix, package,
invocation, before/after hashes, UTC times, exit, resource use and raw
streams. For passes, theorem-spans.tsv maps indexed names to source bytes
and direct block citations. No failure is counted as a counterexample.
