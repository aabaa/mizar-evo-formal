# Static review before the first comparison

Reviewed the [entry](../../../formal/foundation/successor_unique.miz) at SHA-256
`fbbc31826df189a7bc493e9fcc600e16c02d80acecf744934619115d78a7ac42`
against the extracted comparison sources at recorded revision
`6a41df21970ca98c7549e5c134069dd03f91e567`. No parser or checker was run
for this review.

* [Collector][source] lines 2809–2865, 2917–3025 and 3166–3269. Lines
  6–9 of the entry bind three sets in order. The single assumption repeats
  the entire `st` conjunction, with both arguments in the same order.
  Lines 10–13 introduce a set existential and supply the in-scope set
  `p`. The claim at line 14 introduces an object at line 16. Each use of
  `in` has a set on the right. The two bound occurrences of `x` in the
  quantified claims have separate scopes.
* Collector lines 3082–3163, 3204–3269 and 3567–3577. The nested `take p`
  sets the shared theorem flag. All four claims have explicit proof blocks.
  All five blocks end in `thus thesis by ...;`. No `consider`, compact local
  justification or shadowed label occurs. The two leaves cite `Steps`
  and the imported predicate definition. Their parent cites `LeftLaw` and
  `RightLaw`, the witness block cites `SameMembers`, and the outer block
  cites only `Representative`. All references are in scope.
* [Kernel][kernel] lines 5648–5699, 6283–6305 and 6478–6506. Each leaf
  requests the full equivalence at the same object from
  [FolSuccessorDef](../../../formal/fol/syntax.miz#L206-L211). The shared
  disjunction gives pointwise equivalence by propositional reasoning
  (5455–5494). Taking `p` requires both reflexivity and the full universal
  law. The cited existential retains that law for the set equal to `p`.
* Kernel lines 6400–6426 can eliminate this particular existential by
  substituting `p` for `r`. The separate fresh-witness rule is at 6512–6528,
  followed by guarded equality at 6530. The resulting universal object
  membership equivalence matches extensionality at 6633–6651. These are
  static expectations. The probe does not trace internal rule selection.

No known unsupported form remains. Require a linked sequence with the named
theorem, its nested witness and cited facts, Kernel success, release view
check and exit 0. Loading or collecting alone earns no proof credit.

[source]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3166-L3269
[kernel]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6400-L6651
