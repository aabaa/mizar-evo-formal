# Ordered-hint RUP and FOL composition: FOL-04/v1

This is the SAT refutation part of [FOL-04](evidence.md). It follows the owner's
[PERF-D07 direction][perf], separately from the unchanged language/tool pin
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. The LRAT reference is Cruz-Filipe
et al., [*Efficient Certified RAT Verification*, §§2–4][lrat]. This profile
selects a deliberately strict **RUP-only subset**, not full LRAT compatibility.
Issue #7 introduced the original mathematical definitions in [rup.miz](rup.miz)
and specified the byte profile and FOL-to-CNF composition. It did not implement
a parser, encoder, solver, converter or reference checker. See the README for
[FOL-04 and ASSURE-03 implementation and execution status](../../README.md#proofs-and-evidence).

## Exact initial problem and carriers

Fix a finite variable set V of positive natural IDs. A literal is `(sign,v)`
with sign 1 for positive, 0 for negative; its complement flips sign. Zero is
never a variable/literal/usable clause ID. A clause is a finite **set** of
literals over V with no complementary pair. The empty clause is allowed;
duplicate clauses under different IDs are allowed. Duplicate literals or
tautological clauses in a wire representation refuse this bounded profile,
rather than being silently normalized. The encoder must produce a problem
in this profile; full LRAT may cover more cases.

The exact initial CNF is the ordered finite sequence `C0[0..m-1]`, not an
unordered bag, hash or solver assertion. Initial active map M0 has exactly
IDs `1..m`, with `M0[i+1]=C0[i]`. Every clause must pass formation. Empty CNF
and zero variables are valid. The high-water ID is initially m. A Boolean
valuation is total V→{0,1}; a clause is true iff one literal is true, and a
CNF iff every clause is true. Empty CNF is true, empty clause false.
`rup_satisfiable(V,M0)` states existence of such a valuation.

The evidence contains the exact C0, V, a finite sequence of steps, a complete
state sequence and ordered propagation witnesses. States are `(high,M)`.
Witness states are redundancy for the declarative relation; a future checker
may compute/recheck them. No arbitrary supplied state is trusted. High and
every key are positive natural ordinals except high may initially be zero.
`rup_initial` fixes M0 and high from C0; later maps contain **only** active
clauses. A deleted ID is unavailable even if its formula is still stored.

## State transitions

`Add(id,C,H)` has payload `(id,(C,(H,U)))`, where H is the sequence of positive
hint IDs and U its propagation-state witness. Require id > high, well-formed
C over the same fixed V and successful ordered RUP against the **old** M.
Insert exactly `id -> C`, leave every other active entry unchanged and set
high=id. An ID is never recycled, including a deleted ID. Gaps are permitted;
current/new/future IDs are not available as hints. Learned variables outside
V are unsupported; encoding auxiliary variables must already be declared.

`Delete(D)` has payload D, a nonempty finite set of **currently active** IDs.
Remove exactly those entries; high is unchanged. Unknown, zero, duplicate
serialized, future or already-deleted IDs refuse. Deletion does not assert
the remaining CNF is equivalent to the old one: it only preserves existence
of a satisfying valuation. No propagation occurs during deletion.

All steps and witnesses must be well formed. The last step must be a checked
Add of the empty clause; no earlier step may add the empty clause. The whole
input must finish normally and be fully consumed before reporting checked
UNSAT. An initial empty clause still requires a final Add(empty) using its ID
as a conflict hint. A missing final empty clause, empty trace or invalid suffix
does not succeed, even when the initial problem is actually unsatisfiable.

## Ordered propagation

To test addition of C, start a fresh partial assignment T containing exactly
the complements of C's literals (negate **the new clause**, not the CNF).
T is a consistent set of literals forced true. It never persists into the
next addition. H is a nonempty finite sequence of active IDs, read in order.
For each hint h, let D=M[h]. No other active clause is searched or propagated.

1. If D contains a literal in T, the hint is satisfied and refuses this strict
   profile. Hints are neither skipped nor reordered.
2. Remove every literal whose complement is in T. If the residual is the
   singleton {l}, and this is not the final hint, extend T by exactly l.
3. If the residual is empty, this is a conflict and must be the **final** hint.
   No unconsumed hints remain; the witness's final T equals the preceding T.
4. A residual with at least two literals, a final unit without conflict,
   unknown/deleted ID or inconsistent assignment refuses.

`rup_ordered(V,M,C,H,U)` expresses these rules. U has one assignment before
the first hint and one after each hint, with exact sequence domains. The
initial T is exactly the complement set, unit steps add exactly one literal,
and only the final step may conflict. Empty H never succeeds. A tautological
candidate would contradict its own assumptions, but such clauses are outside
this profile and cannot bypass hint checks. Positive hints are required;
negative RAT hint groups/pivots are **Unsupported**, not unchecked RUP.

## Bounded byte profile for future integration

This profile fixes a possible lossless ASCII boundary; it is not Mizar syntax,
a selected #18 codec or an implemented parser. The semantic relation consumes
the decoded data above. The enclosing evidence request supplies exact V/C0
and immutable invocation association, not a file path chosen by the solver.

- Use LF-terminated records, single ASCII spaces between tokens, no leading or
  trailing spaces, comments, blank lines, BOM, CR, compression or binary data.
  An unsigned token is `0` or `[1-9][0-9]*`; a negative token is `-` followed
  by a nonzero unsigned token. No `+`, `-0`, leading zeros or machine overflow.
  Arbitrary natural IDs are mathematical; exceeding implementation bounds is
  a resource failure, never wrapping/truncation.
- CNF bytes start `p cnf n m` followed by exactly m clause records
  `literal* 0`. V is exactly 1..n. Literals are nonzero signed variable IDs
  within n, sorted by increasing absolute value with no repeats/complements.
  `0` alone denotes an empty clause. Initial clause order determines IDs.
- Addition record: `id literal* 0 hint+ 0`. Hints are positive IDs. Negative
  hint tokens identify unsupported RAT material. `id 0 hint+ 0` adds empty.
- Deletion record: `label d id+ 0`, with distinct increasing positive IDs.
  `label` must equal the current high-water ID (m initially); it is a marker,
  allocates no clause and may repeat across deletions. This is a strict LRAT
  subset convention. A producer using another deletion-label convention must
  convert externally and supply a fresh request-bound artifact.
- Literal/hint lists end at their own zero delimiters. An extra token, missing
  terminator, final newline or record, unknown opcode or suffix refuses.
  Parsing fully validates the stream, including data after a would-be empty
  derivation. No success on partial input or a valid prefix.

These restrictions sacrifice coverage for a small auditable initial contract.
No arbitrary ATP log is assumed to yield LRAT. Proof production, SAT search,
preprocessing and certificate conversion remain external. A transformation
must replay from this exact C0; a solver's private preprocessed CNF cannot
replace it. Unsupported RAT/extension steps cannot be ignored or dispatched
to trusted SAT re-search as a certificate success.

## Composition from FOL to checked UNSAT

For the exact request `S,G,A |- p`, set `Delta=A union {Not(p)}` at one shared
assignment. The finite evidence route must establish all of the following:

1. **Origins and polarity.** Every selected formula is from the independently
   admissible exact Delta/background at this event/stage. The only extra
   assumption is **Not(p)**. No future definition axiom, pending prerequisite,
   uncited global fact or ATP-produced lemma is silently admitted.
   Any selected background fact must already be an explicit member of A or
   have a checked derivation from A; origin metadata alone cannot add premises.
2. **Justified instances.** Obtain a finite list F of depth-zero
   **quantifier-free** formulas, each with replay evidence `Delta |- f` in
   the candidate calculus. AllE may instantiate explicit universals; Subst
   must transform its full premise context. Open local premises are never
   universally closed individually. Terms may contain allocated free IDs;
   a grounded production route must additionally check no free IDs. This
   does not authorize arbitrary existential/Skolem instantiation.
3. **Equality.** Equality atoms remain propositional atoms with exact AST
   identity. Requested schema instances are constructed/checkable, never
   supplied as trusted formulas: `t=t`; `t=u -> u=t`;
   `(t=u & u=v) -> t=v`; and, for a manifest symbol of arity n,
   `(AND_i t_i=u_i) -> f(t_vec)=f(u_vec)` or
   `(AND_i t_i=u_i) -> (P(t_vec) iff P(u_vec))`.
   All terms/heads/arity/argument order are checked in S,G. Empty antecedents
   mean True for nullary symbols. Each schema needs a replay derivation or
   separately proved independent validity lemma; a schema name alone is not
   a proof. EqRefl/EqReplace suffice as the replay basis. Unlisted theories,
   AC rewrites, arithmetic and reflected rules are unsupported.
4. **Atom and auxiliary correspondence.** Independently derive/check a
   one-to-one map from every exact atom/equality in F to a distinct original
   Boolean ID. Same symbol spelling or equal term values cannot merge ASTs.
   Original atom IDs are exactly 1..a for a distinct atoms; the supplied
   bijection is frozen in the request. Auxiliary allocation follows after a.
   Fresh auxiliary IDs are disjoint from atom IDs and from each other, with
   an exact per-occurrence/subformula allocation table and fixed order. No
   unknown residual quantifier or fresh function symbol is erased as an atom.
5. **Encoding.** The selected initial profile is full definitional Tseitin
   encoding, no preprocessing: give every connective occurrence a fresh z,
   emit the truth-table CNF for `z iff connective(children)` and assert each
   root. For a connective of arity r, emit one clause excluding **each** of
   the `2^(r+1)` Boolean rows where that equivalence is false: a bit 0 yields
   the positive variable, a bit 1 its negative. This fixes Not, And, Or, Imp,
   Iff without polarity shortcuts. False gets a fresh z with clause {-z};
   atomic roots assert their atom ID. Traverse F in its supplied sequence
   order, each tree in postorder, left before right, allocate fresh IDs in
   increasing order after the atom map, enumerate truth rows on
   `(z,left-child,right-child)` (or `(z,child)`) lexicographically, 0 before 1,
   and append each root unit after its defining clauses.
   Canonicalize repeated literals, omit tautologies **during this specified
   encoding only**, sort remaining literals by absolute ID, keep duplicate
   clauses and their order. Check exact V and every resulting C0 entry/ID.
   Alternative encodings or preprocessed inputs are Unsupported initially.
6. **SAT replay.** Check the complete RUP trace against exactly this C0 and V.
   Only then can checked UNSAT contribute to an evidence result for Q.

FOL model satisfaction of Delta must imply satisfaction of every F member at
that same assignment, then of their propositional abstraction. Extending the
atom valuation with the actual truth of each connective makes every encoding
clause true. Thus the essential direction is

    a model/assignment satisfying Delta => a Boolean model of exact C0.

UNSAT(C0) then rules out a countermodel of `A |= p`. The reverse encoding
direction is useful but insufficient by itself. Merely outputting an
equisatisfiability claim, hash, schema name or successful SAT trace leaves
these gates unfulfilled. A legitimate inconsistent A may prove any p;
this never proves foundation consistency or validates A's external origins.

## SAT payload

The complete mathematical SatRefutation payload is the ordered record
`(F,D,atom_map,aux_map,encoding,V,C0,E,Z,k)`. It is included in the immutable
request/evidence/invocation association; it is not an implemented wire schema.
No extra/optional solver status field grants any logical credit.

- F is an exact-domain finite sequence of the quantifier-free formulas above.
  If its length is r, D is an exact-domain graph on 0..r-1. Each D[i] is the
  triple `(J_i,K_i,k_i)` with `ev_derives(S,G,Delta,F[i],J_i,K_i,k_i)`.
  No unproved supplied formula or missing equality derivation is permitted.
- `atom_map` is the exact bijection from all atomic/equality ASTs occurring in
  F onto 1..a. It is supplied explicitly and independently checked, not inferred
  from spelling, solver variable order or an ATP status.
- `aux_map` is an exact bijection for all connective/False **occurrences** in
  F onto a+1..n in the specified postorder. An occurrence key is `(i,path)`,
  with i the F index and path the finite sequence of zero-based child positions
  from that formula's root (empty at the root; left/unary child 0, right child
  1). Shared equal subtrees still get distinct occurrence IDs. Atoms have no
  auxiliary entry. V is exactly 1..n; there are no unexplained variables.
