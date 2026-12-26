# Binding proofs for Formal #39 B

**All 19 [original theorems](binding_lemmas.miz) remain open.** The
[proof fragment](binding_results.miz) contains partial results for FOL-02/v1
under ASSURE-06/v1. The fixed linked comparison accepted the assembled entry
in trial 57. No original definitions, statements, axioms, registrations,
signatures, eligibility rules or pins changed.

## What the proofs establish

The strongest result for `BindingCloseExistsUnique` is **uniqueness for
the entire term reconstruction clause**. Take any two closing graphs at
the same name and cutoff. Their domains, unused entries, witnesses and
row orders may differ. At any shared variable key, the close relation
determines the output by disjointness of the codes and uniqueness of the
successor. For an application, the input determines the head and argument
graph. The two length witnesses agree by graph domain equality. Each
argument slot has agreeing outputs by induction, so graph extensionality
gives equal output argument lists.

`BindingTraceAgreement` inducts on the first trace prefix against **all**
rows of the second trace. At a matching row of the second trace the
hypothesis restricts to earlier rows. The proof decodes the actual stored
judgement and excludes the other sort. It places no bound on term depth
or arity. At cutoff zero, `binding_closing` is the existential graph
conjunct of `FolCloseDef` at sort zero, including the object-level shape
condition. The same comparison works for shifting. Neither comparison
constructs the graphs or establishes signature-dependent formation.

| Indexed rows in trial 57 | Result and boundary |
| --- | --- |
| 199–207, 214 | Close leaf domain implication and single-valuedness, including the cutoff equality case. General close leaf existence remains unproved. |
| 208–213, 215–229 | Singleton graph, finite listing, exact nested key and one-row rewrite. On variables, rebuilding is equivalent to a finite graph, natural cutoff and lookup. A closing certificate implies the required close leaf. The converse combining the singleton and all graph clauses remains open. |
| 233–256, 275–276 | Argument transfer, prefix induction and term uniqueness. Rows 256 and 276 are `BindingCloseTermUnique` and `BindingShiftTermUnique`. |
| 263–272 | Shift leaf existence for every variable with natural serial and all natural amounts and cutoffs, uniqueness, and the zero-shift identity in both directions. The external case uses actual addition witnesses. |
| 281–283 | For two quantifier steps, agreement of earlier formula rows at all cutoffs implies identical results. The proof recovers the common tag and body and equates the two successor cutoffs. Full formula induction and cross-constructor exclusion remain open. |
| 285–310 | Every term and formula step survives an extension preserving old lookups. A stored new row is justified when its rule holds against the old trace. Building the full extended run and final rebuild certificate remains open. |
| 314–320 | Close preserves the two variable clauses of `FolTermStepDef` at successor depth when the local cutoff is at most the old depth. The displaced index is strictly below the new depth. No derivation of `fol_wf_node` is claimed. |
| 324–334 | Exact occurrence support is unique. A finite natural context containing every occurrence supplies existence by separation. The formation-to-containment proof remains open. The free-image condition gives rename value existence on natural IDs, with functionality from the graph. The zero-edge occurrence path yields one implication between the rename and substitution FV right sides. |
| 340–341 | Raising a common bound and extending a bounded prefix given the next row bound. Existence of a fresh name remains open. |
| 342–347 | A close leaf returns `fol_bound(c)` iff its input is `fol_free(a)`. It returns `fol_free(b)` iff the input is that code and `b <> a`. In a variable closing certificate nonoccurrence therefore excludes the new index and preserves and reflects free codes. |

These are auxiliary implications with explicit premises. In particular
`BindingFreshVariableImage` concerns an input to closing. The reverse
open/close theorem still requires freshness **on the original open
fragment**. No opening, substitution, composition, alpha or FV traversal
theorem follows from these checks alone.

## Source and comparison boundary

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. See [the binding
specification](binding.md) for the F0 language pin
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, the parenthesized predicate
exception and the references to §§9, 10, 12–14 and 16. The set-coded rules
are those of [syntax.miz](syntax.miz), [binding.miz](binding.miz) and
[integers.miz](../foundation/integers.miz).

The original statement file has SHA-256
`4ded4f1b4cdc007802f6b321bb76cb18653456108cfe841be9aba915c5f7998d`.
The bytes from `open theorem BindingCloseExistsUnique` through its
semicolon have SHA-256
`9eb529328d277abea478fde2ba382e6b7a1a1a6c3a13288e0fca69c29dfcd787`.
Trial 01 took the original `BindingSubstWellFormed` statement, removed
`open ` and replaced its terminal semicolon with a justification by
`FolSubstDef`. Collection returned
`subset.source.unsupported_or_inconsistent` before any Kernel result.
The comparison collector in `source_sequent.rs` (2991–3008) expects one
quantifier segment before the guard or body. All 19 statements start with
a signature segment and a set segment. The proof collector also checks
unguarded lets and Kernel predicate expansion requires trivial parameter
guards. This is a static obstacle for the other statements. Only the
projection was attempted at that boundary.

