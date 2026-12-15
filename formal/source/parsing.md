# Source parsing assurance: TR-02/P0

Issue [#15](https://github.com/aabaa/mizar-evo-formal/issues/15), specification
and parser source `22d63fd0673b9b00e589ef4c363f67ca350277ec`.
The [route decision](../../docs/parsing-route.md) precedes implementation and
cites the normative lexical, formula, item and compilation-unit rules.
The bounded certificate contract alone cannot discharge the external-parser
trust assumptions. See the [TR-02/P0 progress record](../../README.md#transport-parsing-and-tests)
for implementation, review, execution and proof status.

[parsing.miz](parsing.miz) defines exact ordinal-valued spelling bytes, the P0
syntax-profile code, lexical/terminal judgments, ordered yield concatenation,
exact endpoints, grammar rules and the complete certificate relation.
[The pure Algorithm implementation](../../tracer/parsing.miz) checks the
candidate against independently frozen original bytes, source ID and syntax
environment. It performs no I/O, resolution, type checking or proof acceptance.
[Concrete fixtures](../../tests/parsing/README.md) include invalid and
unsupported inputs. [The review](parsing-review.md) records actual checks.
SRC-01, S0, the host codec registry and semantic Tracer contracts are unchanged.

## Independent relation and implementation

A candidate consists of `I : SrcInput` and map `Y`. `I` retains original bytes,
source identity, syntax environment, origin, tokens, all independent AST rows,
diagnostics and recovery. `Y` has exactly the AST row IDs as its domain and
maps each row to a finite ordered sequence of **token occurrence IDs**. A
repeated spelling at a different location has a different ID. The values are
neither a set of covered ranges nor upstream node identities.

`pc_certificate(I,Y)` requires:

1. The independent `src_s0_input` structural contract, empty diagnostics/no
   recovery, and the exact `pc_environment` P0 profile code. All AST rows form
   a connected ordered occurrence tree; child indices precede parents. No
   omitted/orphan or duplicated occurrence row passes through this gate.
2. Original-byte partition from `src_tokens`/`src_slice`, plus independent
   checking of every token's lexical class and bytes. Only space/tab/LF
   chunks and the selected words/symbols/uppercase-initial labels pass.
   Every word/label ends at a maximal identifier boundary in the **original
   bytes**, including apostrophe/underscore/digit continuations. No exporter
   comment, opaque chunk, BOM, coordinate-normalization or token flag is
   trusted as lexical evidence. Splitting layout is harmless and supported.
3. A local `pc_rule` at every AST row. Terminals agree with exact spelling
   bytes and anchors. Leaves/unary/parenthesis/binary/item rules concatenate
   all child yields and punctuation in order, preserving multiplicity.
   All nonempty nodes have exactly the first terminal's start and last
   terminal's end. Missing justification has empty yield and zero-width span
   at its own item's semicolon. Root spans the entire source including layout.
4. Every binary node is immediately inside a formula-paren node. Operands
   therefore cannot smuggle an unparenthesized binary under negation or
   another binary. This is the selected A grammar in the route decision,
   whose syntax trees agree with the pinned precedence rules. `iff` remains
   parenthesized as required by S0. Grammar membership alone would be
   inadequate without this intended-grouping argument.
5. Root yield equals the strictly increasing, exhaustive sequence of every
   code-token ID in the original partition. Colons and semicolons count even
   though SRC-01 intentionally retains no anchors for them. Omitting or
   duplicating an item/child/punctuation cannot be repaired by listing the
   bytes in a root range or inventory.

`pc_check_lex` walks token ordinals to construct that exact code inventory.
`pc_check_node` checks each local constructor and yield, including punctuation
in item yields and a scan for the required binary parent. The public
`pc_check` first compares candidate bytes/ID/environment with caller-frozen
values, checks structure and the exact Y domain/sequence shapes, checks all
lexical/local rules, and compares the root with the constructed inventory.
All finite loops and comparisons remain Mizar-evo Algorithm; the host does
not implement this checker. The local helper promises success soundness;
completeness is a separate target under a complete valid certificate.

Success is exactly `lib_ok(Pair(I,Y))`, echoing the entire checked candidate.
It is a local syntax-check result, never `Generated`, `Validated`, Accepted,
authenticated parser output or proof of the source theorem. Errors use
existing invalid/unsupported/blocked constructors. Refusal is not a proof
that the source is invalid: out-of-profile syntax, a bad witness or binding
mismatch may explain it. No timeout/transport failure becomes a normal result.
The external consumer still needs the exact request/result/codec/invocation
association and proved implementation refinement before using even a
conditional syntax assurance claim. This includes a lossless runtime
binding for the set values.

## Cursor checking for the strict SubsetTrans pilot

[TR-02 decision](https://github.com/aabaa/mizar-evo-formal/issues/15#issuecomment-7738178277).
This is a proposed refinement of P0 and an extension for the
[M1c pilot](../../docs/migration-assurance.md#strict-subsettrans-pilot).
It changes no P0 input, checker, pin or proof status.

**Inputs.** Freeze each unit's original bytes, identity, edition and authorized
syntax environment independently of the candidate. Check the syntax export
against the source and its adapter projection against the unresolved occurrence
tree. Account separately for shared parser storage and actual written children.
Reject malformed topology, recovery, unexplained omissions and unsupported
syntax. The Tracer must consume the very tree that passed these checks.

**Traversal.** Write the pilot rules directly in Mizar-evo Algorithm. Each
production has finite control and calls child productions on a stack. For each
frame retain the occurrence, rule state, next child and entry cursors. The
global cursors count original bytes and significant token occurrences.
At every transition, the consumed prefix must be exactly the yield of the
completed rule prefix, including its checked layout in the byte projection.

| Transition | Required check |
| --- | --- |
| Terminal | Independently validate intervening layout, byte maps, lexical class, maximal boundary, spelling and occurrence position. Consume punctuation even without an AST anchor. |
| Child | Require the next child in the right role. Push its rule and resume at its returned endpoints. |
| Choice or omission | Validate the selected branch against the grammar, grouping and current environment. Preserve required unresolved alternatives. An empty step must advance control without an empty cycle. |
| Return | Require an accepting state, exact span and no unused children. At the root consume permitted trailing layout and require both inventories exhausted. |

For the pilot, check the imported notation and grouped binders. In the
restricted universal, consume the condition after `st` through its conjunction,
then `holds` and the conclusion. Check the separate `by SubsetDef` citation.
Validate declaration activation at the specified boundary. Leave the identities
of both `in` occurrences to independent resolution. Follow the pilot's pinned
grammar for this extension, including any layout and map rules beyond P0.

**Proof obligations.** For a fixed structurally valid P0 input I, show that
cursor success is equivalent to existence of Y satisfying `pc_certificate(I,Y)`.
Recover each Y entry as the significant token interval between frame entry
and return. Conversely, induct on a valid derivation to show that the cursor
consumes those intervals in order. If a caller supplies Y under the original
API, compare every supplied entry and preserve the original result binding.
Existence of a different valid Y cannot validate a malformed supplied map.

Use finite child descent and bounded progress within rules to prove termination.
For the extended fragment prove lexical soundness, occurrence coverage and
intended grouping under the active environment against the specification.
Mutate grouping while preserving bytes, split a word, swap equal-spelling
occurrences, omit or duplicate an edge, change an import or leave a suffix.
Check each refusal at the responsible stage. Keep parser completeness, actual
execution, semantic correspondence and proof validity as separate obligations.

## Soundness and completeness targets

The [TR-02/P0 progress record](../../README.md#transport-parsing-and-tests)
tracks P1–P9 and their blockers. Each row is a proof obligation. No row
supplies an assumed lemma or runtime primitive.

| Target | Required proof |
| --- | --- |
| P1 finite data | Existence, uniqueness and executable refinements of ordinal arithmetic, pair projections, finite graph lookup, sequence length/last index and ordered concatenation. Reuse LIB-01; no host implementations. |
| P2 lexical soundness | Original partition plus selected byte classes/boundaries yields the pinned lexical stream under the authentic reserved-only P0 environment. Show no longer reserved token, comment opener or contextual notation can occur in a successful grammar yield. Identity coordinate map; no normalization. |
| P3 grammar soundness and intended grouping | Finite occurrence-tree induction on `pc_rule`, joined terminal yields and exact endpoints derives the selected Unit/Item/A grammar and the matching pinned grammar derivation. Prove uniqueness of grouping in this subset, including unary scope and parenthesized binary operands. This must connect the independent relation to the specification, not only to the implementation. |
| P4 occurrence completeness | Root inventory, unique ordered AST parents and exact rule yields give every written item/child/punctuation occurrence exactly once, with exact unresolved AST constructor/anchor/order/span association. Layout partitions and independent row allocation are immaterial. See the [auxiliary targets](parsing_lemmas.miz). |
| P5 Algorithm refinement | Lexical loop checks exactly the tokens and constructs the inventory; local success implies `pc_rule`; every normal public success implies `pc_certificate` and exact caller binding. Preserve finite sequences, bounds, ordered prefixes, graph domains and immutable candidate data through loops. Prove the Algorithm contracts. |
| P6 certificate completeness | For every original source in the selected Unit/Item/A grammar and authentic P0 syntax profile, construct its independent AST and a Y certificate. Layout chunks may be split. Relate ASTs up to an occurrence-tree isomorphism preserving all fields; do not require an arbitrary global row allocation to match byte-for-byte. |
| P7 checking completeness / termination | Every well-formed certificate from P6 returns the exact success packet under correct bindings and exact finite primitive implementations. Establish finite loop variants (token count, node/child count, parent scan), bounded decision procedures and normal termination. No total-return annotation or computation receipt is asserted. |
| P8 actual external producer | Whether the pinned parser/exporter/adapter produces a P0 candidate for every valid P0 source is a separate completeness/conformance target. Five agreeing fixture tables do not prove it. Account for certificate export and P0 profile conversion. |
| P9 general source correspondence | The HOST-01 composition below, beyond P0 and including notation/alternatives, maps and genuine export completeness. The initial route trusts this correspondence. |

P2–P5 would give a conditional source-to-independent-AST soundness guarantee
for P0 directly from the original bytes, without trusting the candidate
parser's grouping. P6–P8 are not consequences of that soundness. No theorem
here makes the general parser complete, admits unsupported syntax, or
establishes source validity or semantic Tracer/Checker soundness. The
[#23 and #56 proofs](../../docs/roadmap.md#assurance-and-composition)
require their own assumptions.

## HOST-01 source correspondence (B1/N1)

For the general route retain separate objects: original bytes B, authenticated
syntax environment Sigma, actual loaded/preprocessed coordinates and lexical
stream L, actual parser graph G, emitted export X, and independent AST A.
Source identity must bind **the entire B and Sigma**, rather than only a hash
reported by X. Use full bytes/records in the mathematical relation; digests are
observation identifiers with their own collision/authentication assumptions.

The correspondence target has two substantive legs:

- **Source-to-export completeness and correctness:** L is the complete pinned
  lexical result for B/Sigma; its original-coordinate map covers every source
  chunk with the specified preprocessing behavior. G is the intended grammar
  derivation/grouping with all required unresolved alternatives and all actual
  written items, syntax children, separators and diagnostics/recovery. X
  exports the actual G/L/maps, including every syntactically relevant child
  edge and alternative, without omission, duplication, reordering or repair.
- **Export-to-independent-AST completeness and refinement:** the adapter maps
  all relevant X occurrences to the exact independent constructors, children,
  anchors, ranges, spellings, missing-syntax markers and alternatives. Every
  source item/child has exactly one corresponding occurrence, and every AST
  occurrence has its source justification. Dropped punctuation remains in the
  checked terminal ledger. Unsupported or unrepresentable syntax refuses the
  whole conversion; a valid-looking subset is not a successful correspondence.

A production representation is allowed bookkeeping and sharing. Define
occurrences by a root-to-child-edge path, retaining the child **slot**, rather
than by node-ID membership. At the pin Root repeats the token inventory before
CompilationUnit; those identified inventory edges are management references,
not second written occurrences. Parser wrapper nodes can map many-to-one to
an AST constructor only under an explicit rule preserving their complete
ordered yield. Legitimate shared subgraphs can be unfolded at distinct
occurrence paths; the same written occurrence must not be counted twice, and
distinct written occurrences cannot collapse because text or node ID agrees.
Do not forbid every repeated ID, mark all tokens inside a range consumed, or
ignore extra accessor children as presumed bookkeeping. SRC-01's independent
output remains an occurrence tree. Unused internal storage/cache rows may
remain in X only if classified and proved irrelevant to syntax, diagnostics,
alternatives and source correspondence. HOST-01 observations alone cannot
prove this.

Until these legs are proved, state **separate trusted hypotheses**:

| Hypothesis | Exact remaining trust |
| --- | --- |
| H-input | Original bytes, full syntax profile/dependency lexical summaries, edition and request identity are authentic and immutably associated with the actual invocation. No implicit semantic core is inferred. |
| H-map/lex | Actual loader/preprocessor/lexer implement the pinned byte/Unicode/comment/longest-match/context rules; loaded/parser/original maps compose correctly through BOM/CRLF/comments and retain original bytes. |
| H-parse | On this diagnosed, unrecovered, supported input the actual parser returns the intended grouping and all required unresolved syntax/alternatives for the authentic environment. A syntax derivation alone is weaker. |
| H-export | The exact observed launcher output fully and accurately exports the actual pre-elaboration graph, all relevant occurrence edges/alternatives, tokens, coordinate maps and diagnostics/recovery, with only justified bookkeeping/sharing. This includes source-to-export completeness; source_hex equality does not prove it. |
| H-adapt | The actual syntax-only adapter faithfully and completely refines that export into SRC-01, with exact occurrence and punctuation ledgers, refusal of unsupported/lost alternatives and no semantic resolution. Structural validity plus token consumption is weaker. |
| H-execution | Actual binary/dependencies/build and exact transport/codec/invocation/results implement these specified components. Observed local launcher-source hash is not authenticated build input. Binary digest identifies bytes executed, not their compiler, toolchain, dynamic libraries or source provenance. |

For P0, proved P2–P5 and actual checker execution/refinement could replace the
source-fidelity portions of H-map/lex/H-parse/H-export/H-adapt by independent
checking of B/A; producer availability and full exported-graph provenance
remain distinct questions. **This draft replaces none of these hypotheses.**
For wider syntax they remain explicit until a faithful extension is proved.

## Ambiguity and unsupported features

The [pinned boundary research](../../docs/parser-boundary.md) already records
active lexicons, declaration activation, term fixities, identifier/symbol roles,
import conflicts, dotted selector/namespace ambiguity, generic `is` assertions,
template actuals and position-sensitive strings. Those require Sigma, original
maps and unresolved alternatives; choosing a first alternative or using
elaborated output would not solve them. All are outside P0 and refuse, as do
comments/BOM/CRLF even though HOST-01 supports observations of those forms.
The Chapter 2/20 message-string conflict remains unresolved. No language syntax,
semantics, core artifact or specification revision is invented here.

The checker source uses the separately proposed predicate parentheses.
Distinguish syntax checking, executable finite-byte and collection bindings,
dependency/core/type acceptance, runtime and codec, refinement and mathematical
proofs. Drafting the mathematics requires no runtime.