- `encoding` is exactly `FullTruthTableTseitin/v1`. V/C0 must equal the
  independently reconstructed output in the order above, including clause
  multiplicity and initial IDs. A caller-selected name is not encoding proof.
- E,Z,k are exactly the complete trace/state/last-index carriers of
  `rup_refutes(V,C0,E,Z,k)`. Their whole content, not just a successful last
  clause, is associated with the result.

Delta is computed from the original Q. Source premise-origin multiplicity,
complete bundles and stage/guard/prerequisite metadata remain in the outer
request even though the mathematical theory Delta is a set. All fields must
be retained in any later replay artifact or regenerated and checked under a
fresh exact association. The record itself does not authenticate them.

<a name="open-theorems"></a>

## Theorem targets

The arguments below are informal. See [FOL-04 and ASSURE-03 progress](../../README.md#proofs-and-evidence)
for the status of the mathematical and implementation targets.

- `RupOrderedSound`: ordered propagation under negated C proves current M
  entails C. Induct on unit hints; the last residual-empty clause conflicts
  with any extending model.
- `RupTransitionPreservesModels`: an old satisfying valuation still satisfies
  the next active map after either checked RUP addition or deletion. Deletion
  needs only this direction, not logical equivalence.
- `RupRefutationSound`: `rup_refutes(V,C0,...)` implies **not**
  `rup_satisfiable(V,M0)` for `rup_initial(V,C0,M0,m)`. The invariant refers
  to the exact initial problem even after deletions. No general SAT result.
- `EvidenceReplaySound`, `EvidenceRefutationSound`, equality replacement
  and eigenvariable/substitution lemmas: [Mizar targets](evidence_lemmas.miz).
- **FOL instance/encoding/composition target.** Under all six gates, checked
  UNSAT of C0 implies `fol_consequence(S,G,A,p)`. Issue #7 stated this target
  only in prose. Issue #25 added the [`sat_evidence` definition](encoding.miz#L254-L258)
  and the [`SatEvidenceSound` statement](sat_evidence_lemmas.miz#L37-L40).
  Stating the theorem does not establish proof acceptance. A proof must
  construct the Boolean valuation from each hypothetical countermodel,
  discharge equality and the truth-table encoding, then apply RUP soundness.
  No encoder/bridge receipt predicate is defined as an assumed truth flag.
- **Implementation target (#25):** any normally returned Checked
  result refines these mathematical relations under exact input/output and
  runtime/codec association. Resource limits preserve non-success; decoding,
  checked arithmetic, complete consumption, state updates and memory safety
  are separate implementation obligations.

Structural translation validation (#19) still needs none of this evidence.
An optional future checked bridge needs the complete FOL composition, exact
request association and its own admissibility/coverage gates. An isolated
UNSAT result, ATP success or differential agreement verifies no source theorem
or production kernel.

[perf]: https://github.com/aabaa/mizar-evo/blob/f1aaa67e41e720f82bd3c0f74f05e32be1cba87c/doc/design/task_contracts/en/PERF-D07.md
[lrat]: https://www.cs.utexas.edu/~marijn/publications/lrat.pdf