## Exact assembly and reproduction

The fragment needs earlier same-entry proofs. Independent source imports
do not supply the required private helpers. The working package is the
seven-file comparison layout from the fixed #39 lookup route. Copy
`Cargo.toml`, `Cargo.lock` and empty `src/lib.rs` from that template and
the three formal modules above to the corresponding paths under `src/`.
Use the following source bytes for the entry. These historical proofs
are dependencies only. Their separate trials receive no new credit.

| Symbol | Source and receipt | SHA-256 |
| --- | --- | --- |
| C | Base `foundation/collection_lemmas.miz` | `a6807e58a0733ca45cc9a323ceb3a2433af2bda8eae78c49cf6c80fc99d11d90` |
| A | #39 `natural_addition_bridge.miz`, 38-both | `a0daba47ffe3b8202b585eca5584633770e6268314fdb8224ab725ce7f0e35be` |
| M | #39 assembled `successor_monotone.miz`, monotone | `1e57a810b01ba98ae3d6cb6ee25038838c50478edc2e6970abb923dcd08371f1` |
| B | #39 `finite_subset.miz`, closure | `24b10e748af639721a7fac091a929742276ba7cdd388f9ad477c4c711bcb6dfb` |
| R | This `binding_results.miz` | `bfcd04b34f91f9895c11a51c6ee0f4b889a58bcf7bf2311a83b1024cac6ee4a2` |

Use one-based inclusive lines with line endings retained. Join these
seven ranges with one additional LF between adjacent ranges.

```text
R[1–6] C[115–188] A[5–2276] M[5–401] M[439–578] B[18–378] R[8–EOF]
```

M[403–434] already occurs at A[631–662]. The resulting
`src/fol/binding_results.miz` has SHA-256
`a119810e5501a5ad51f6a68ba0fefb55414a3e76a0138101b820d94c8a2e78f7`.
The author evidence includes these inputs, the full assembled package
and indexed output. The short fragment alone is not a standalone entry.

Use the existing indexed comparator from revision
`6a41df21970ca98c7549e5c134069dd03f91e567`, binary SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`,
rustc 1.99.1 (58cf8f9c3), without rebuilding. From the package directory
with the recorded stripped environment, the command was

```sh
/usr/bin/taskset --cpu-list 4 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" fol.binding_results indexed
```

The environment fixed the C locale, UTC, offline Cargo, one Rayon and
OpenMP thread, and disabled GPU visibility. Stdin was empty. Trial 57
ran 2026-12-26 03:45:08–03:45:16 UTC, 8.344 seconds wall and 8.343
seconds CPU. Exit 0, empty stderr, 348 collected items, Kernel schema 1,
zero registration views, 81 indexed binding theorem rows with proof steps.
Stdout SHA-256 was
`17f4d1f95317d4dfce24afdad2942e86f4584a43df0b413bb6a39814daf71e8e`.

Trial 60 removed `not fol_occurs(t, a)` from the premise and matching
assumption of the last auxiliary theorem only. It collected 348 items,
then exited 1 with `kernel.theorem.unproved`. For example, closing
`fol_free(a)` itself gives the forbidden `fol_bound(c)`.

## Evidence and remaining work

The author package records 60 distinct entries, including 38 successes
with overlapping closures, three collection failures, 18 unproved
entries and one rejected negative control. The index identifies the
individual entries, command records, inputs, streams and selected rows.
A failed batch gives no proof credit to its prefixes. Kernel rejection
did not identify a failing proof line.

| Trials | Outcome |
| --- | --- |
| 02–03, 11–12 | Close leaf totality and the combined closing witness stopped after rejection. |
| 06–07, 16–20, 25–26, 35–37 | Separate payload elimination, addition endpoint witnesses, key inversion and argument domain equality resolved earlier failures. |
| 30–31 | Fresh bound advancement stopped at the listing step. |
| 43–52 | Constructor tags, slot transfer and rule transport passed after separating the witnesses and splitting the formula disjunction. Trial 47 had a shadowed binder. |
| 53–54, 58–59 | Full append certificate and opening predecessor recovery remained unproved. |

This is a linked comparison check only. No pin acceptance, global source
acceptance, reusable proof artifact, pilot execution, R generation or
P ⇒ R validation is claimed. Independent root audit remains outstanding.
