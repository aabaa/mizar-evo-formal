# Finite data for the importing SubsetTrans pilot

[Formal #60][owner] · [processor #30][handoff] · 2026-12-17

**Start with an empty sequence and append one zero.** That is what
[`pilot_terms`](terms.miz#L227-L498) does for row 0 in the coordinate
fixture. Reading it back tests whether a library client can distinguish
a stored empty value from a missing row.

For the [merged #74 drafts][formal] from `pilot_pair` through
`pilot_reference_terms`, the shared operations are exact natural
addition and comparison, byte access,
ordered sequence construction and lookup, products, tagged results,
record construction and selection, and equality on those representations.
The pilot can derive the rest with bounded scans. It never needs to
enumerate arbitrary sets or decide subset inclusion. The client's `c=`
and provider's `in` still occur as **unresolved bytes** at this stage.

## What exists

The [Formal pin](../../../docs/upstream-spec.md) remains O
`22d63fd0673b9b00e589ef4c363f67ca350277ec` (INIT-02/v1).
[O §20.4.1][contract] constrains the actual normal return.
[O §§20.9.2–3][mvm] give no executable body to an ordinary `equals` or
`means` functor. The following are comparison inputs only.

| Existing asset | Reuse and limit |
| --- | --- |
| Processor U [#113](https://github.com/aabaa/mizar-evo/pull/113) `8962ebb9761d506a9f892827bc17f4365a237b86` | Edition 2026 [`core`][core] supplies the implicit TG interface. Resolve primitive membership and [logical identity][tg] independently. Neither supplies a comparison routine for arbitrary values. The [Rust emitter][emitter] handles a Boolean fragment. Its call and branch machinery gives no Nat, sequence or nested pilot execution result. |
| [Base][base] `e8b18b28620e8864d9b3e2708c38e61d24ae0771` | [X-BASE 2026][xb] carries `base` 0.1.0, Boolean and subset source. [Stdlib][std] is a plan. Under [U §23.0][library], explicitly imported `std` re-exports shared `base` identities and supplies Algorithms. Keep both independent of Formal. |
| Preserved [X-REL][xr], [X-NUM][xn] and combined [X-DATA][xd] | Actual mathematical source and [representation inventory][inventory] under **2025** `evo_foundation` 0.1.0 with `miz_core`. Reconcile guards, declarations, prelude, package and lock with 2026 before consumption. No implicit alias, admission, executable bindings or change to the [capture's separate package identities](README.md#independent-expectations). |

At U, for each fixture's `pin.json`, compare every `files` entry with
`git show <source_origin.revision>:<path>` in Base and the fixture bytes in
the processor. Bytes and SHA-256 matched for 8, 10, 10 and 14 entries
respectively, including repeats. The eight X-BASE files also matched Base
above. This establishes source identity only.

## From definitions to executable operations

Use [U §3.0][values] as a migration target. Give each represented type
a validity condition and an interpretation α into the existing mathematics.
For valid inputs satisfying the guard, the actual result must be valid
and interpret to the specified value. For a decision, prove **both**
directions of “returns true iff the predicate holds”. Prove termination
and safety separately. The linked Formal and Base definitions specify values
and relations. None of the shared operations below has an admitted
executable binding for these drafts at the inspected revisions.

| Formal use | Mathematical correspondence | Smallest executable operation still needed |
| --- | --- | --- |
| [`fol_zero`, one, two, three, pair][codes] · [`pc_add`][add], offsets, IDs, loop tests | Zero is ∅. Relate [empty set and ordered pair][relations] and [finite ordinals][numeric] to [FOL naturals and graphs][graph]. Justify set guards, well-order, successor and pair injectivity. [`lib_nat_add`][sum] starts at a and takes b successors, as does `numeric_nat_add`. | Materialize zero in the right carrier, compare exact naturals, add and take predecessor of a positive length. For naturals, `i in n` tests i < n. Fixed tag alternatives use finite equality tests. Prove the [literal][literal] and nonnegative representation mappings. No wrapping or truncating indices. |
| [`pc_get`, `pc_length`, `pc_get_last_index`][pc] | [`finite_sequence` and `finite_index`][finite] require exactly the graph on 0 through n−1, with a specified range carrier. Supply that carrier and set-valued entries for `fol_sequence`. [`graph_value`][application] assumes a function graph. | Length and guarded read, with a presence test as in [`lib_at`][collections]. Last is n−1 for n > 0. Last of empty is zero. Require presence to establish `fol_value`. |
| [`src_seq1/2/3`][rows], `pc_concat`, [words](words.miz), anchor lists and tables | [`lib_concat`][collections] gives length n+m, keeps the left prefix of length n and puts right entry j at n+j. `src_slice` and `finite_slice` translate index j to lo+j on [lo,hi), including empty slices. | Empty sequence, append one value preserving the old prefix, length and indexed reads suffice. Derive literals and concat by ordered append, check slices in place. Keep duplicates. [Bytes][bytes] are naturals below 256, with exact conversion. No text normalization or UTF-8 indexing. |
| `pc_left/right`, `pc_tag/anchors/children`, [spans, tokens, nodes][rows], [FOL terms][terms] | `fol_pair(x,y)` is the Kuratowski pair. Relate both Base pair spellings under their guards. Spans, tokens and nodes are right-nested products. A three-entry sequence is an indexed graph, unlike a nested triple. | Construct and project products. Compare corresponding tags, lengths, bytes and fields recursively at the required types. Establish equality iff the interpreted values agree. Address or hash equality cannot replace this. |
| [`pilot_group`](group.miz#L116-L176) and [`pilot_head`](head.miz#L25-L48) | [LIB-01][results] tags Ok/Err with **2/3**. [X-DATA][sums] uses **0/1**. Both carry a payload. | Match the variant and convert explicitly to the Formal tag and cursor or error index. Passing through Base Ok would fail the caller's tag-2 test. [`lib_make_ok/err`][wrappers] only wrap draft functors. |
| [`SrcInput`][input], [`PilotPairResult`](whole.miz#L198-L206), [`PilotTermResult`](terms.miz#L500-L507) | Under [O §3.4][types] Structures cannot be put into set pairs. Retain named typed fields and [constructors][constructor]. | Construct and read nested records, including two distinct fields of the same type. Under [U §5][storage] justify normalization preserving every required field and ID. No mutable field update or whole-record equality primitive is needed in these bodies. |

**Represent the actual fields.** The draft uses `set` even for heterogeneous
sequences. U's standard targets include nonnegative `rug::Integer` for Nat,
`u8` for Byte and `Vec<T>` for sequences. Interpret a vector as the graph
of pairs (i, α(entry i)) for exactly its valid indices. Use typed products
for fixed slots and prove the conversions position by position. For example,
the frozen provider triple must decode to `src_seq3(id, bytes, Pair(env, origin))`.
The client pairs its own triple with the expected provider ID. Map an
absent cursor or blank table slot to ∅ in its own context. This also
denotes the empty sequence, whereas `Pair(0,0)` is a valid initial cursor
distinct from ∅. Do not assume different types imply unequal set codes.

The [P0 defaults][pc] matter even on refusal paths. `pc_get` returns the
unique value at the key, or zero for absence or conflicting values. It
does not validate the entire graph. Non-sequences give zero for length
and last, and either non-sequence makes concat zero. Non-pairs project to
zero and [non-natural addends][add] give zero. A missing first child can
already be read before the arity check in [`pilot_provider`](whole.miz#L64-L74).
Preserve reached defaults or justify an equivalent earlier refusal.
Reject malformed encodings such as duplicate wire fields before invocation.
Unsupported representations and resource exhaustion yield no Algorithm
result. This restricted execution proposal cannot establish the unrestricted
`set` contracts.

## Decisions that belong in Formal

The ten [Algorithm drafts](algorithm-checks.md#dependencies-and-imports)
still call mathematical predicates and functors in executable branches.
Under [U §11.1.6][impl], `impl` relates an Algorithm to a **functor** on
a justified domain, with actual-result equality, guards and all-execution
normal return. It cannot target a predicate. For these decisions, use
explicit Boolean Algorithms with equivalence contracts in a future
executable version. [U §20.0][execution] and [§20.2.1][conditions] require
admitted support across all executable branches. Contracts and loop
invariants alone need no runtime search for witnesses. For each scan,
prove progress by the number of remaining positions, including the
step of two over binder anchors.

1. **Bind both inputs.** [`pilot_pair`](whole.miz#L188-L234) first constructs
   the zero-match result containing D and T. For each [candidate][input],
   decide `src_input` by checking version 1, unit ordinal, hand or external
   origin, diagnostics bytes and recovery bit. Require nonempty bytes for
   the bundle, environment ID, snapshot and any external parser and adapter
   IDs. Check the exact adjacent nonempty token slices
   covering the original bytes, including trivia. Scan all [rows and links][links]
   for legal shapes, tags, detail, sorts, spans, justification rules,
   increasing in-span Code anchors, distinct earlier contained children
   and sibling order except for alternatives. Require the final Unit to span
   the source and each earlier node to have exactly one parent. A repeated
   scan suffices. No map is necessary.
2. **Check [`pc_inventory`][code].** Walk token indices in order. For each
   Code row require the next supplied ID in CD or CT to be exactly that
   index, including unanchored punctuation. Require exhaustion. This gives
   strict increase and exact coverage in both directions. [`pilot_ready`](cursor.miz#L7-L13)
   additionally requires empty diagnostics and zero recovery. Compare each
   independently frozen [binding](README.md#inputs-and-result) including
   environment and origin, distinct source IDs and the expected provider ID
   for `old.subset`. Equality alone cannot authenticate the lock or snapshots.
3. **Match in order.** Provider then client call [`pilot_prefix` and
   `pilot_apply`](cursor.miz#L97-L152) via their productions including
   [`pilot_restricted`](restricted.miz#L43-L81). Use the parent slot,
   group or head result, [gap, token, take, row and single checks](cursor.miz#L15-L81)
   and whole-unit finish. Compare actual bytes, anchors and both cursors.
   A failed take stays failed. The `*_match` relations specify the verdict,
   without requiring a second traversal to decide their existential clauses.
4. **Build both tables.** [`pilot_reference_terms`](terms.miz#L530-L562)
   requires distinct natural guard serials. It calls `pilot_pair` itself.
   Only its own `matched = fol_one` permits `pilot_terms` on those returned
   inputs. For each Var scan visible groups at even anchor positions for
   exactly one byte match. Append the [binding, open term and unary guard](terms.miz#L133-L224)
   at that node index and zero for every other node. Use the binding token
   for `fol_free`, the object or set serial for `fol_predicate_symbol`, and
   a singleton argument sequence for `fol_atom`. Preserve both inputs
   and serials on refusal. A missing or second match suppresses both tables.
   Consume only **a match and two complete tables**. The table relation
   remains a proof obligation.

## Minimal execution examples

These are the hand expectations from #75. See the [first run and open
proofs](#one-slot-execution) for the scope of the follow-up.

* **First library call.** Append zero to the empty sequence. Expect length
  one and last index zero. Lookup at 0 yields Some(0), at 1 None, although
  `pc_get` gives zero for both. Concatenating another [0] gives [0,0].
  A graph with only key 1 fails sequence formation even if that key reads
  back. Check 255 as a byte and refuse 256. Exact addition still gives
  255 + 1 = 256.
* **First record and gate.** Use [SRC-01 fields][input] in declaration order
  with values 1, id = Pair([68],0), empty bytes, Pair([69],[1]),
  Pair(Hand,0), no tokens, one core Root with span (id,0,0) and empty
  anchors, children and detail, empty diagnostics and recovery 0.
  The sole Unit covers the empty source, so `src_input` holds. The empty
  partition has no Code rows, so inventory [] holds.
  Dropping Root fails structure. Inventory [0] fails coverage. Recovery 1
  alone passes structure but fails readiness. Even the clean case fails
  the provider production because Root lacks its block.
* **Inventory with a gap.** For bytes [32,88] partitioned as Space then
  Code, require [1]. Reject [0] for naming trivia, [] for omitting the
  Code row and [1,1] for repeating it.
* **First client head.** Assuming readiness at the [fixture coordinates](README.md#predicate-heads)
  with the original bytes and CT, take b = 66, k = 18, H = [99,61],
  a = 30. CT[18] is 30 and bytes [66,70) are [32,99,61,32].
  Expect Ok(Pair(69,19)), leaving the right space. Change only a to 38,
  the next equally spelled head, and require Err(18).
* **Whole pair.** Expect [17 and 20 slots](README.md#hand-expectations-for-the-coordinate-fixture)
  with four and six Var uses. Client slots 6 and 8 retain tokens 32 and 36
  while sharing binder 17. Dropping either slot violates correspondence.
  Changing only the locked target ID to T's ID must give match zero and
  neither table. Equal guard serials violate the precondition.

## Processor comparison and handoff

[PR #74's observations](algorithm-checks.md) stand at their revisions.
O rejects syntax in six dependencies. At E (#88) even the public zero
functor blocked interface formation. N was a CLI comparison only.
**At U the zero module loads. A public Structure still blocks loading.**

| U probe | Observed result |
| --- | --- |
| [Module loader](imports.rs), import-only caller of public or private `FolZeroDef` | Both exit 0 with `references=0`. Adding a caller returning `fol_zero` still gives zero references in **both** cases. [Visibility][visibility] requires distinguishing them at use. Neither run demonstrated that check. |
| Same loader on [FOL syntax](../../../formal/fol/syntax.miz) prefixes | Import through line 251 loads with zero references. Including just `FolSignature` through line 259 gives exit 1, `load: declaration.unsupported-interface`. One [stored field][structure] in `Leaf` reproduces it. The [public interface cases][interface] include functors but omit Structures. Full FOL syntax, source syntax, source parsing, whole and terms all stop at this diagnostic. |
| [Isolated type probe](types.rs) | Object identity reaches Core with zero diagnostics and seeds. Set identity, unbound return, whole and terms each reach collection then exit 1 at `types: algorithms.unsupported_source_types`. The [bounded checker][checks] does not distinguish the two controls. No individual pilot body verdict. |
| [Cargo CLI][cli] | Both check and build exit 1 with `expected one Mizar source` on the 13-file package. |

To reproduce these 19 observations from [#74][formal] with Rust and Cargo
1.99.1, set `UPSTREAM` to the local processor repository. Run the
[probe setup](https://github.com/aabaa/mizar-evo-formal/blob/82b1a6057670cb3a5f87285f550f2aabad5223db/tests/parsing/subsettrans/probe.sh#L4-L89) through line 89 only, using U in the E
scratch slot, looping over E alone and omitting the LSP build at line 21.
This uses an archive, private targets and the processor lock as seed.
Only the probe package was new. Use the resulting `target-E/debug` binaries.

* In `input`, run `pilot-types` separately on `identity.miz`, `setid.miz`,
  `unbound.miz`, `tests/parsing/subsettrans/whole.miz` and
  `tests/parsing/subsettrans/terms.miz`.
* In `pkg` with that bin directory first on PATH, run `cargo mizar check
  --offline --locked` and `cargo mizar build --offline --locked` before
  adding files. Run `pilot-imports` on `fol.syntax`, `source.syntax`,
  `source.parsing`, `tests.parsing.subsettrans.whole` and
  `tests.parsing.subsettrans.terms`.
* Under `pkg/src`, create modules zero and hidden from `fol/syntax.miz`
  lines 8–10 (change `func` to `private func` only in hidden), leaf from
  the first five lines of `input/src/fields.miz`, and part251 and part259
  from the two prefixes. For each module m run `pilot-imports usem` with
  `usem.miz` containing only `import formal.m;` (substitute m throughout).
  For zero and hidden repeat in readzero and readhidden adding the following
  three lines after the import.

```mizar
definition
  algorithm read_value() -> set do return fol_zero; end;
end;
```

For [processor #30][handoff], exercise public Structure import and actual
nullary references, then retry linked typing and multi-source builds.
Use the [existing A-MAP, A-NUM and A-DATA work][plan] for representations,
exact addition and the first append/read case. Reuse A-STATE, A-CALL
and A-LOOP for local state, nested calls and traversal. [X-STD][xstd]
can use these examples to test the shared contracts. Formal owns the
independent decisions and refinement. The host transports values only.

Only processor probes ran at U. No linked pilot acceptance, executable
codec, Algorithm run, [E2, E4 or E5 evidence][proof] or proof follows.
Source and environment authentication, predicate and citation resolution,
guard justification, full typing, declaration prerequisites, binder closure,
independent R generation, complete P ⇒ R coverage and separate production
validity remain [open](../../../docs/migration-assurance.md#strict-subsettrans-pilot).
Keep #60 open. Neither M1c nor G3 is achieved.

## One-slot execution

For [#60 after #75][next] and [processor #30][shared], the
[comparison Algorithm](comparison/singleton.miz) ran at processor
[#116](https://github.com/aabaa/mizar-evo/commit/f4c1cf0f24d0add3400f7573e31a7bb6ea044f10).
It uses [Base Boolean][bool] and the [2026 literal interpretation][bits].
Length false denotes the empty sequence regardless of the unused slot.
Save that length as the insertion index, overwrite the nonzero slot with
zero and set length to true. Normal return requires length 1, last index
0 and raw value 0. The runtime returns only the presence bit.

| Index | Observed return | Decoding for this zero-only example | Expected `pc_get` |
| --- | --- | --- | --- |
| 0 | true | Pair(1,0) = Some(0) | 0 |
| 1 | false | Pair(0,0) = None | 0 |

Run `UPSTREAM="$HOME/mizar-evo" bash tests/parsing/subsettrans/comparison/run.sh`
from the Formal root with Rust/Cargo 1.99.1 and cached dependencies.
The [test](comparison/run.sh) uses an archive, a private target, the
processor lock as seed and the [Boolean fixture loader][loader] with a
synthetic snapshot and a fixed lexical summary for the sole Base import.
One test passed. It exercised distinct stages under development policy.

* **Checked.** The Boolean type, Core and [two-path checks][paths] accepted
  the body with one postcondition (E2) and one total-return (E4) obligation.
  Returning raw or testing against length instead of last failed E2.
  Changing the stored value, absent default, length or last failed E4.
* **Executed.** The processor's [BooleanRuntime][runtime] compiled the
  Algorithm and returned the two bits above. No shared Seq or Option
  implementation, Formal set operation or Tracer ran.
* **Proof boundary.** On a separate copy with one explicit computation,
  importing the actual return failed at `e5.profile`. [The return
  checker][e5] requires a [direct identity][profile] here. The literal
  goal exercises import only. No [E5][computation] or refinement proof.

The [original Formal draft][producer100] uses the actual `pilot_terms`
update. The Algorithm now lives in [read.miz](read.miz#L1-L24).
The proof plan uses [foundation lemmas](../../../formal/foundation/collection_lemmas.miz)
to invert the singleton graph, relate concat to append, then identify
the unique `lib_at` result from the tag and raw lookup.
Repeat the same two reads with shared bindings under A-MAP, A-NUM,
A-DATA and X-STD. Prove representation and body correspondence separately.

### Public Boolean caller

Use the [locked CLI replay](#replaying-the-two-processor-changes).
`--baseline` selects [#149](https://github.com/aabaa/mizar-evo/commit/89d537e82c50c182686f9863d20bdd937382aa26),
which requires one source for each of these packages. The default
selects [#150](https://github.com/aabaa/mizar-evo/commit/14fcd9f1ddd8d9832c33ca3fcf0e16eb9764b6d2).
Keep the original package layout on both sides.

[The two-module comparison](comparison/public.sh) keeps the earlier
one-slot body intact. [The caller](comparison/caller.miz) imports that
public Algorithm, saves its return and passes the result back. Both
modules import the same `base.boolean`. The Rust client includes the
ordinary generated library and prints both exports at each Boolean
input. Only the Mizar code performs the write, lookup and call. No
third index fits this representation. In the set-valued case the
contract excludes 2, and [the caller][caller100] checks this separately.

Returning the raw bit conflates the two results. Testing the updated
length reverses them. Storing true instead of false reaches the failure
on the occupied branch. Returning the original index in the caller
violates its own postcondition. The other controls change visibility,
the name or the argument count. Private declaration rejection alone
does not test enforcement at an importing call site.

Compare the inputs, generated Rust, observed stdout, status files and
refusal diagnostics individually. Successful Cargo stderr may contain
different scratch paths and build times. See the [#93 clarification](https://github.com/aabaa/mizar-evo-formal/pull/93#issuecomment-7791235400).

[producer100]: https://github.com/aabaa/mizar-evo-formal/blob/57ead5d2d1e9c0a4fbda84a817226716aeb96534/tests/parsing/subsettrans/singleton.miz
[caller100]: https://github.com/aabaa/mizar-evo-formal/blob/57ead5d2d1e9c0a4fbda84a817226716aeb96534/tests/parsing/subsettrans/calls.miz

### Selected set Algorithm

Use the same host and toolchain as in the [paired tests](#replaying-the-two-processor-changes).
The [selected entry](comparison/set.sh) uses processor
[#151](https://github.com/aabaa/mizar-evo/commit/438a5a1b990d46d474b07ac157242bff017098b5)
and the experimental providers and observer published in its
[PR body](https://github.com/aabaa/mizar-evo/pull/151). Obtain that
one external input with GitHub CLI before the offline build. The script
checks its SHA-256 before compiling it. No provider is installed in Formal.

```bash
export UPSTREAM="$HOME/mizar-evo" BASE="$HOME/mizar-evo-base"
TMPDIR=$(mktemp -d /data/project/formal60.XXXXXXXX) || exit 1
export TMPDIR SET_HOST="$TMPDIR/host.rs"
gh api repos/aabaa/mizar-evo/pulls/151 --jq .body > "$TMPDIR/pr151.md" || exit 1
sed -n '/^cat >.*host.rs.*<<.RS.$/,/^RS$/p' "$TMPDIR/pr151.md" | sed '1d;$d' > "$SET_HOST"
flock /tmp/mizar-full-test.lock bash tests/parsing/subsettrans/comparison/public.sh --set-151
```

Use the [producer][producer100] and [caller][caller100] archived
from #100 by [the replay](comparison/public.sh#L47-L54). Keep the imports
and contract intact. Repeat with [lines 1–23](https://github.com/aabaa/mizar-evo-formal/blob/57ead5d2d1e9c0a4fbda84a817226716aeb96534/tests/parsing/subsettrans/singleton.miz#L1-L23)
of that producer, ending before the proofs. Test ordinary check and build
separately. On each linked
graph record the reference result before invoking the selected entry.
The whole-file reference check includes proof labels. Its failure at
A1 is independent of typing the selected Algorithm. Compare both Core
and control flow dumps and the emitted bytes across the two runs.

The eight slots in emission order denote `fol_two`, `fol_zero`,
`src_seq1`, `pc_concat`, `pc_get`, `pc_length`, `lib_some` and
`lib_none`. Check the emitting symbols, arities and source anchors.
Compile once without providers to expose all eight missing names.
Then concatenate the unedited emitter output and external input.
For [0] the default and payload are both zero. Membership of the
**key** in 1 distinguishes 0 from 1. The observer compares the actual
Kuratowski pairs (1,0) and (0,0) and requires precondition failure at 2.
Switching the test to the raw value keeps the same slots and mislabels
the miss as present. Require the assertion for the miss to fail after
both raw reads. This tests the comparison providers only on this path.
It gives no verification of the providers, contracts or independent R.
See the [smaller import controls](https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7791225896).

#### What the external providers supply

At #150 the full file stopped at public interface loading. [#151](https://github.com/aabaa/mizar-evo/pull/151)
made the public lemma interfaces loadable and exposed a selected
set Algorithm checker, Core lowering and Rust emitter. It can process
the chosen Algorithm independently of the unresolved A1 proof label.
The emitter leaves eight external calls. Its code still performs the
precondition test, assignment and branch on key membership. The added
Rust provides finite set operations for this observation and checks the
returned values. It neither resolves the input AST nor generates R.

| Slot | External implementation on the observed path |
| --- | --- |
| 0, 1 | Ordinals 2 and 0 |
| 2, 3 | Singleton graph and concatenation by decoding, reindexing and encoding |
| 4, 5 | Unique raw value or zero, and decoded sequence length |
| 6, 7 | Tagged Some and None using Kuratowski pairs |

Ordinary check and build on #151 still refuse both packages containing
the set caller at `fol.syntax: name.unsupported-signature`. Selected
caller checking resolves 33 references and stops at
`subset.source.unsupported_or_inconsistent`. Keep the Boolean check,
build and observation separate.

The same script now stages the 16 unmodified source modules for
[the importing pair](README.md#whole-pair) in a separate package.
On #151, `whole`, `terms`, `reference` and `check` load 11, 13, 14 and
15 import summaries respectively. Each reports
`name.unsupported-signature` on references and
`algorithms.unsupported_source_types` on the selected set path.
Ordinary check and build also stop at the FOL signature. This is
a pre-execution test. Neither the 17/20-node pair nor a production
projection reached the Algorithms. No independent R or P ⇒ R result
can be inferred from the separate [#88 replay](comparison/receipt.sh).

### First provider refusals

The recorded #116 Boolean comparison did not execute the [provider cases](gates.miz).
The two Root fixtures span the whole input, have no children and impose no
anchor coverage. The [inventory][code] must list every Code row exactly
once in order and exclude all other rows.

| Input and supplied inventory | Expected first refusal |
| --- | --- |
| Empty bytes, Root, [] | 3 · Ready, but the provider needs one block |
| Drop Root only | 0 · Structure needs a final Unit |
| Clean empty input, [0] | 1 · No Code token exists |
| Recovery 1 only, [] | 2 · Structure and inventory hold, readiness requires zero recovery |
| Space then X, [1] | 3 · Exact inventory, still no block |
| Space then X, [0] | 1 · Space replaces the only Code token |
| Space then X, [0,1] | 1 · Extra Space token despite complete, ordered Code coverage |
| Space then X, [] | 1 · Missing Code token |
| Space then X, [1,1] | 1 · Repeated Code ID |

The file checks in this paragraph used the eight-case version of
`gates.miz` at Formal `8a26729f`.
At O both new Formal files parse separately, but all seven files under `formal/`
fail syntax, starting with FOL syntax. O also rejects the comparison's
four [2026 failure statements][fail]. At #116 all 16 Formal and pilot
files parse individually. The [local probe](types.rs) collects the three
new Algorithms at both revisions and stops at `algorithms.unsupported_source_types`.
The [#116 loader](imports.rs) stops at `declaration.unsupported-interface`
for both modules. The package CLI requires one source and even the
standalone comparison with a public Structure fails interface loading.
The local Boolean run supplies no linked typing or proof of the set drafts.

## Isolated proof checks

The [#60 proof drafts](../../../formal/proof-plan.md#foundation-and-fol)
use the existing set codes. [O §§16.1–5][open] allow a proof on an
`open` item and leave its status open. [O §13.4.1][enum] specifies
set enumeration. The drafts require membership laws for enumerated
sets and set extensionality in the linked foundation.

Run `UPSTREAM="$HOME/mizar-evo" bash tests/parsing/subsettrans/proof-checks.sh`
from the Formal root with Rust/Cargo 1.99.1 and cached dependencies.
The [probe](proof-checks.sh) uses [processor #121][direct], edition 2026,
a synthetic snapshot and [release policy](https://github.com/aabaa/mizar-evo/blob/63555d9fd9a39f7dda52fc7112894867665a5e64/crates/mizar-proof/src/policy.rs#L41-L61).
The [#79 run](https://github.com/aabaa/mizar-evo-formal/blob/508dbf30f8c75e7cc9d6e813f480fe255014f0dd/tests/parsing/subsettrans/proof-checks.sh)
used development policy. The printed directory
retains sources, stdout, stderr and exit codes. The [local checker][local]
asks the [kernel][kernel] to check a single module at a time. Concatenating
declaration blocks bypasses imports and changes declaration identities.
No admission carries over to the linked pilot. For the historical #116
run use [the script at #78](https://github.com/aabaa/mizar-evo-formal/blob/cec356c79b9f9bd4314c56e2cc91d2be90d31037/tests/parsing/subsettrans/proof-checks.sh).
The table records
[the original 19 cases at #77](https://github.com/aabaa/mizar-evo-formal/blob/6349edc10120696150882a55883f8e2f91ead200/tests/parsing/subsettrans/proof-checks.sh).

| Input | Result at #116 |
| --- | --- |
| `ops` | Checked all 24 extracted definitions from FOL syntax, LIB-01 and SRC-01. |
| `slot`, `absent`, `missing`, `outside` | Checked one additional theorem per module. Append stores the new value at the old length. An absent map key yields None and any two results there are None. For a natural index outside a sequence, `lib_at` holds exactly for None. |
| `anykey`, `nonatural`, `anyindex`, `old`, `noappend` | Removing a guard, reading the old sequence or dropping the append citation each led to `kernel.theorem.unproved`. |
| `present`, `read` | The in-domain Some step by `LibLookupDef` alone reached `kernel.theorem.unproved`. Adding [`PcGetDef`][pc] to `ops` stopped at `kernel.definition.existence`. |
| `pair`, `body`, `direct` | Checked `FolPairDef` alone. Adding the authored open `PlanPairInjective` with its proof stopped at `subset.source.unsupported_or_inconsistent` before kernel checking. A separate direct attempt with `by FolPairDef` reached `kernel.theorem.unproved`. |
| `ordered`, `uncited`, `swapped`, `bridge` | Checked injectivity at the same set guards using [Base's two definitions][relations] from the X-DATA fixture. Omitting `UnorderedPairDef` from the citations, swapping the conclusions and trying to identify the two constructors each reached `kernel.theorem.unproved`. |

The [lookup definition](../../../formal/foundation/collections.miz#L87-L99)
requires a witness for Some. At key 0 in `[0]`, the stored zero is such
a witness. Returning None here would contradict tag separation. By
contrast, the non-transitive index `{1}` lies outside the empty domain
but fails the natural-number guard of `lib_at` even for None. Appending
zero to the empty sequence creates a row at 0 that the old sequence lacks.

Base constructs the inner sets as `unordered_pair(a,b)` and
`unordered_pair(a,a)`. The correspondence proof must identify these
with `{a,b}` and `{a}` and justify reversing the outer enumeration.
The [kernel rule][ordered] recognizes a
specific ordered-pair construction. The checked comparison supplies no
proof of Formal's injectivity statement. None of the failures establishes
a counterexample. These isolated checks do not prove the five foundation
targets, the seven example judgments or the [singleton derivations][producer100].

### Prefix and append controls

The [sequence arguments](../../../formal/foundation/collection_lemmas.miz)
use [exact domains](../../../formal/fol/syntax.miz#L193-L235) and the
[append relation](../../../formal/foundation/collections.miz#L47-L55).
The probe extracts five defining clauses from [Base][relations] at the
X-DATA fixture revision, omitting property declarations. The following
cases specify the expected distinctions. See [Migration](../../../README.md#migration)
for results.

| Step | Reason and counterexample |
| --- | --- |
| `prefix`, `short` | A sequence gives a graph on its original domain. The shorter natural has set members. For `[1]` and length 0 the original graph has an extra row, so it cannot serve unchanged. |
| `cut`, `uncut` | In the successor proof the old part of a subset A is A ∩ n. For A = {n} this is empty. |
| `adjoin`, `lost` | Union with the unordered pair (t,t) keeps every old member. Taking just {t} loses 0 when A = {0} and t = 1. |
| `restrict`, `norange` | For Base pairs, intersection with m × V tests both coordinates. With R = [1], m = 1 and V empty, key 0 alone cannot retain the row. Using this for Formal requires a covering V, exclusion of junk and constructor correspondence. |
| `rows`, `reversed` | With Base pairs the new row has key n and payload x. Appending 1 to the empty graph distinguishes (0,1) from (1,0). |
| `keep`, `anyslot` | With Formal pairs and the stated injectivity instance, membership at i ≠ n is unchanged. At i = n the empty graph gains its first row. |
| `last`, `stale` | With the same-key injectivity instance, a candidate row at n absent from R can only have the appended payload. If R already contains (0,1), adjoining (0,0) retains (0,1). This R violates the old domain 0. |

The two open bodies are also submitted separately after the 24 declarations,
without their imported modules or earlier proof dependencies. Failure before
kernel checking gives no verdict on the argument. For successful inputs the
probe checks the entire returned local theorem identifier. Substituting the
output for `Absent` in place of `Row` must fail even though both modules
have the same 24 definitions and one theorem in the same position.
With `bash -O nocasematch` the same `Row` output must still fail for
`row` under [O §2.6](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/02.lexical_structure.md#L293-L300).

### Base witnesses and replacement

The [direct probe](comparison/direct.rs) follows [local source intake][direct]
on import-free files. It requires the edition-bound frontend witness and
passes the source and declaration environment to the same local
checker. It skips public interface construction. Compare `loadfol` with
`fol` and `loadrelations` with `relations` on identical bytes.
The Base input is the complete [X-DATA relations file][relations],
including properties and registrations, in the scratch 2026 module.
The script checks its source digest and the returned identities of all
23 items (lines 3–25 of `relations.out`) in each successful client that
uses the complete relations module.
The 2025 package remains unlinked. See [Migration](../../../README.md#migration)
for the results.

| Input | Independent check |
| --- | --- |
| `fol`, `circular`, `unbound` | Use the [whole FOL-01 file](../../../formal/fol/syntax.miz). In its first definition the new zero cannot define itself. In the sequence definition the length is n, with no binder for `missing`. See [the earlier scope controls](../../../docs/semantic-checking-reproduction.md#expectations-derived-from-s). |
| `replaceops`, `openreplace`, `replace` | Append the definitions from integers, collections, data and the example prelude without imports. Submit [the existing invalid replacement](../../../formal/foundation/examples.miz#L24-L26) with the old `open` modifier restored, then verbatim. Replacing at 0 requires 0 ∈ ∅. `emptyliteral` isolates the smaller valid goal `theorem NoMember: for x being object holds not x in {};` under [O §13.4.1][enum]. |
| `outofrange`, `anyreplace`, `emptylength`, `allow` | [LibReplaceDef](../../../formal/foundation/collections.miz#L78-L85) rules out every key outside the domain. Dropping the guard would forbid even changing [1] to [2] at 0. Substitute Base's `empty_set` **only for the length** and cite its membership law. The positive replacement claim at that length is false. Transfer needs `fol_zero = empty_set`. |
| [Adjoin and Intersect](comparison/witnesses.miz#L7-L17) | Exhibit the sets in the existential statements. The old member and top-only examples above distinguish `dropold` and `keeptop`. |
| [RangeCut and RangeWitness](comparison/witnesses.miz#L19-L31) | For R = [0,1] and m = 1, the product alone contains (0,1), absent from R (`cross`). For R = [1] the row (0,1) has key 0, and key 1 cannot witness that value (`wrongkey`). |

Two **valid** steps test the limits of the checker. `usewitness` appends
the [Covered claim](https://github.com/aabaa/mizar-evo-formal/blob/a27fc7ea7d0b6b1305785ce86089969cc2b9355f/tests/parsing/subsettrans/comparison/witnesses.miz#L159-L169) after RangeWitness.
It universally quantifies the local R and replaces the proof block with
a citation of RangeWitness and [GraphRangeDef](https://github.com/aabaa/mizar-evo-base/blob/34f59e1bc38fc75ecb254069abfc86c12578d6de/foundation/src/relations.miz#L68-L76).
`covered` removes the redundant range condition from RangeCut and adds
the range citation. Every old pair supplies its own key. In `witnesses`
the full draft follows the Base relations, ops and pair comparison definitions with imports removed.
The draft uses pair agreement and the graph hypothesis to obtain witnesses
of static type `set`. In [#121 §§3.4–3.5](https://github.com/aabaa/mizar-evo/blob/63555d9fd9a39f7dda52fc7112894867665a5e64/doc/spec/en/03.type_system.md#L202-L215)
all TG objects are sets. Implicit widening between the two static types
goes from `set` to `object`.
No necessity claim follows from a refusal.

### Replacement at length zero

For [processor #135](https://github.com/aabaa/mizar-evo/commit/7ab6fa40d09472b44a0d5cef45a61da711a5683a)
run `UPSTREAM="$HOME/mizar-evo" bash tests/parsing/subsettrans/proof-checks.sh --local-135`.
This selects 14 direct local cases. The default still exercises #121.
Both use identical bytes for `replace`. No Base definition or open theorem
enters that module. [LibReplaceDef](../../../formal/foundation/collections.miz#L78-L85)
requires i ∈ n. In the [original claim](../../../formal/foundation/examples.miz#L24-L26)
both are [fol_zero](../../../formal/fol/syntax.miz#L8-L10), which has no
members by [O §13.4.1][enum]. The cited predicate axiom gives the
guard by [O §9.9.3](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L433).

* Require all 105 definition identities followed by the checked theorem
  at owner 105. Dropping `not` in `positive` gives a false replacement.
  In `nozero` and `noreplace` delete just the named zero or replacement
  citation. The mathematics stays true. These two checks test whether the
  remaining citation suffices. All three collect 106 and reach
  `kernel.theorem.unproved`. The restored `open` stops at source intake.
  The empty literal alone now checks.
* For `fromrow`, use the given key i as the range witness. At R = [1],
  x = 1 is in the range and i = 0 is absent (`keyasvalue`). Therefore
  `covered` can omit the range conjunct. Removing old membership in
  `cross` admits the spurious pair above. The two positive cases check
  and the two false claims reach the kernel and fail.
* Direct attempts on PlanSequencePrefix, PlanSatAdditionCorrespondence
  and the reversed and past-end slices remain unproved. These checks
  require more than a single row witness or empty-set nonmembership.

The [search below](#direct-attempts-on-the-foundation-statements) can use
the same #135 workspace. Its larger citation list is a separate attempt
on the same theorem and earns no additional closure.

### Sequence proofs and Base correspondence

The [three sequence theorems](../../../formal/fol/syntax.miz#L369-L387) use the
original [graph and sequence laws][graph]. The direct check takes the
**entire source file** as `sample`, without removing imports or appending
premises. The comparison uses #121's built-in TG basis. See
[Migration](../../../README.md#migration) for results. The
[original case split](https://github.com/aabaa/mizar-evo-formal/blob/0fec839a4d9e8377b654b888cd735840de3d777a/formal/foundation/collection_lemmas.miz#L153-L213)
uses [O §15.6.2](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/15.statements.md#1562-case-analysis-case).
Use that revision for the historical intake refusal.

| Check | Mathematical reason and control |
| --- | --- |
| `fol`, `wrongdomain`, `anylength` | Sequence gives a natural length and graph. The graph requires each domain member to be a set. At the same length choose P = R. For [1] the domain is {0}, different from the graph containing the pair (0,1). The same graph also fails at length zero. |
| `absentresult`, `presentnone` | In [the absent branch](../../../formal/foundation/collection_lemmas.miz#L307-L310), quantify the map premise and cite [LibLookupDef](../../../formal/foundation/collections.miz#L94-L99). Witness None and characterize every candidate by equality with it. `presentnone` replaces `not k in A` with `k in A` and keeps the conclusion. At key 0 in [0], Some(0) refutes the claim that None is the unique result. See [Migration](../../../README.md#migration) for proof status. |
| `forms`, `swapkey` | [PairForms](comparison/witnesses.miz#L35-L40) compares both enumeration equations in the same order and gives the X-REL equation. Base's [X-NUM constructor][numeric] and [X-DATA predicate][finite] are extracted unchanged. For i = 0, x = 1, replacing {i} by {x} reverses the code. |
| `EmptyGraphAgreement`, `extrakey` | Empty satisfies both graph descriptions. No pair can witness a key or a value, so the domain and range are empty. A singleton domain is impossible. |
| `EmptyCut`, `uncropped` | The product has no left coordinate. Even a junk object in R is excluded. Keeping R would retain that object. At the empty length the sequence condition reduces to naturalness. |
| `EmptyReads`, `anyobject` | [The read laws](comparison/witnesses.miz#L71-L78) retain the distinct guards. For index {1}, length zero and result None, lookup succeeds mathematically but indexing fails because {1} is not transitive. |

The last three checks use all of [relations][relations] followed by the
24 `ops` definitions. The result for each law is a separate local check.
These #121 targets isolate missing steps. Use the same rules
for arbitrary identifiers and inputs, including invalid variants.

* **M-DEF.** `form` proves the pair equation by its definition. Adding
  only `open` or using an ordinary `proof` block in `openform` and
  `blockform` stops before the kernel with
  `subset.source.unsupported_or_inconsistent`. These are separate source
  forms under [O §§16.1–5][open]. An open item must retain its status.
* **M-DEF.** `emptyliteral` and `singletonmember` ask for the empty
  and singleton laws, including `theorem Hit: for x being set holds x in {x};`.
  `zeroagreement` uses just FolZeroDef and EmptySetValueDef.
  `samecode` asks for equality of two applications with identical
  right sides ([O §10.3](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md#1031-explicit-definition-equals)).
  All reach `kernel.theorem.unproved`. The equations in `forms` do not
  give a checked equality transfer. The same diagnostic for
  `emptynatural` and `emptyfinite` leaves the read guards open. The
  empty sequence should enumerate the empty set. For naturalness
  one needs that every subset of the empty set equals `fol_zero`.
* **X-REL with M-DEF.** `correspond` checks the existing
  `finite_pair_correspondence` goal with the two Base pair constructors
  and unordered pair. It reaches `kernel.theorem.unproved`, as does
  `usewitness` for range introduction. The [pair equality](comparison/witnesses.miz#L42-L46)
  needs both singleton and doubleton membership, then extensionality.
* **S-IMPORT.** `loadfol` and `loadrelations` stop at
  `declaration.unsupported-interface` and `declaration.unsupported-notation`
  respectively. See the [Structure reproducer](#processor-comparison-and-handoff).
  Require the original public identities, compatible editions and linked
  checking before transferring any Base result.

`matches_result` checks SHA-256 over the exact ordered prefix of item
IDs, then compares each remaining theorem ID in full. To inspect
a digest, compare the identifiers to source order and run
`sed -n '3,26p' slot.out | sha256sum` for the 24-item example. Check
block positions separately from item counts. Swapping two definitions,
changing `fol_zero` to `Fol_zero` or swapping the first two FOL theorem names
must fail without changing counts. These digests bind identifiers only.

### Absent reads and slice bounds

The `reads` and `slices` cases use the entire FOL syntax file followed by
the integer, collection and data files. Remove only their imports. Append
the [collection lemmas](../../../formal/foundation/collection_lemmas.miz#L9-L59)
before the first open declaration for `reads`. For `slices` append the
complete [SRC-01 definitions and lemmas](../../../formal/source/syntax.miz)
and the [example before the first fixture](../../../formal/source/examples.miz#L5-L10),
again omitting imports. The probe pins both inputs by SHA-256 and checks
the ordered identifiers including the three earlier FOL theorems in each
prefix. It copies the new proofs verbatim. See [Migration](../../../README.md#migration)
for the distinction between local and linked checks.

| Inputs | Reason and counterexample |
| --- | --- |
| `reads`, `readhit`, `readjunk`, `badmap` | Outside n, the present branch is impossible in [indexing](../../../formal/foundation/collections.miz#L38-L46) and [lookup](../../../formal/foundation/collections.miz#L94-L99). For each valid input take None and use the same branch to identify every other result. Conversely the witness itself supplies the guards. At key 0 in [0] the value is present. Index {1} fails naturalness even on the empty sequence. A finite empty domain with a junk row fails [the map guard](../../../formal/foundation/collections.miz#L87-L99). |
| `oldvalue` | [Replacement](../../../formal/foundation/collections.miz#L78-L85) requires two sequences on n, a key in n and the new value in the output graph. Changing [1] to [2] at 0 refutes the same claim about the input graph. |
| `allowmiss`, `naturalkey` | A result different from None excludes the missing branch in both read definitions. In the empty map at key 0, None gives no membership. A map with sole key {1} and value 0 returns Some(0) there. That key is not transitive, so the index guard cannot be transferred to map lookup. |
| `untyped`, `extend` | Outside n the graph of a sequence already satisfies the graph clause of [LibMapDef](../../../formal/foundation/collections.miz#L87-L99). Lookup still requires a finite domain. Indexing still requires a natural key. The empty sequence at index {1} refutes removing the latter guard. At 0 it permits a read of None but no replacement. |
| `reversepair` | A non-None read gives a sequence and an in-domain key. For replacement by the original graph, preservation of every other row is reflexive. In [1] at key 0 the graph contains (0,1) and lacks (1,0). |
| `stalerow`, `undo` | After writing 2 at 0 in [1], the output [2] keeps every other row. The proposed value y must occur at that key in the proposed output. For y = 2 it occurs only in [2]. Repeating the write on [2] cannot yield [1]. |
| `slices`, `stricthigh`, `noeof` | [The slice definition](../../../formal/source/syntax.miz#L363-L372) requires a [byte sequence](../../../formal/foundation/data.miz#L12-L17), hence an exact graph. The two endpoint tests allow equality. On [0] both [0,1) and [1,1) are valid with the matching payload. The latter has no byte comparisons. |
| `interior`, `endsuffix` | For [i,i) the upper bound gives i ∈ n or i = n. For [i,n) the endpoint order gives the same alternative. On [0], [0,0) refutes dropping the outside guard. The empty suffix [1,1) refutes concluding i ≠ n. |
| `tokencount` | [Token partitions](../../../formal/source/syntax.miz#L386-L405) require the source identity and byte sequence independently of token count. With [the example identity](../../../formal/source/examples.miz#L12-L15), one Code token can span both bytes of [0,0]. Its token graph has domain 1 and its byte graph has domain 2. |
| `natural`, `nocite`, `openslice` | At l = 1 on [0], the empty slice exists. For nonnatural l the start guard fails before any byte comparison. Dropping the [definition citation](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#1651-simple-citation) leaves a true claim without that justification. Restoring [open status][open] tests intake separately. |

For the [two empty slices](../../../formal/source/examples.miz#L123-L136) and
[reversed slice](../../../formal/source/examples.miz#L33-L55),
replace the nonnatural example in `slices` by one original formula at a
time. The direct retries use only the slice definition, bounds, end
position and [numeral definitions](../../../formal/fol/syntax.miz#L8-L18).
They omit the proof blocks. Under [O §13.4.1][enum],
1 = {0} and 2 = {0,1}. The empty interval at 1 is valid on [0].
At 2 the upper bound fails since 2 is neither 0 nor 1. Reversing
[0,1) fails the order test since 1 ∉ 0 and 1 ≠ 0.

For [the version and diagnostic claims](../../../formal/source/examples.miz#L359-L371),
use the same local prefix and drop only `open` from the selected declaration.
[SrcInputDef and SrcS0InputDef](../../../formal/source/syntax.miz#L560-L593)
require version one and empty diagnostics respectively. The contrapositive
in each case needs no constructor, fixture or interpretation of a diagnostic.

To isolate the existing statement from all new lemmas, build the same input
from [#81](https://github.com/aabaa/mizar-evo-formal/commit/23ff2d65dadbbb83ee61a7d9de067dcc32070008)
and append just the current example. Use a fresh directory next to the
other captures under W, the path printed by the proof probe.

```bash
base=23ff2d65dadbbb83ee61a7d9de067dcc32070008
mkdir -p "$W/solo/src"
{
  git show "$base:formal/fol/syntax.miz"
  for f in formal/foundation/{integers,collections,data}.miz formal/source/syntax.miz; do
    git show "$base:$f" | sed '/^import /d'
  done
  sed -n '/^theorem SrcNonnaturalEmptySliceInvalid:/,/;$/p' formal/source/examples.miz
} > "$W/solo/src/sample.miz"
(cd "$W/solo" && ../target/debug/direct sample >out 2>err)
```

Before Bash reads the lines, `matches_result` compares the original bytes
with a stream stripped of NULs and checks the last byte for LF. With
`nocasematch` on and off, reject a correct final Row identifier followed
by NUL and `extra` before LF. Also reject removal of just the final LF.
The unmodified output must pass in each mode. On a refusal compare
both streams in full, including whether collection was reached. On
success require empty stderr. Appending an extra line to either stream
of `presentnone` or adding diagnostics to `slot` must fail.

### Addition and append in the SAT encoding

The [three encoding arguments](../../../formal/fol/encoding_lemmas.miz#L7-L91)
compare the same finite operations used by the pilot. The [default probe](proof-checks.sh)
adds [addition, append and path](../../../formal/fol/encoding.miz#L28-L50)
and the [two order predicates](../../../formal/fol/encoding.miz#L84-L100)
to the 24 local definitions in `ops`. For `satadd` and the two proof
blocks, remove only `open` from the selected item. The two `try-PlanSat…`
cases replace the blocks with direct definition citations. No open result
enters any check. See [Migration](../../../README.md#migration) for status.

* Compare [LibNatAddDef](../../../formal/foundation/integers.miz#L6-L15)
  with SatPlusDef under [O §9.9.3](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L433)
  and [§14.4](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L327-L399).
  Either direction uses the same trace D (called T on the SAT side)
  and length n. For each i in b reuse the very same j, x and y.
  At b = 0 both endpoints address row 0 even though there are no steps.
  In `satsteps`, compare the actual endpoint and step clauses separately
  at fixed arbitrary witnesses. The quantifier scopes still need checking
  in the original equivalence.
* [LibAppendDef](../../../formal/foundation/collections.miz#L47-L55)
  requires agreement in both directions at old indices. SatAppendDef
  only copies rows forward. The old graph fixes its length and provides
  a value y at every old index. The child has y there, so any child value
  x there equals y. The converse uses the supplied bit guard. Appending 2
  to the empty sequence is a library append but cannot be a SAT edge.
* For the child argument, recover the old bit at each prior key and
  identify the final value with the appended side. The exact domain
  excludes junk keys. The parent length belongs to its successor, so the
  proper extension branch orders the child first even when the parent
  is empty. No comparison of differing bits is needed.

| Local check | Change and counterexample |
| --- | --- |
| `Endpoints`, `wrongend` | For 0 + 1 = 1 take D = [0,1], n = 2. Requiring a at index b substitutes 0 for 1. |
| `Step`, `wrongstep` | In that trace take i = x = 0 and j = y = 1. Reading y at i repeats the wrong index. |
| `CopyBack`, `anycopy` | Once x = y, the old row transfers by equality. At key 0 of [0], y = 0 gives no row for x = 1. |
| `Last`, `oldlast` | Appending 1 to [] puts the row at key 0 in [1]. The old graph lacks it. |
| `NewBit`, `anybit` | On the same edge, x = side implies x ∈ 2. An arbitrary x could be 2. |

For the smaller quantifier control, `binders` defines two predicates by
`ex x being set st x in A` and `ex y being set st y in A`. Any member
witnesses both. In `spelling` both use x. In `shared` the second predicate
calls the first. Negating that call in `complement` breaks equivalence
even at A = ∅. These controls never replace the addition definitions.

### Public import controls

Run `UPSTREAM="$HOME/mizar-evo" bash tests/parsing/subsettrans/proof-checks.sh --imports`
from the Formal root with the same toolchain and each comparison commit
available in the Git repository named by `UPSTREAM`. Repeat with
`--imports-131` in place of `--imports`. The [comparison](comparison/imports.sh)
uses the same synthetic snapshot for #130 and #131. Under
[O §§12.3–12.5](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/12.modules_and_namespaces.md#L125-L221),
relative imports select siblings or parents and definitions are public
by default. [§12.6.1](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/12.modules_and_namespaces.md#L227-L232)
requires opaque imports. Keep loader, reference resolution, candidate
collection and checking separate. The [collector](https://github.com/aabaa/mizar-evo/blob/4d4e483c3df3d13a1830545103b4cd5686995f00/crates/mizar-checker/src/source_sequent.rs#L2681-L2809)
reads producer sources. The [release check](https://github.com/aabaa/mizar-evo/blob/4d4e483c3df3d13a1830545103b4cd5686995f00/crates/mizar-proof/src/status.rs#L66-L100)
calls the kernel and returns visible registration identities only.
The printed symbols and zero-based citation indices come from the
collector. Neither output certifies a linked client theorem.

* Compare `formal.source.examples`, its prefix before the first fixture
  (`solo`) and `formal.source.syntax`. Removing `as FolSyntax` gives two
  imports ending in `syntax`. Check references separately on `solo`.
  To isolate a producer with imports, define zero in one module,
  import it to define one, then import that module to state x = x.
  [Processor #131](https://github.com/aabaa/mizar-evo/blob/61f80a30e885199a9f50d280357ab89986067b95/crates/mizar-checker/src/source_sequent.rs#L2702-L2781)
  constructs a separate import environment for each module. Compare
  x = 1 for every x (take x = 0) with a reference to `fol_zero`.
  The client imports one directly. Its producer uses zero without
  re-exporting it under §12.4. Distinguish the unavailable name from
  a well-scoped false claim.
* Put [FolSubsetDef](../../../formal/fol/syntax.miz#L179-L183) and
  `theorem Test: for A being set holds fol_subset(A,A) by FolSubsetDef;`
  in one file. Each member of A belongs to A. Move only the definition
  to `sub.miz` and import `.sub`. Omit the citation in a third input to
  distinguish label handling from predicate use.
* Split `slices` after line 168 (36 functors) or 177 (also the first
  predicate). Rejoining without the inserted import must restore the
  exact input. In the first split check that citation 170 identifies
  the consumer's `src_slice`. Repeat with `natural` and `nocite` to test
  rejection after collection. Both cuts change declaration identities.
  Finally split immediately before `SrcNonnaturalEmptySliceInvalid`
  (line 1381). Its entire definition context now comes from one producer.
  This isolates the citation without any earlier import in that producer.
* Run [integers](../../../formal/foundation/integers.miz) and its exact
  prefix through `LibNatAddDef`. Both import FOL syntax directly. In two
  smaller definitions change only the body from `n = fol_zero` to
  `fol_natural(n)`. Both names are public. The former is a functor and
  the latter a predicate.
* Keep `import .producer;` and the theorem ∀x. x = x unchanged. Append
  [FolSignature](../../../formal/fol/syntax.miz#L252-L259) to the
  [zero producer](../../../formal/fol/syntax.miz#L8-L10). Neither declaration
  is needed for reflexivity. Check the same three items locally as well.
  See [Migration](../../../README.md#migration) for the results.

### Linked source proofs

Run the following from the Formal root with the same offline build setup
as the [isolated checks](#isolated-proof-checks). This option skips the restriction
and prefix construction attempts. The printed directory retains each
client, both streams, status and the original dependency tree.
See [Migration](../../../README.md#migration) for current counts.

```bash
UPSTREAM="$HOME/mizar-evo" bash -O nocasematch tests/parsing/subsettrans/proof-checks.sh --source-140
```

[Processor #140](https://github.com/aabaa/mizar-evo/commit/829b6604f4c747c5a181864d03923f2c3645eada)
is a comparison under release policy with built-in TG, a synthetic snapshot
and a scratch edition 2026 package. The probe lock SHA-256 is
`807271eafb4d5b5cf9871195f23a39cff71127412f6d274c76614ff7d3c52d02`.
[O §§12.3–5](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/12.modules_and_namespaces.md#123-import-statements)
govern import scope and visibility. Under [§16.5.1](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#1651-simple-citation)
a definition label supplies its defining axioms. The pending predicate
notation and syntax failures at O still preclude a pinned proof.

The [probe](comparison/imports.sh) loads each entry in its original path
through the locked resolver. It copies complete dependencies. For current examples
and collection lemmas, take the prefix before the first `open theorem`.
The historical checks stop at the original boundaries, including
`cprefix` immediately after LibPrefixAtZero. Each run
restores the file before checking another entry.
The [collector](https://github.com/aabaa/mizar-evo/blob/829b6604f4c747c5a181864d03923f2c3645eada/crates/mizar-checker/src/source_sequent.rs#L2973-L3075)
follows public definitions in their own scopes. The
`collection_lemmas` import contributes no rows to the replacement proof.
Its prefix constructor is private.
In the linked runs no open proposition or local copy of an imported
definition supplies a premise.

1. Check the exact collected sequence with [Kernel check_definitions](https://github.com/aabaa/mizar-evo/blob/829b6604f4c747c5a181864d03923f2c3645eada/crates/mizar-kernel/src/checker.rs#L5332-L5356).
   A failure here precedes policy replay.
2. The [release check](https://github.com/aabaa/mizar-evo/blob/829b6604f4c747c5a181864d03923f2c3645eada/crates/mizar-proof/src/status.rs#L66-L104)
   rebuilds the sequence and checks it again. It returns zero registration
   views. The theorem IDs below come from the sequence checked in step 1.
3. Match each prefix digest and the complete successful transcript,
   including schema, basis, module paths, ordered IDs, citation indices
   and scoped proof steps.
   For each refusal compare exact progress, diagnostic and exit status.
   Check whole files separately.

| Entry and case | Expected evidence and controls |
| --- | --- |
| [formal.source.examples](../../../formal/source/examples.miz#L1-L111) · `sprefix` | 198 items. Row 190, theorem 0, cites row 170 (`formal.source.syntax.src_slice`). The natural start guard rules out the slice even at equal endpoints. At l = 1 on [0], the empty suffix is valid (`snatural`). Neither `SrcUnitDef` (`swrong`) nor a missing label (`smissing`) supplies that guard. The first two reach the Kernel. The missing label fails at citation lookup. |
| [formal.foundation.examples](../../../formal/foundation/examples.miz#L1-L27) · `fprefix` | 109 items. Row 108, theorem 4, cites rows 83 (`formal.foundation.collections.lib_replace`) and 0 (`formal.fol.syntax.fol_zero`). The intact block now precedes the open examples. `fpositive` asserts 0 can be replaced at length zero. `fnozero` and `fnoreplace` each remove one citation from the true theorem. |
| [formal.foundation.collection_lemmas](../../../formal/foundation/collection_lemmas.miz#L1-L73) · `cprefix` | 98 items. Row 97, theorem 6, takes `fol_zero` as the graph. Every domain and row condition is vacuous. Choosing R instead (`cbad`) fails for R = [1]. Dropping m = 0 (`cany`) would require a sequence of length 1 even for empty R with no old row to copy. The broader `--proofs-140` run includes the local `zero` and `oldgraph` cases. |

Indices are zero-based. Rows 97 in `cprefix` and 194–195 and 197 in `sprefix`
have empty top-level citation lists. Read their `steps` lines instead.
The first 190 items of `sprefix` also form the complete
[syntax entry](../../../formal/source/syntax.miz). In `wrongdomain`
`SrcTokenSource` demands the token graph on the byte domain. One Code
token spanning two bytes refutes this. The complete [RUP entry](../../../formal/fol/rup.miz)
ends with satisfiability. In `unboundvaluation` an unbound name replaces
the witness g at the call. This tests name checking before the Kernel.
In [FOL binding](../../../formal/fol/binding.miz#L277-L291), `unboundcompose`
substitutes an unbound name for the composed graph C at the final
substitution check. Load the complete semantics, encoding, encoding lemma
and SAT composition files separately.
A refusal before collection gives no verdict on the SAT proof or precise
cause in the dependency chain.

#### Two singleton witnesses

Under [O §13.4.1](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md#1341-set-enumeration)
and [§15.4.4](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/15.statements.md#1544-witness-introduction-take),
taking {0} exhibits a set equal to 1 containing 0. Under 1 = 0,
taking 1 would then exhibit a set equal to 0 containing 0.
[Zero is empty](../../../formal/fol/syntax.miz#L8-L14), so this rules out
the equality. Each block supplies both witnesses. Neither relies on an
imported theorem artifact.

| Row | Projected condition | Counterexample to the altered claim |
| --- | --- | --- |
| 194 · `SrcReversedSliceInvalid` | [Slice order](../../../formal/source/syntax.miz#L363-L372) would give 1 ∈ 0 or 1 = 0. Both fail. | `seof` changes [1,0) to [1,1) in both the claim and the projection. The empty suffix of [0] at EOF has length 0 and 1 + 0 = 1. |
| 195 · `SrcExtraDetailInvalid` | [Every core shape](../../../formal/source/syntax.miz#L442-L448) requires detail 0, but the given variable has detail 1. | `splain` changes the detail to 0 throughout. The variable has one anchor and no children, so its shape is valid. This tests no token lookup. |

`sempty` takes the empty set for the singleton. `snoone`, `snozero`,
`snoorder` and `snodetail` drop one definition citation each. These edits
keep true statements and break the arguments. `sbadlabel` instead fails
at citation lookup within the detail proof.

#### Empty token table

The [partition definition](../../../formal/source/syntax.miz#L386-L405)
requires both lengths to be zero or requires first and last spans.
With T = ∅, every token lookup would require
a pair in ∅. Thus the span alternative fails. Conversely, given an
identified byte sequence of length zero, take token count zero. Its
naturalness comes from the byte sequence. The empty graph on that
domain is total and single-valued, and all row and adjacency checks
are vacuous. [SrcEmptyTokenTable](../../../formal/source/examples.miz#L81-L89)
at row 196 keeps both input guards. The client imports
[foundation data](../../../formal/foundation/data.miz) directly to name
`lib_byte_sequence`.

| Removed condition | Counterexample to the reverse direction |
| --- | --- |
| `anylengthtokens` drops n = 0 | The identified byte sequence [0] needs a token. |
| `anybytes` drops byte sequence validity | For n = 0 and a valid identity, [0] has an extra row. |
| `anyid` drops source identity | At length zero take empty bytes and id = ∅. A source pair has a member. |

In [SrcMissingTokenInvalid](../../../formal/source/examples.miz#L90-L109),
coverage of [0] by ∅ would force 1 = 0. Taking 1 as a set equal to
zero containing zero contradicts emptiness. Row 197 directly cites
the token, range, row, value and zero definitions in the second block.
In `scode` replace the empty token table in all three calls with [one Code row](../../../formal/source/examples.miz#L154-L157).
It spans [0,1) with payload [0] and the same identity. This is a valid
structural partition regardless of lexical acceptance. `snorange`,
`snorow` and `snovalue` omit one definition on the path to membership.
The positive partition example itself remains open.

Repeat the prefix, both earlier mutations, the broken justifications,
bad label and seven token controls as `local-*`. Concatenate the same
complete dependencies in the order used for [slices](#absent-reads-and-slice-bounds)
and the whole client prefix with imports removed. Check all 198 local
identifiers independently of the linked transcript.

#### Option, Result and natural integers

Run `UPSTREAM="$HOME/mizar-evo" bash -O nocasematch tests/parsing/subsettrans/proof-checks.sh --source-143`
from the Formal root. [Processor #143](https://github.com/aabaa/mizar-evo/commit/ed81b37db0f9940f39bac594e9447489661e2da9)
compares [quantified bodies](https://github.com/aabaa/mizar-evo/blob/ed81b37db0f9940f39bac594e9447489661e2da9/crates/mizar-kernel/src/checker.rs#L6176-L6198)
up to bound variable renaming. The package, release policy, probe lock
and trust boundary are the same as for #140. Both runs retain the
109-item replacement prefix. Only the #143 run also checks `values`,
the [original prefix through NaturalIntegerInclusion](../../../formal/foundation/examples.miz#L1-L118),
and the following controls. The printed directory records the actual
commit in `processor.rev`. The full entry still stops at intake.

The [Option and Result definitions](../../../formal/foundation/collections.miz#L6-L36)
require membership of the payload in the corresponding carrier.
None needs no payload. For Some(0) take 0 in {0}. For Ok(0) and
Err(1) take 0 and 1 respectively. In each Result judgment the other
carrier is empty. Row 109 names the Some branch. Row 110 checks its
equivalence inside the Option disjunction and uses the three witnesses.
These judgments do not establish pair injectivity, tag separation or
a read after append.

For any natural n, [the positive representation](../../../formal/foundation/integers.miz#L39-L57)
is n itself. At n = 0 take n as the natural equal to the negative
representation. Otherwise n witnesses the nonzero magnitude in (0,n).
Row 111 names the latter branch. Row 112 checks both cases under
[O §10.12](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md#1012-logic-encoding-details).
The two example predicates merely name subformulas. Each equivalence
is proved in its own block. Neither integer arithmetic nor correspondence
with MML follows.

Check all 113 rows, including the scoped citations in `steps 110` and
`steps 112`. For `local-values` concatenate FOL syntax, integers,
collections, data and the same prefix without imports. The two modes
reject each of these edits at `kernel.theorem.unproved`.

| Cases | Reason |
| --- | --- |
| `nooption`, `badok`, `baderr` | Remove the Some carrier or exchange the success and error carriers in the goal. The constructor's own carrier is empty. |
| `badtake`, `nochoice` | 1 is outside {0}. Omitting the equivalence loses the link to Option. |
| `wrongsign` | At n = 1 the negative code (0,1) differs from 1. |
| `badzero`, `badmagnitude` | 1 cannot equal the zero result. Zero cannot witness a nonzero magnitude. |
| `noguard`, `omitother` | Dropping the nonzero test in the auxiliary predicate would admit (0,0). Omitting the nonzero case leaves the general conclusion unjustified. |

#### Minimal upstream cases for quantified premises

Use the same command and the files named below in its printed directory.
Each case runs alone as `unit/src/sample.miz` with the
[direct probe](comparison/direct.rs), without any Formal dependencies.
For example, set W to the printed directory and run
`(cd "$W/unit" && cp "$W/widen" src/sample.miz && "$W/target/debug/direct")`.
Each line below is a separate input. All three collect one item and
exit 1 with `kernel.theorem.unproved` on #143. These are limits of the
checked fragment. The specification does not guarantee proof search.

```mizar
theorem Widen: for A, B being set st (ex x being set st x in A) holds A = B or (ex y being set st y in A);
theorem Widen: for A, B being set st (ex x being set st x in A) & A in B holds A in B & (ex y being set st y in A);
theorem Specialize: for A, x being set st (for y being object holds not y in A) holds not x in A;
```

* `widen` and `both` preserve the same existential witness under
  [disjunction and conjunction](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#1432-disjunction-or).
  A standalone renamed existential (`same`) and disjunction with a
  membership atom (`atom`) pass. Changing the existential's carrier
  to B (`different`) fails as required for A = {0}, B = ∅.
  The proofs above establish the individual branches separately.
* `specialize` applies a [universal premise](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#1441-universal-quantification-for)
  to x. This step is needed to rule out a row in a graph on the
  empty domain. A pointwise premise (`pointwise`) passes. Restricting
  the premise to y ≠ x (`guarded`) fails as required for A = {x}.
  See [Migration](../../../README.md#migration) for later map checks and the [empty read](#empty-read).

#### Empty read

`guard` extracts the exact [EmptySequence](../../../formal/foundation/examples.miz#L171-L178)
conclusion. At length zero neither the domain nor the graph has rows.
Index 0 lies outside and the missing branch fixes the result to None.
Both sequence length and index require the same naturalness fact.
`zerohit` instead requires Some(0) before the append. `unguarded` tries
the original goal with the natural number definitions. In `ext`, a
subset of ∅ has no member and must equal ∅ by extensionality. This is
the empty case of the [extrema requirement](../../../formal/fol/syntax.miz#L193-L205).
A failed direct citation leaves the argument open.

### Formal prefix witness

The [Formal proof](../../../formal/foundation/collection_lemmas.miz#L74-L113)
uses a private restriction on R with no Base dependency. Each retained
object is an old row with a set key in m and a set value. The extra
membership in R repeats the bound at the first witness. The second
witness carries the old value and x ∈ {i,x}, true even if x = i.
These guards expose both coordinates to the quantified proof steps.
Transitivity of n or equality m = n supplies every required old row.
Since the restriction is a subset of R, any competitor is an old row
at that key. Empty, strict and equal lengths use the same construction.

Use `--tables-149` in the [paired replay](#replaying-the-two-processor-changes).
It compares the theorem through `proof` with the #93 goal after removing
only `open`. Keep the original file for the separate intake control.
Both local and linked runs also exercise the map examples. Five changes
test distinct requirements at the Kernel.

* Taking the whole domain keeps the tail of [0,1] at m = 1.
* Replacing equality with n ∈ m admits length 2 on [0].
* Requiring i ∈ R instead of i ∈ m loses key zero even on [0] at m = 1.
* Giving a twice as the coordinates would identify (0,1) with (0,0).
* Dropping the input citation tests the final proof of the unchanged goal.

The same run first replays the [#93 tables](https://github.com/aabaa/mizar-evo-formal/blob/0fec839a4d9e8377b654b888cd735840de3d777a/tests/parsing/subsettrans/tables.miz)
and their controls. For the [extended tables](tables.miz) compare
the complete local and linked transcripts. Change the non-Var witness
or drop tag separation, allow the current or a distinct earlier hit,
or read the new key in the old graph. A first append to an empty graph
already distinguishes the last case. An unoccupied domain permits
zero as a valid table. Two distinct singleton tables defeat agreement
without uniqueness. Dropping failure exclusion permits zero even with
a valid table. Exposing just the provider on client failure or returning
the provider twice for distinct valid tables breaks the joint result.
See the [conditional derivation](README.md#from-a-scan-to-a-table).

For a separate local test of the last step in table uniqueness use the
`direct` binary built by `--tables-149`. In an empty directory put just
these two lines in `src/sample.miz` and invoke `"$W/target/debug/direct" sample`
with W set to the printed absolute directory.

```mizar
theorem Ext:
  for R, T being set st (for p being object holds p in R iff p in T) holds R = T;
```

Both sets already exist. Extensionality identifies them by membership
of every object. Compare the reflexive conclusion R = R and the
one-way premise obtained by changing `iff` to `implies`. In the latter
case take the empty set and its singleton. All three cases should reach
the Kernel, so an intake refusal would be inconclusive.

### Replaying the loop proofs

From this Formal checkout use Linux x86_64, Rust/Cargo 1.99.1, cached
offline dependencies and full local histories. The processor is
[#149](https://github.com/aabaa/mizar-evo/commit/89d537e82c50c182686f9863d20bdd937382aa26).
The Base history must also contain the
[preserved X-REL source](https://github.com/aabaa/mizar-evo-base/blob/92133a5f69dbb8c5c1ccfcdd359ab6754eb3d04c/foundation/src/relations.miz)
on `origin/preserve/base3-source`. The scripts print their scratch roots.

```bash
set -eu
export UPSTREAM="$HOME/mizar-evo" BASE="$HOME/mizar-evo-base"
TMPDIR=$(mktemp -d)
export TMPDIR
P=tests/parsing/subsettrans
for mode in scan-149 tables-149 cuts-149; do
  flock /tmp/mizar-full-test.lock bash -O nocasematch "$P/proof-checks.sh" "--$mode"
done
python3 -B -m unittest discover -s "$P" -p test_observation.py -v
```

The [new checks](comparison/imports.sh) use the existing release probes.
For [scan](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/scan.miz) compare 66 items with the four laws at indices
62–65. For [occurrences](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/occurrences.miz) compare 231 with the four
at 222, 226, 229 and 230. Each linked entry uses its entire import
closure and each local check removes import lines from a concatenation.
The successful transcripts bind the item order. The linked ones also
include the Kernel basis, citations, proof steps and zero registration
views. The same eight laws count once. See the [hypotheses](README.md#checked-steps-for-the-three-loops).

Each of the 19 edited modules must reach `kernel.theorem.unproved`
after the same item count as its positive control. A changed proof can
fail even for a true goal. In particular no mathematical counterexample
is claimed for removing a true fact about naturals, tags or extensionality.

| Edits | Reason to test them |
| --- | --- |
| initial, skip, repeat, overwrite | Start with a nonzero row, allow a match at j+1, lose the irreflexivity argument or write w on a miss. At j=0 an unchecked match at 1 would enter the covered region without being visited. |
| group, outside, sentinel | The last group cannot be advanced past a hit beyond its length. A position in an unvisited group or w=0 cannot justify nonzero exit. |
| missing-pair, tag, rival, junk | A one-key pool can lack an admissible zero. Check tag separation and both row arguments. Admitting all of C could include a non-pair. |
| disagree, arbitrary-family, ext | A table agrees with itself. Singleton tables with distinct rows can be sequences of the same length. The transfer proof uses the additional extensionality condition. |
| empty-domain, copy, stored, admitted, longer | Check the initial length premise. At a second append one can corrupt the first row. At a first append one can store a different value, lack permission for it, or include an unchecked second key. |

Two small local limitations affect instantiation. Use the
[extensionality control](#formal-prefix-witness) and the following
separate input with the same `direct` binary.

```mizar
theorem Step:
  for i, m, h being set st (for p being object holds p in m iff p in i or p = i)
    holds h in m iff h in i or h = i;
```

The conclusion is the instance at h of the premise, as needed for
[FolSuccessorDef](../../../formal/fol/syntax.miz). This reaches the
Kernel unproved. Substituting the pointwise premise
`(h in m iff h in i or h = i)` succeeds. Deleting `or h = i` from just the
conclusion of the original reaches the same refusal. Use i = h = 0 and
m = 1 for the negative example. Keep the pointwise assumptions in the
scan proofs until the general specialization is checked.

### Five Base declarations for the prefix

The [cuts-149 replay](comparison/imports.sh) keeps three packages separate.
The earlier X-DATA experiment changes its 2025 manifest. The unmodified
[Base #4](https://github.com/aabaa/mizar-evo-base/commit/e8b18b28620e8864d9b3e2708c38e61d24ae0771)
2026 dependency fails with `load: path.UnknownModule` on the prefix
client and on this smaller module alone.

```mizar
import base.relations;
theorem Refl: for x being set holds x = x;
```

Changing only the import to `base.subset` checks two items. In a third,
scratch copy of #4 keep both manifests and add **only** a temporary
`foundation/src/relations.miz`. Verify identity of preserved X-REL and
#149's X-DATA relations source, then extract lines 15–16, 21–25, 27–44,
68–69 and 73–76. Preserve the two intersection properties. The result has
SHA-256 `2ccec4aa046dedb0b3b47b67d0a38837c4a8694687466b7fef136a72fc0031ae`.

| Source | Use in the witness R ∩ (m × range(R)) |
| --- | --- |
| UnorderedPairDef, OrderedPairDef | Compare the object pair with the Formal Kuratowski code under the existing set guards. |
| GraphRangeDef | An old row provides a range witness for its value. |
| CartesianProductDef | Match the retained key with that value. |
| SetIntersectionDef | Require membership in the original R as well. |

The same `base.relations` prefix client checks 66 items, including
`PlanSequencePrefix` at index 65. Removing each Base citation separately
leaves 66 items and fails in the Kernel. This isolates the dependencies
of this particular proof. The five do not establish a lower bound for
other proofs. No Base source or manifest is installed or changed by
Formal. This comparison adds no existing or comparison target and
leaves the [Formal proof](#formal-prefix-witness) intact.

### Strict nonempty prefixes

For [PlanSequencePrefix](../../../formal/foundation/collection_lemmas.miz#L74-L113)
take m ∈ n and any i ∈ m. Transitivity of n gives i ∈ n. Totality
of the old graph gives a value x there. [FolPrefixRow](../../../formal/fol/syntax.miz#L381-L387)
supplies the object p and both coordinates for the restriction formula.
This step needs only the row and retained key. Conversely every member of
P comes from R, so the old uniqueness clause applies. For m empty there is
no i to choose. At equal lengths restricting to all the keys retains the original graph.

The [earlier Base comparison](https://github.com/aabaa/mizar-evo-formal/blob/694130833f8cd50034b9e8971df111f18166c79c/tests/parsing/subsettrans/comparison/witnesses.miz#L86-L181) constructs
P = R ∩ (m × range(R)). The range here belongs to **R**. Before forming
P, use i as the witness for x in [GraphRangeDef](https://github.com/aabaa/mizar-evo-base/blob/34f59e1bc38fc75ecb254069abfc86c12578d6de/foundation/src/relations.miz#L73-L75)
under [O §14.4.3](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#1443-existential-quantification-ex)
and [§15.4.4](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/15.statements.md#1544-witness-introduction-take).
This does not require x to have a unique preimage. See
[Migration](../../../README.md#migration) for proof status.

| Inputs | Reason and counterexample |
| --- | --- |
| `SingleRowRange`, `onlyvalue` | The singleton S containing the old row is a subset of R and has range {x}. R = [0,1] has another value. Extending the conclusion to x ∈ range(R) needs a witness or range monotonicity. |
| `RangeAtKey`, `unbounded` | After intersecting R with {i} × V, a range witness must equal i. With R = [1], i = 0 and V empty the row is lost. |
| `FirstOfTwo`, `kepttail`, `lostrepeat` | With m = {i} and i ≠ m, choose n = {i,m}. At i = ∅ this is the cut from length 2 to 1. The carrier {x,y} includes both payloads. The result is exactly {(i,x)}. The second key disappears even when y = x, in which case y remains in the range. |
| `PrefixRow`, `allkeys`, `anyrow` | Assume the two pair codes give the same product membership and each old row under consideration supplies its range fact. The intersection is fixed independently of i,x. In [0,1] at m = 1, key 1 fails both the cut and the Formal row witness. |
| `PrefixShape`, `valueaskey` | Obtain set coordinates from the old row, then use Base pair injectivity in the product. In [1,0] at m = 1, the retained value 1 belongs to V = {0,1} but lies outside m. |
| `fromrow`, `blockrange`, `keyasvalue` | Use only the two Base pair definitions and GraphRangeDef. Try direct citation and the explicit `take i` proof separately. In [1], 0 is a key outside the range. |

`projected` substitutes range(R) for {x,y} in the two-row example.
`nocover` removes the range premise from PrefixRow and cites GraphRangeDef.
Both are valid mathematical goals. The latter also needs to transfer the
old Formal row to Base's pair. The product test alone only relates those
codes on one set. The three `try-` inputs preserve the original statements
of PairAgreement, Restrict and PlanSequencePrefix. In scratch they use direct citations
with no status modifier. The first two use
`base-ops` and the last uses the full FOL file. No open declaration is
available as a premise.

### Restriction and pair membership

Use `--proofs-140` as [above](#linked-source-proofs). The following
checks use the direct local probe. `comparison` takes the prefix before
Restrict with the same 49 local items as `witnesses` and checks all
15 theorem identities in order. Only the [pair equality](comparison/witnesses.miz#L42-L46)
was open in that prefix in #85. See [Migration](../../../README.md#migration)
for the separate Formal and comparison counts.

* `agreement` keeps the exact statement and citations. By [O §13.8.6](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md#1386-set-expression-encoding)
  and [Base's unordered pair][relations], {i,i} = {i}. Reversing the
  outer enumeration changes no member, including when i = x. Swapping
  coordinates instead (`swapcode`) fails at (0,1). Omitting the unordered
  pair law (`nopair`) leaves the true equality without that citation.
* `basecut` takes the actual intersection in [BaseRestrict](comparison/witnesses.miz#L133-L143).
  From a member read the product witnesses. Conversely the retained row
  in R supplies a witness to its value's range membership. R can contain
  junk. No injectivity of R or carrier hypothesis enters. In [1,0] at
  m = 1, `values` tests the second coordinate and selects the wrong row.
  Dropping membership in R on the right (`product`) would include (0,0),
  which is absent. `norangeproof` drops just the range citation.
* `formalcut` supplies the same explicit witness to the **original**
  Restrict formula. `orderedcut` substitutes only `ordered_pair` for
  `fol_pair` in that formula and retains the graph premise, set binders
  and proof. Only the latter checks. For the transfer, the old graph
  supplies set coordinates for a retained object. PairAgreement and
  Base pair injectivity identify them with the product witnesses.
  This argument respects [O §§3.4–5](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md#34-built-in-types) without narrowing an arbitrary
  object. In reverse use the given set coordinates and PairAgreement.
* `prefixcut` gives the same witness to the original PlanSequencePrefix.
  For m ∈ n, m ≠ 0, after transfer the cut still needs graph formation.
  Transitivity gives m ⊆ n, each old key in m supplies a row and every
  competitor in the cut is an old row. Neither a pointwise witness nor
  the new empty case supplies this entire proof.

The following smaller `transfer` case collects two items and reaches
`kernel.theorem.unproved`. By the defining equation and equality
substitution the conclusion holds. `equalpairs` also fails with the
two applications explicitly assumed equal. Substitution of equal
**variables** in `variables` passes. Removing that equality in
`unequal` fails for R = {0}, p = 0 and q = 1. These comparisons isolate
a limit of the [local equality rule](https://github.com/aabaa/mizar-evo/blob/829b6604f4c747c5a181864d03923f2c3645eada/crates/mizar-kernel/src/checker.rs#L6339-L6361).

```mizar
definition
  let x, y be set;
  func FolPairDef: fol_pair(x, y) -> set equals {{x}, {x, y}};
end;
theorem Transfer: for R, i, x being set st fol_pair(i, x) in R holds {{i}, {i, x}} in R by FolPairDef;
```

For the [#148 comparison](https://github.com/aabaa/mizar-evo/commit/940592fbecdf64e32d0da1e902ffbf3db85f0ddf)
after [#146](https://github.com/aabaa/mizar-evo/pull/146), run
`bash -O nocasematch tests/parsing/subsettrans/proof-checks.sh --cuts-148`.
The script now takes the same `formalcut` proof directly from
[Restrict](comparison/witnesses.miz#L147-L158). Keep its checked input
digest and the original #140 expectations. In `wrongcut` use R = [1,0]
and m = 1. The product keeps the first row, while the changed formula
keeps the second. This refutes the proposed witness for the altered
goal. Filtering by value could satisfy that existential. The combined local `witnesses` input includes all 16
theorems with imports removed and 49 prerequisite items supplied locally.
It does not link the Base package or import a proof into Formal.

The [public import probe](comparison/imports.sh) uses a second layout.
Place a copy of the processor's X-DATA foundation under the scratch
client's lock and use a path dependency. Compare its original 2025
manifest with a 2026 **comparison only** copy. Preserve every source
byte. Run the complete witness file separately. For `linked-cut` take
only the original Restrict declaration and proof, importing the full
relations and FOL syntax modules it uses. Check `linked-keep` for the
same intersection and arbitrary R. An old row at a retained key supplies
its own range witness, and every new row is in R by intersection.
Removing the key guard (`linked-tail`) would preserve the discarded
second row of [1,0] at m = 1. The `linked-graph` attempt demands only
that this cut be a graph on m, including totality and functionality.
The `linked-prefix` attempt takes the same witness for the original
sequence and row goal.

#### Replaying the two processor changes

Use a fresh Formal checkout on Linux x86_64 with Rust and Cargo 1.99.1,
cached dependencies, Formal history through the #93 merge and Git
objects for both upstream repositories.
The scripts print a fresh working directory per invocation and use
private Cargo targets, two jobs, no incremental compilation and zero
dev debug info. Run from the repository root.

```bash
export UPSTREAM="$HOME/mizar-evo" BASE="$HOME/mizar-evo-base"
TMPDIR=$(mktemp -d /data/project/formal60.XXXXXXXX) || exit 1
export TMPDIR
P=tests/parsing/subsettrans
for mode in before-146 after-146 cuts-148 cuts-149 tables-149; do
  flock /tmp/mizar-full-test.lock bash -O nocasematch "$P/proof-checks.sh" "--$mode" || exit 1
done
flock /tmp/mizar-full-test.lock bash "$P/comparison/public.sh" --baseline || exit 1
flock /tmp/mizar-full-test.lock bash "$P/comparison/public.sh"
```

For [#146](https://github.com/aabaa/mizar-evo/pull/146) compare first
parent `dbb696ebc70e5e6a476bfe498b7f4bf9d1825029` with merge
`fb024d60541ce2a05df1c086f65b3568c9264156`. Both runs pin the complete
48-item local `formalcut` input, SHA-256
`b49936dc7c1331c7241c2bf8b971d302f022aadaf4e272b03d930ca14c4138c3`.
The [direct probe](comparison/direct.rs) uses the release policy.
Compare the collection line, status, stderr and every returned identifier.
The unchanged witness needs membership transport between equal pair
terms. The Base-pair control avoids this transfer and the wrong-key
control still needs a different witness. Keep all three outcomes.

| Local input | First parent | Merge |
| --- | --- | --- |
| `formalcut` with `fol_pair` | 48 collected, exit 1, `kernel.theorem.unproved` | 48 checked, exit 0 |
| `orderedcut` with `ordered_pair` | 48 checked, exit 0 | 48 checked, exit 0 |
| `wrongcut` with a value filter | 48 collected, exit 1, `kernel.theorem.unproved` | Same refusal |

Compare the three pairs with `cmp "$before/$id" "$after/$id"` using
the two printed directories. The fixed witness is R ∩ (m × range(R)).
The 48 items include local definitions from X-DATA. The original
Formal and Base package identities play no role in this local check.

For [#149](https://github.com/aabaa/mizar-evo/pull/149) compare #148
with `89d537e82c50c182686f9863d20bdd937382aa26`. The local
`prefixcut` SHA-256 is
`12d0769d12bc2d58ff6ac4427dda53a42ef1687f619202af336cc225c6e2c9c9`.
At R = [1,0] and m = 1 the full domain keeps a forbidden row and
range(m) is empty, losing the required row. The length edit keeps m ∈ n and replaces
m = n with n ∈ m. It excludes equal lengths and requires a row at
1 for R = [0] and m = 2.
Omitting transitivity tests the proof alone.

For the linked premise controls, copy [the graph condition](../../../formal/fol/syntax.miz#L219-L229)
into the client under a new name used only in the premise. Expand the
input sequence into natural length and that graph condition. Keep the
original output sequence and all imports. The intact copy passes at
85 items. With n = m = 1, removing totality (`norow`) allows R = ∅,
so there is no value to preserve at key zero. Removing functionality
(`tworows`) allows R = {(0,0), (0,1)}. A sequence cannot preserve both.
Both variants reach `kernel.theorem.unproved`. These extend the
[local #149 controls](https://github.com/aabaa/mizar-evo/pull/149)
to public imports.

Run the real package
control with [Base #4](https://github.com/aabaa/mizar-evo-base/commit/e8b18b28620e8864d9b3e2708c38e61d24ae0771)
separately from both X-DATA editions. Use the package's own name
`base` and leave its manifest and sources intact.

### Truth of an exclusion clause

The [draft](../../../formal/fol/encoding_lemmas.miz#L93-L137) keeps the
original inputs. [SatExcludeRowDef](../../../formal/fol/encoding.miz#L189-L196)
gives each emitted literal an index j, an ID and a sign different from
the row bit. A [true literal](../../../formal/fol/rup.miz#L130-L147)
at that ID gives the actual value. Identifying both coordinates needs
PlanPairInjective, and j ∈ r needs PlanGraphLookup. Conversely a mismatch
supplies the sign directly because the valuation gives a Boolean value.

| Hand input | Reason |
| --- | --- |
| Empty X and b | No j, hence no literal and no mismatch. |
| X = [1], b = [0] | The sign is 1. Value 0 falsifies the clause and value 1 satisfies it. Reversing the sign swaps both outcomes. |
| X = [1,1], b = [0,0] | The equal literals collapse to one set member. Truth still depends on the single value at ID 1. |
| X = [1,1], b = [0,1] | Both signs occur. Either valuation mismatches at one coordinate. Omitting tautologies from a block is separate. |

In `--proofs-140`, `exclusion` combines FOL syntax, RUP, SatBitsDef
and SatExcludeRowDef locally and removes only the target's `open`.
No open lemma is supplied. The block stops before collection.
`try-exclusion` replaces it with definition citations and collects
81 items before the Kernel refusal. `binders` and `satadd` compare
single-binder renaming with the [nested addition witness](#addition-and-append-in-the-sat-encoding).
These are proof attempts, with no SAT or evidence Algorithm execution.

### Base package control

Use the directory W printed by the probe, with the original X-DATA
manifest and source. [O §23.1](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/23.package_management_and_build_system.md#L42-L54)
uses `mizar.pkg`. This comparison uses [#121's Cargo metadata](https://github.com/aabaa/mizar-evo/blob/63555d9fd9a39f7dda52fc7112894867665a5e64/doc/spec/en/23.package_management_and_build_system.md#L348-L361).
Compare the package import with
`loadrelations`, which gives the same bytes a local 2026 identity.
[Processor #121](https://github.com/aabaa/mizar-evo/blob/63555d9fd9a39f7dda52fc7112894867665a5e64/crates/mizar-resolve/src/resolved_ast.rs#L676-L687)
checks the edition against its built-in TG declaration. A missing module
should fail lookup, while x = x needs no imported name. Check stderr,
exit code and the exact EqTest identity if checked. See
[Migration](../../../README.md#migration) for the comparison boundary.

```bash
cd "$W"
mkdir -p client/src
cp unit/Cargo.toml client/
touch client/src/lib.rs
cat >> client/Cargo.toml <<'TOML'
[dependencies]
evo_foundation = { path = "../processor/tests/fixtures/x-data/foundation" }
TOML
{ echo 'import evo_foundation.relations;'; tail -1 fromrow; } > client/src/sample.miz
sed 's/evo_foundation.relations/evo_foundation.missing/' client/src/sample.miz > client/src/unknown.miz
echo 'theorem EqTest: for x being set holds x = x;' > client/src/eqtest.miz
(cd client && cargo generate-lockfile --offline)
cp -r client aligned
sed -i 's/edition = "2026"/edition = "2025"/' aligned/Cargo.toml
for c in client aligned; do (
  cd "$c"
  cargo metadata --offline --locked --format-version=1 > metadata.json
  for name in sample unknown eqtest; do
    status=0
    ../target/debug/local "$name" > "$name.out" 2> "$name.err" || status=$?
    echo "$status" > "$name.status"
  done
); done
```

### Direct attempts on the foundation statements

This separate search tries the original 16 collection and 52 example
statements without their open status or draft justifications. For each,
cite the named operations in the goal and two further levels of definition
references in source order. The same 105 definitions precede each goal.
This tests one citation strategy. It cannot establish impossibility or
supply linked proof credit. From the Formal root, set `W` to the directory
printed by the proof probe and run the following with Python 3.

```bash
W="$W" python3 - <<'PY'
from pathlib import Path
import os, re, subprocess
work = Path(os.environ['W'])
# Freeze membership at the original search, including the first proved example.
revision = 'a27fc7ea7d0b6b1305785ce86089969cc2b9355f'
def frozen(file):
    return subprocess.check_output(
        ['git', 'show', f'{revision}:formal/foundation/{file}.miz'], text=True)
prelude = (work / 'replaceops').read_text()
blocks = {name: (label, block)
          for block in re.findall(r'(?ms)^definition\n.*?^end;', prelude)
          for label, name in re.findall(r'(?:func|pred) (\w+): (\w+)', block)}
claims = {}
for file in ('collection_lemmas', 'examples'):
    source = frozen(file)
    for status, name, goal in re.findall(r'(?ms)^(open )?theorem (\w+):\s*(.*?)(?:\nproof\n|;)', source):
        if not status and name != 'ReplaceOutOfRangeInvalid':
            continue
        assert name not in claims
        claims[name] = re.split(r'\s+by ', goal)[0]
assert len(claims) == 68
for name, goal in claims.items():
    names = set(re.findall(r'\b(?:fol|lib)_\w+', goal))
    for _ in range(2):
        uses = ' '.join(blocks[key][1] for key in names)
        names.update(re.findall(r'\b(?:fol|lib)_\w+', uses))
    cites = ', '.join(label for k, (label, _) in blocks.items() if k in names)
    unit = work / 'attempts' / name
    (unit / 'src').mkdir(parents=True, exist_ok=True)
    (unit / 'src/sample.miz').write_text(prelude + f'theorem {name}:\n  {goal} by {cites};\n')
    run = subprocess.run([work / 'target/debug/direct', 'sample'], cwd=unit, capture_output=True)
    (unit / 'out').write_bytes(run.stdout)
    (unit / 'err').write_bytes(run.stderr)
    (unit / 'status').write_text(f'{run.returncode}\n')
    print(name, run.returncode, run.stdout.splitlines()[:2], run.stderr, flush=True)
PY
```

To include all six collection theorem labels, replace the `prelude` assignment
above with the following. Change the output subdirectory to `withreads`
and the final citation list to `by {cites}, LibOutsideUnique, LibReplaceBounds, LibReadHit, LibOutsideSequence, LibReadSameValue, LibReplaceAtKey;`.
This keeps the same 105 definitions, the three FOL lemmas and the six
collection lemmas before each unchanged goal. Resolving a label does
not establish that the kernel used the corresponding theorem as a premise.

```python
examples = frozen('examples')
prelude = (work / 'reads').read_text() + examples.split(
    'theorem ReplaceOutOfRangeInvalid:')[0].split('.collection_lemmas;')[-1]
```

[direct]: https://github.com/aabaa/mizar-evo/blob/63555d9fd9a39f7dda52fc7112894867665a5e64/crates/mizar-test/tests/foundation_pin/m_seq.rs#L674-L707
[open]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#161-theorem-roles-and-status
[enum]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md#1341-set-enumeration
[local]: https://github.com/aabaa/mizar-evo/blob/63555d9fd9a39f7dda52fc7112894867665a5e64/crates/mizar-proof/src/status.rs#L50-L65
[kernel]: https://github.com/aabaa/mizar-evo/blob/63555d9fd9a39f7dda52fc7112894867665a5e64/crates/mizar-kernel/src/checker.rs#L5334-L5353
[ordered]: https://github.com/aabaa/mizar-evo/blob/f4c1cf0f24d0add3400f7573e31a7bb6ea044f10/crates/mizar-kernel/src/checker.rs#L6096-L6118
[next]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7755128356
[shared]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7755128030
[bool]: https://github.com/aabaa/mizar-evo-base/blob/28693cac0365e472edeb4df3bbafebd4080bfffb/foundation/src/boolean.miz
[bits]: https://github.com/aabaa/mizar-evo/blob/f4c1cf0f24d0add3400f7573e31a7bb6ea044f10/doc/spec/en/13.term_expression.md#L69-L75
[loader]: https://github.com/aabaa/mizar-evo/blob/f4c1cf0f24d0add3400f7573e31a7bb6ea044f10/crates/mizar-test/tests/boolean_validation.rs#L23-L240
[paths]: https://github.com/aabaa/mizar-evo/blob/f4c1cf0f24d0add3400f7573e31a7bb6ea044f10/crates/mizar-kernel/src/computation.rs#L462-L608
[runtime]: https://github.com/aabaa/mizar-evo/blob/f4c1cf0f24d0add3400f7573e31a7bb6ea044f10/crates/mizar-driver/src/runtime.rs#L145-L257
[e5]: https://github.com/aabaa/mizar-evo/blob/f4c1cf0f24d0add3400f7573e31a7bb6ea044f10/crates/mizar-kernel/src/computation.rs#L660-L667
[profile]: https://github.com/aabaa/mizar-evo/blob/f4c1cf0f24d0add3400f7573e31a7bb6ea044f10/crates/mizar-kernel/src/checker.rs#L5261-L5316
[computation]: https://github.com/aabaa/mizar-evo/blob/f4c1cf0f24d0add3400f7573e31a7bb6ea044f10/doc/spec/en/20.algorithm_and_verification.md#L846-L852
[fail]: https://github.com/aabaa/mizar-evo/blob/f4c1cf0f24d0add3400f7573e31a7bb6ea044f10/doc/spec/en/20.algorithm_and_verification.md#L470-L486
[owner]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7753731019
[handoff]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7753736644
[formal]: https://github.com/aabaa/mizar-evo-formal/commit/754a8145dbf3bbf02ccc693365a7a8798e7953a2
[contract]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L615-L618
[mvm]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L1251-L1299
[types]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md#L130-L151
[constructor]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md#L257-L279
[plan]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/doc/design/todo.md#L162-L198
[xstd]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/doc/design/todo.md#L216
[core]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/doc/spec/en/12.modules_and_namespaces.md#L72-L74
[tg]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/doc/spec/en/03.type_system.md#L202-L211
[emitter]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/crates/mizar-codegen/src/lib.rs#L1-L64
[base]: https://github.com/aabaa/mizar-evo-base/blob/e8b18b28620e8864d9b3e2708c38e61d24ae0771/foundation/README.md
[xb]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/tests/fixtures/x-base2026/pin.json
[std]: https://github.com/aabaa/mizar-evo-base/blob/e8b18b28620e8864d9b3e2708c38e61d24ae0771/stdlib/README.md
[library]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/doc/spec/en/23.package_management_and_build_system.md#L72-L86
[xr]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/tests/fixtures/x-rel/pin.json
[xn]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/tests/fixtures/x-num/pin.json
[xd]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/tests/fixtures/x-data/pin.json
[inventory]: https://github.com/aabaa/mizar-evo-base/blob/34f59e1bc38fc75ecb254069abfc86c12578d6de/foundation/finite-interface.json#L46-L71
[values]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/doc/spec/en/03.type_system.md#L19-L69
[relations]: https://github.com/aabaa/mizar-evo-base/blob/34f59e1bc38fc75ecb254069abfc86c12578d6de/foundation/src/relations.miz#L10-L44
[numeric]: https://github.com/aabaa/mizar-evo-base/blob/34f59e1bc38fc75ecb254069abfc86c12578d6de/foundation/src/numeric.miz#L4-L58
[literal]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/doc/spec/en/13.term_expression.md#L69-L75
[finite]: https://github.com/aabaa/mizar-evo-base/blob/34f59e1bc38fc75ecb254069abfc86c12578d6de/foundation/src/finite.miz#L5-L36
[application]: https://github.com/aabaa/mizar-evo-base/blob/34f59e1bc38fc75ecb254069abfc86c12578d6de/foundation/src/relations.miz#L78-L84
[sums]: https://github.com/aabaa/mizar-evo-base/blob/34f59e1bc38fc75ecb254069abfc86c12578d6de/foundation/src/finite.miz#L117-L140
[storage]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/doc/spec/en/05.structures.md#L32-L42
[impl]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/doc/spec/en/11.symbol_management.md#L89-L117
[execution]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/doc/spec/en/20.algorithm_and_verification.md#L70-L94
[conditions]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/doc/spec/en/20.algorithm_and_verification.md#L351-L361
[visibility]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/doc/spec/en/12.modules_and_namespaces.md#L100-L106
[structure]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/doc/spec/en/05.structures.md#L50-L65
[interface]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/crates/mizar-resolve/src/imports/interface.rs#L396-L430
[checks]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/crates/mizar-checker/src/type_checker.rs#L1637-L1701
[cli]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/crates/mizar-driver/src/bin/cargo-mizar.rs#L1101-L1108
[proof]: https://github.com/aabaa/mizar-evo/blob/8962ebb9761d506a9f892827bc17f4365a237b86/doc/spec/en/20.algorithm_and_verification.md#L534-L542
[codes]: ../../../formal/fol/syntax.miz#L8-L30
[graph]: ../../../formal/fol/syntax.miz#L171-L235
[terms]: ../../../formal/fol/syntax.miz#L96-L119
[add]: ../../../formal/source/parsing.miz#L7-L12
[pc]: ../../../formal/source/parsing.miz#L155-L228
[code]: ../../../formal/source/parsing.miz#L357-L369
[sum]: ../../../formal/foundation/integers.miz#L6-L15
[collections]: ../../../formal/foundation/collections.miz#L38-L65
[results]: ../../../formal/foundation/collections.miz#L6-L23
[wrappers]: ../../../formal/foundation/algorithms.miz
[bytes]: ../../../formal/foundation/data.miz#L5-L17
[rows]: ../../../formal/source/syntax.miz#L263-L298
[links]: ../../../formal/source/syntax.miz#L364-L545
[input]: ../../../formal/source/syntax.miz#L547-L577
