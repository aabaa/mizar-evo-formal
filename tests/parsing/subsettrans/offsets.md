# Original graph proofs and witnesses for pc_add

[Formal #60][issue] continues [#100](projections.md) on the strict importing
pair at E `9a1ca42bbf29c1658fd166f067527a658d2b3b9e`. This comparison uses
[processor #158][up] and the unchanged specification and processor pin
[O][spec]. The [#101 replay](hit.md#ordinary-and-strict-staging) uses
the earlier nine-file ordinary package. This replay uses ten files,
including the separate Algorithm module.

| Stage | Result for the offsets replay |
| --- | --- |
| 1. Source proofs | 18 original statements, now all in place. Four new helpers bring the cumulative pilot count to 116. |
| 2. Citations and references | The 62 direct Algorithm citations and four entry reference checks from #100 stand. These checks cover the entries with imports loaded. They do not independently check each dependency body. Two new mathematical clients resolve names but fail to cite imported theorems. |
| 3. Algorithm application | 0/62. No new Algorithm proof attempt. The strict entries still lack verified typing and proof application. |
| 4. Loops and contracts | 0/3 loops and 0/2 normal-return contracts in terms.miz. |
| 5. Execution and independent R | 0 strict runs and 0 independent R. Both paths stop before execution. |
| 6. P ⇒ R | 0 decisions. Production P conversion, authenticated coverage, independent R and a checked same-input join remain open. |

## What moved

The [replay](comparison/offsets.sh) compares all four formulas with
[57ead5d2][main] byte for byte. There are no new original closures. The
[Base comparison](../../../formal/foundation/base_graph.miz) and
[zero comparison](zero.miz) remain available as earlier evidence.
The new checks have no Base dependency. In the indexed imported transcripts,
the three collection proofs are at 102, 104 and 105. PilotZeroGraph is at
193 and the four new helpers are at 202, 207, 210 and 211.

* [PlanPairInjective](../../../formal/foundation/collection_lemmas.miz#L115-L146)
  transports membership in a singleton of the Kuratowski code along the
  given equality. Private lib_members and lib_code describe that code
  by membership. The original set guards include the diagonal.
* [PlanGraphLookup and PlanBoundaryDomain](../../../formal/foundation/collection_lemmas.miz#L148-L214)
  separate rows with a key in the domain using private lib_rows. The graph
  equals this subset by its shape condition. Inverting a stored pair puts
  its key in the domain, where functionality applies. Instantiating lookup
  in the successor domain gives the boundary split. The boundary proof
  precedes the first open item, PlanGraphExtensional.
* [PilotZeroGraph](singleton.miz#L190-L195) specializes PilotSingleRow,
  proved using private pilot_members and pilot_code. Its role changes
  from open lemma to theorem. [O §16.1][theorems] gives both roles the same
  proof rules. The comparison intake rejected the lemma role with
  `checker.definition.context`.

[O §12.3.1][imports] fixes the imports before declarations. The original
Algorithm needs source.parsing, whose first definition is still pending.
[singleton.miz](singleton.miz) now contains the mathematical proofs with
their own imports. The qualified module for pilot_read_after_append,
PilotZeroAppend and PilotZeroRead changes from `.singleton` to
[.read](read.miz). The replay compares the Algorithm, including its
contract, and the two open drafts to the old text. [calls.miz](calls.miz)
imports .read. Nothing in the proofs relies on these open claims.

## The first addition call

[PcAddDef](../../../formal/source/parsing.miz#L7-L16) has two branches.
[PilotSumDef](singleton.miz#L197-L204) uses them literally with c in place
of `it`. No proof mentions the pending operation as a premise.
[LibNatAddDef](../../../formal/foundation/integers.miz#L6-L15) requires a
sequence of length successor(b), starting at a and containing a successor
step for every i in b. The last row at b stores the result.

1. [PilotAddZero](singleton.miz#L206-L287) constructs the length-one trace
   `[a]` for every natural a, including its length and zero index.
   The natural branch establishes the disjunction. The premise excludes
   the [nonnatural fallback](comparison/addition.miz#L10-L19), as
   [corrected in #60](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7806878931). Count
   PilotSingleRow and this strengthened result under the existing
   PilotSingleton and PilotZeroOffset work from [#98](loops.md).
2. [PilotMakeSuccessor](singleton.miz#L289-L500) constructs pilot_succ(n)
   by adjoining n. It proves naturalness, including the extrema for every
   nonempty subset. Cut the subset at n, keep the old minimum when present
   and take n as maximum if present. The cut, extrema predicates and
   identity on the old index are private.
3. [PilotPush](singleton.miz#L502-L715) adjoins the pair (n,t) at the old
   length of any sequence with a given successor length. It proves the
   sequence property, the new last row and preservation of every old
   value. Private row, shape and occupancy definitions factor the argument.
4. [PilotAddOffsets](singleton.miz#L716-L1063) uses these results to
   construct `[a,b]` and `[a,b,c]` for successive b and c, verifying the steps
   at zero and one. The two step predicates are private. This gives
   witnesses for both a + 1 and a + 2 for every natural a.
5. [PilotFourWitness](singleton.miz#L1065-L1107) obtains naturalness of
   zero from the empty sequence, instantiates the preceding result at
   zero and then at two, and proves the exact two-branch condition at
   (2,2) for successor(successor(2)). This is the input of PcFourDef.

The last four results are new. Generalize by extending a trace for b at
the old length successor(b). Transport each earlier pair of reads, then
supply the step at b with the successor of the last value. This induction
and agreement of arbitrary traces by functionality and successor
uniqueness remain open. The [#101 fallback][hit] covers the nonnatural
case separately. No general unique existence or execution result follows.

## Processor handoff

[O §10.3.2][means] and [§10.6][correctness] require existence and uniqueness. The
following local comparison removes all imports and arithmetic.

```mizar
theorem IdentityWitness:
  for a being set holds ex r being set st a = r & (for x being set st a = x holds x = r)
proof
  let a be set;
  take a;
  thus thesis;
end;
definition
  let a be set;
  func IdentityDef: identity(a) -> set means a = it;
end;
```

The theorem alone checks. Changing its witness to the empty set fails
with `kernel.theorem.unproved`. With the theorem present, `it = a` checks,
`a = it` gives `kernel.definition.existence` and `it = it` gives
`kernel.definition.uniqueness`. The [functor check][functor] recognizes
an equality with left-hand `it`. The [construction check][construction]
handles a limited set of membership and application forms.

Bare existence and uniqueness clauses give the same existence refusal.
Justifying both by IdentityWitness, or giving a block with `take a` for
existence and citing IdentityWitness for uniqueness, stops locally at
`subset.source.unsupported_or_inconsistent`. After the checked 212 items,
adding PcAddDef verbatim or fixing its arguments to two collects 213
and fails at `kernel.definition.existence`. Adding
`existence by PilotFourWitness;` to the fixed definition stops locally at
`subset.source.unsupported_or_inconsistent` and at
`load: declaration.unsupported-notation` through imports.

For [processor #30][handoff], the missing path is to check explicit
correctness proofs against the generated goals and the available
earlier declarations. The identity example already has a uniqueness
proof. The arithmetic example supplies only a witness. Preserve refusal
of an unconstrained result and of all missing or unproved obligations.

A second boundary affects reuse. Restating PilotZeroGraph and
PlanGraphLookup by their labels checks in one flattened sequence (229
items). Each separate client resolves references (13 and 6 respectively)
then stops at `checker.definition.citation`. The [import filter][filter]
omits theorem aliases. The [module reader][mask] hides the corresponding
roots, so the [initial label lookup][lookup] can already fail for these
clients. The later [cross-module theorem guard][citation] returns the
same diagnostic. The diagnostic alone cannot distinguish the paths.
Reference resolution supplies no checked proof dependency.

## Reproduction and scope

From the Formal root use Bash, GNU tools, Rust and Cargo 1.99.1, the
processor repository with cached dependencies and the Formal history.

```sh
export UPSTREAM=/absolute/path/to/mizar-evo
CARGO_PROFILE_DEV_OPT_LEVEL=1 bash tests/parsing/subsettrans/proof-checks.sh --pilot-offsets-158
```

The launcher archives processor `6a41df21970ca98c7549e5c134069dd03f91e567`
(tree `a7b6faf6938ca1c59b02acd326bfe6d6a1c2f237`). It prints the scratch
directory with the original packages, saved controls, streams and exit
statuses. The [recipe](comparison/offsets.sh) overwrites the first-open
prefix and reuses `src/sample.miz`. Reconstruct those inputs from the
recorded cuts and edits. The author ran the original probes in stages. An initial
scratch setup omitted the second dispatch argument while preparing the
import probe. Preparation resumed there before checking the final inputs.
The launcher passes both arguments. Earlier pair, collection and
Algorithm replays keep their original drafts from #100 or earlier.

| Source under test | Direct release check | Imported kernel and release check | Single-root CLI check and verify |
| --- | --- | --- | --- |
| Collection before PlanGraphExtensional | 106/106 | 106 items, zero registration views | Both exit 0 |
| Complete mathematical singleton | 212/212 | 212 items, zero registration views | Both exit 0 |

Counts include dependencies and overlap. Direct checks flatten imports.
Imported checks use complete dependencies and the actual entry paths
inside package formal. The standalone package for each row has one root.
The full collection and the prefix including the first open claim both
stop at `subset.source.unsupported_or_inconsistent`. References resolve
for singleton, read and calls (1277, 319 and 33). These are reference
counts within each entry, separate from the 62 Algorithm citations.

All nine linked controls fail with `kernel.theorem.unproved`. They swap
coordinates, place the payload in the key domain, drop the successor
endpoint, move the zero row to one, take the empty trace, fix the
successor at n, store n instead of t, return the first successor for
a + 2 or use three for 2 + 2. Changing only the trace witness tests a
particular proof of a true statement. A refusal alone never establishes
falsity.

The entries below cover `cargo mizar check`, `verify` and `build`, each
with `--offline --locked`. Each command exits 1 with empty stdout and the
listed error following `cargo mizar: formal:`. Listing hashes include
Cargo.toml, Cargo.lock and the empty src/lib.rs. The strict listing matches
the retained [unmodified #100 run in #101][hit] exactly. The replay checks
its digest and reuses the recorded results without running that suite.

| Package | First stop | SHA-256 of sorted file checksums |
| --- | --- | --- |
| Ordinary, 10 .miz files including both the singleton and its client and the full collection | `foundation.collection_lemmas: subset.source.unsupported_or_inconsistent` | `9b8373ab4523055e53b2f8c87d987646f7adf7f2066498448f1ba1e6895402a7` |
| Strict #100, 29 .miz files | `source.parsing: kernel.definition.existence` | `f40327ae781b9b71de9590e21d2650ed0f1dd1613d0baaba547e72cbc0361c1d` |

The pin, processor, Base, verification policy and M1c/G3 criteria
are unchanged.
Formal #60 and [Base #1](https://github.com/aabaa/mizar-evo-base/issues/1)
remain open for owner review and independent audit.

[issue]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7805469734
[main]: https://github.com/aabaa/mizar-evo-formal/commit/57ead5d2d1e9c0a4fbda84a817226716aeb96534
[hit]: https://github.com/aabaa/mizar-evo-formal/blob/f1e40147225da9bca9083d6e068b1ddc502d813d/tests/parsing/subsettrans/hit.md#ordinary-and-strict-staging
[spec]: https://github.com/aabaa/mizar-evo/tree/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en
[theorems]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L46-L55
[imports]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/12.modules_and_namespaces.md#L156-L163
[means]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md#L159-L180
[correctness]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md#L303-L324
[up]: https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567
[functor]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L5854-L5898
[construction]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6145-L6163
[filter]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3815-L3821
[mask]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3873-L3885
[lookup]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3111-L3124
[citation]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3135-L3138
[handoff]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7805462299
