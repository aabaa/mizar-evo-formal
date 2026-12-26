# Finite registration requirements and conclusions

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-03/v1 · unsigned author comparison

**Run 08 checked all seven new proofs together** in the linked 350-item
comparison entry. The [fragment](registration_requirements.miz) constructs
both finite fact sets and proves exact membership for arbitrary witnesses.
The three set-only definitions from [types.miz](types.miz) are verbatim
excerpts in the comparison namespace. The original typed targets remain open.

## Construction and inversion

Write S for `prod_adjoin(fol_zero, t)`. For finite B the witness is
`H = lib_grid(S, B)`. Given `T = typ_type(r, L)` and finite L and A, take
U from `lib_union(L, A, U)`. The requirements witness is

```text
F = prod_adjoin(lib_grid(S, U), typ_fact(t, typ_positive(r))).
```

Rows below are zero-based in run 08. The private abbreviations at rows
339, 341, 343 and 345 name the conclusions row, the attribute alternative,
the requirements membership law and existence of a requirements set.

| Row | Checked result |
| ---: | --- |
| [340](registration_requirements.miz#L11-L97) | RegConclusionsGrid proves `typ_conclusions(B,t,H)` for the displayed H. RegFiniteEmpty, PlanFiniteAdjoin and RegFiniteGrid give finiteness. For every set a, PlanProductGrid supplies a pair with first coordinate in S, hence equal to t. For the reverse direction take exactly t and the given l in B. TypFactDef identifies the codes. |
| [342](registration_requirements.miz#L106-L162) | RegUnionRow transports the existential fact witness both ways between membership in U and membership in L or A. A reflexive singleton guard retains the same l across the disjunction. |
| [344](registration_requirements.miz#L172-L221) | RegRequirementsAdjoin works for any conclusions witness for U. Adjoining the positive radix fact preserves finiteness. Its membership law for every set a is the exact disjunction in TypRequirementsDef. Take the supplied r and L. |
| [346](registration_requirements.miz#L229-L285) | RegRequirementsExist applies PlanFiniteUnion, obtains finiteness of U from LibUnionDef, then uses 340 and 344 to take F. The only premises are the given type equation and finiteness of L and A. |
| [347](registration_requirements.miz#L288-L337) | RegConclusionsMember proves the first equivalence below for **any** H satisfying `typ_conclusions(B,t,H)`. |
| [348](registration_requirements.miz#L340-L394) | RegRequirementsContent decodes the existential type in `typ_requirements(T,A,t,F)`. Given `T = typ_type(r,L)`, TypTypeDef and PlanPairInjective force both coordinates to agree. This recovers the full membership law at r and L. |
| [349](registration_requirements.miz#L396-L486) | RegRequirementsMember proves the second equivalence for **any** such F. Both inversion proofs use the actual TypFactCoordinates proof at 338. |

```text
typ_fact(t,l) in H  iff  l in B
typ_fact(t,l) in F  iff  l = typ_positive(r) or l in L or l in A
```

No disjointness or unique choice of a disjunct is required. For example,
if L and A are empty only the radix fact remains, and if B is empty H
has no members. For the object-level reading, [FolFiniteDef](../fol/syntax.miz#L237-L244)
implies [FolSetMembersDef](../fol/syntax.miz#L172-L177). Thus each object
member equals a set a to which the checked law applies. Conversely any
object equal to a qualifying a belongs by equality. These are hand
deductions. No separate object theorem or formula uniqueness premise is used.

## Typed boundary

The following projection is informal. [TypWfTypeDef](types.miz#L104-L112)
supplies r, L and applicability for L. [Applicability](types.miz#L90-L96)
includes [TypAttributesDef](types.miz#L72-L79), hence finiteness.
[TypRegistrationDef](registrations.miz#L34-L47) supplies applicability for
conditional A and B and functorial B. The [guard](types.miz#L166-L174)
uses finite `fol_zero` for A. In [TypObligationDef](registrations.miz#L70-L86),
the conditional branch can use both sets at `fol_bound(fol_zero)`. The
functorial branch uses its given t. The membership laws track the same t
and l in the [single-consequent instances](registrations.miz#L189-L201).

Prior step evidence at Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`
records `path.DuplicateAlias` on load and, after one scratch syntax alias,
`subset.source.unsupported_or_inconsistent` at collection. Neither input
was rerun. No substitute structures or typed imports were used. Enumeration,
[conjunction construction](types.miz#L133-L148), formula formation,
evaluation and satisfaction remain outside this check. No proof of
[TypGuardCorrespondence, TypConjunctionCorrespondence, TypObligationExists,
TypObligationCorrespondence, TypInstanceSound or TypStepSound](type_registration_lemmas.miz#L7-L56)
or of closure follows.

## Exact comparison assembly

Formal #225 `eb2beba027f594a8f0d9b56bb65c70e38ef21b56`, tree
`4bda6b6afabae65277055dac9b999025b7fd02f2`. The [specification pin](../../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See the
[SRC-03 authority and scope](types-registration.md#authority-and-selected-fragment)
and the [L2 limitation](../foundation/README.md#authority-and-reuse).

P is [#225 run 15](../foundation/registration_universe.md#exact-assembly),
`author/15-coordinates/package/src/foundation/finite_product_full.miz`,
SHA-256 `499fcdeebcba00643f870f8935ae724582f068e673b980e5bf08ee1b82743123`.
Its prefix retains rows 0–334, including TypPositiveDef, TypNegativeDef,
TypFactDef, PlanPairInjective, RegFiniteEmpty and RegFiniteGrid. C is
[#223 registration_literals.miz](https://github.com/aabaa/mizar-evo-formal/blob/8c8b890c51c34b94b6bdd42c958534eca1d0c81d/formal/source/registration_literals.miz#L69-L99)
at `8c8b890c51c34b94b6bdd42c958534eca1d0c81d`. Only the coordinate proof
is used. Concatenate the following whole lines including LF with no other
bytes. Lines are inclusive. Byte ranges start at zero and exclude the end.

| Source lines | Source bytes | Entry lines | Entry bytes | SHA-256 of slice |
| --- | --- | --- | --- | --- |
| P 1–7742 | 0–240017 | 1–7742 | 0–240017 | `bc6c47c9235f4901cf5bf508dab10895f1b066c52ef39e425264eed99fbcdb35` |
| [types.miz 26–29](types.miz#L26-L29), row 335 | 711–810 | 7743–7746 | 240017–240116 | `3b42d27086068e315d16ccedb028bc69b8044f9211f8d735964f2160971626e2` |
| [types.miz 151–158](types.miz#L151-L158), row 336 | 5048–5360 | 7747–7754 | 240116–240428 | `46f900b356b7ee4f35e43120cc80c2500381817c0d7d8c9718db07aa7912d34a` |
| [types.miz 159–164](types.miz#L159-L164), row 337 | 5360–5565 | 7755–7760 | 240428–240633 | `0e076b21ccbfa76bd417d5fd84b16c23d173ba82d90dbf8caabcb0fef1f2b8fb` |
| C 69–99, row 338 | 2080–3026 | 7761–7791 | 240633–241579 | `c51e6b44e53f8ffa31d4a3a25c6b863c0740ad002877b9b95f1a9d6497475787` |
| [Fragment 1–486](registration_requirements.miz), rows 339–349 | 0–16145 | 7792–8277 | 241579–257724 | `3bb3500f4ce2cc940b029ae542b5a7d49299aaa3bee4460cddf51e62a482cee4` |

The complete run 08 entry before and after checking hashes to
`8760f7fa3954f393da734d7c98eeccf3d9badfb8249e11c5d36fd1870291bddb`.
The delivered file is a same-entry excerpt. No standalone module check
or claim of original module identity is made.

## Reproduction and evidence

Use P's seven-file package geometry. Preserve Cargo.toml, Cargo.lock,
empty src/lib.rs and the three complete dependencies verbatim. The latter
match Formal's fol/syntax.miz and foundation/{integers,collections}.miz.
Replace only the entry with the assembly above. The fixed prebuilt
[comparison processor](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
uses the imported probe with SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
From each package root, with stdin /dev/null, inherited HOME and PATH,
offline Cargo, one job, one Rayon and OpenMP thread and GPUs hidden, run

```sh
imported=<fixed-comparison-binary>
/usr/bin/taskset -c 2 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$imported" foundation.finite_product_full indexed
```

All inputs loaded on 2026-12-25 UTC. Runs 01–04 omit C. Exit 0 yielded
Kernel schema 1, release registration views 0, the full indexed sequence
and empty stderr. Exit 1 yielded `kernel.theorem.unproved` after collection
with no failing leaf, indexed rows or release result.

| Input | UTC start | Wall s | Collected | Exit |
| --- | --- | ---: | ---: | ---: |
| 01-grid | 23:55:10.036 | 8.215 | 340 | 0 |
| 02-union | 23:55:46.736 | 8.391 | 342 | 0 |
| 03-requirements | 23:56:26.930 | 7.636 | 346 | 1 |
| 04-content | 23:56:58.964 | 8.554 | 346 | 0 |
| 05-conclusion-member | 23:57:22.590 | 7.521 | 348 | 1 |
| 06-conclusion-insert | 23:57:47.737 | 8.581 | 348 | 0 |
| 07-decode | 23:58:16.305 | 8.529 | 349 | 0 |
| **08-requirement-member** | 23:58:52.078 | 8.725 | 350 | 0 |
| 09-swap | 23:59:22.082 | 7.930 | 350 | 1 |
| 10-omit | 23:59:30.136 | 7.499 | 350 | 1 |

04 separated finiteness from the private membership predicate to preserve
the conjunction grouping in TypRequirementsDef. 06 introduced the literal
witness at an arbitrary a with a fact equation before specializing a.
The diagnostics do not establish the exact causes. The two negative
controls keep all statements and original definitions unchanged. 09 swaps
t and l in the grid pair witness, which need not have subject t. 10 takes
the grid alone, which loses the radix when L and A are empty.

Each sibling evidence directory `author/<input>/` retains the complete
package, suffix, pre/post hashes, exact argv, environment, UTC, resource
use, exit and raw streams. From the repository, `python3 -B ../evidence/verify.py`
checked ten distinct packages, unchanged inputs, all 335 prefix rows,
statement bytes across attempts, proof citations and outcomes. From the
evidence directory use `sha256sum -c RAW_SHA256SUMS` for all 150 run files.

| Record | SHA-256 |
| --- | --- |
| 08 inputs.json and after.json | `f4bca85b684ca08aaed4a68f63730595b4ec3be9ac6827f0351dee4695082796` |
| 08 stdout.txt | `ede1ff9445db2da3082701b076e05269cf03f6d0f47c7eab4ff5f6c6d7c5e5b2` |
| statements.tsv, theorem headers including final LF | `5974df012456839adb497687a396d098ba8cf0bb473296c2d8654ec6924f4b0c` |
| RAW_SHA256SUMS | `110328ea60f18afc0fd018a869b47d683a5a691ae2e4792c1171ae213f2be0bb` |

Results are relative to the comparison Kernel and its TG basis. Shared
tool, fixture snapshot and assembly errors remain possible. Zero views
give no registration admission. Independent read-only audit matched 172/172 manifest entries, the delivered fragment, run 08 assembly and all seven theorem rows; both negative controls refused. No build,
pin check, pilot execution, R generation or P ⇒ R validation. No original
definition, proof, import, pin, Kernel, TCB, axiom, signature or HOLD changed.
