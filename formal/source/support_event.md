# A static key has its own side-table read

[TrStaticSupportEvent](support_event.miz) passed one isolated linked
development comparison for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39),
SRC-06/v1 and FOL-01/v1. **The original [declaration boundary](translation_lemmas.miz#L139-L145)
is open.** The comparison starts inside one introduction tuple. It checks
the application of a local proof to fields of `TrOriginData` and
`TrDeclarationSite`. No earlier theorem, row, side value, domain membership
for the key or direct-key inclusion is supplied.

For each set d in `static_keys`, the proof obtains a five-field row at d
and a unique set read from `F.side_direct` **at d**. It places d in U,
outside failed, in the event range, in stat before declaration and in K
before extension. It also recovers the empty context at d. The side value
can be empty. This read is distinct in purpose from the read **at i**
for `ids[goal] = i` in [introduction](conditional_obligations.miz#L185-L188).
There is no identification of those events or of their direct sets.

## Where the guards come from

The following extraction from the original is **by hand**. Keep the
original argument order, with M bound to goals. Open the [one existential](conditional_obligations.miz#L174-L191)
for intro, param, result, mode_keys and stat. The comparison universally
quantifies these five sets so it applies inside that choice.

| Original source | Local input at the same O, U and d |
| --- | --- |
| [Introduction 180–183, 190–191](conditional_obligations.miz#L180-L191) | Support with that stat, its declaration bound, direct-key context, the entire K equivalence specialized at d and the extension bound |
| [Candidate and rows](conditional_obligations.miz#L114-L143) | Candidate uses intro. Its rows require the origin ledger on F, U, O, failed |
| [Origin ledger 133–138](staged_origins.miz#L132-L138) | U is included in F.event_count and F.side_direct is a graph on U. Open n and the final signature locally for the separate ledger call |
| [Ledger 53–55](proof_obligations.miz#L53-L55) | O is a graph on U and U excludes failed keys |

To use [the last origin clause](staged_origins.miz#L142-L156), open the
derived row at d. Instantiate that clause at d and **those same** G, A, p,
deps and origin. Its direct read must equal the unique side value just
obtained. Its `tr_support(O, direct, side)` and dependency equation then
place each member of direct in side and hence in deps. This last
instantiation and inclusion remain hand steps. Neither the contents of
direct nor that inclusion follow from graph totality alone.

The computed extension bound concerns this d. For arbitrary k in K the
original second conclusion uses line 191 directly. Only witness-free
conclusions can leave the tuple scope. See pinned [predicate guards][pred],
[typed quantifiers][quant] and [witness scope][scope].

## Checked construction and remaining stop

The [local claim](support_event.miz#L25-L87) abstracts exactly five set
fields and d. [Support](proof_obligations.miz#L65-L74) gives the row.
As in [#360](support_domain.md), restrict O to U, transport the actual pair
and recover its first coordinate. Now [graph totality and functionality](../fol/syntax.miz#L219-L229)
at this newly established key bind a single direct value and compare every
other read to it. The proof specializes support coverage separately from
the K equation. `Static` uses only the direct key and coverage. `Edge`
uses only `Static` and the union instance, with six membership atoms
(K, intro, param, result, mode_keys, stat). The [limit][limit] is unchanged.

The outer proof stops its explicit set binders **before F and L**. The
[guarded prefix][prefix] makes the [proved claim][block] available for
[whole-formula specialization][instance] at F.contexts, F.side_direct,
F.event_count, L.declaration_event, L.extension_event and d. Each has a
term position outside nested quantifiers. No Structure is passed as a set
or introduced by a proof-block `let`. This is a rule reconstruction.
The CLI reports no step trace.

The original calls cannot supply these projected guards through this
construction. The introduction still has [nonpositional loci and stamp
operands](translation.md#declaration-and-extension-bounds). The ledger
has one owner guard, the call and nine outer clauses in its [guarded
equivalence][law]. Projecting one conjunct as a goal does not split that
law into premises. [Signature and extension reads](structure-set.md)
also pass Structures to set slots. No reproduction of that route or
the eight-atom resolution case. [#356](resolution_witness.md) concerned
expanded resolution guards, [#357](../validation_support.md) support
difference, [#358](../validation_inclusion.md) supplied witnesses and
[#359](../validation_reflection.md) supplied reads. No singleton,
quantified inclusion, representation or other stopped input was retried.

## Evidence

Formal #360 `bb4660bc7b71aefd7800913df7921d9e44a52f19`, pin
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, comparison
`b909a5faba5cb31877c17e0d6f6359db3972eb55`. Used the existing
[binary and locks](support_direct.md#sha-256), [bounded command and
toolchain](resolution_witness.md#fixed-comparison-evidence) and
[#354 manifest, empty lib.rs and two dependency slices](support_direct.md#inputs-and-prior-evidence).
Omit the old client. Add these two files under src/source in each fresh
package (17 definition blocks including two Structures, one theorem).
The Structure blocks are intact. Local declaration indices in the slice
are independent of those in the complete module.

```sh
sed -n '10,18p;40,52p' formal/source/staged_origins.miz > "$src/source/staged_origins.miz"
{
  echo 'import ..fol.syntax, .proof_obligations, .staged_origins;'
  echo
  sed -n '118,129p;150,156p' formal/foundation/collection_lemmas.miz
  cat formal/source/support_event.miz
} > "$src/source/support_event.miz"
```

Ran `cargo-mizar mizar verify --offline --locked` once per input. Each
control changes only the indicated line of the fragment before assembly.
All proof bodies are byte-identical. UTC on 2026-12-28.

| Case | Outer statement change | Start–end | Exit |
| --- | --- | --- | ---: |
| event | None | 21:53:10.902207632–11.637665942 | 0 |
| indirect | 8, d in stat instead of d in static_keys | 21:53:22.236423695–22.945359691 | 1 |
| table | 9, F.premises instead of F.side_direct | 21:53:23.031666467–23.740587555 | 1 |
| late | 12, L.extension_event instead of L.declaration_event | 21:53:23.829669344–24.537924078 | 1 |

All stdout and successful stderr empty. Each refusal produced exactly
`cargo mizar: formal: source.support_event: kernel.theorem.unproved`
and LF on stderr. Assembled entry SHA-256 in run order

```text
147e9bceb039fe13932e01d1df4808e77fe8aa21f952ca4cf7bf2b7e48160032
bcd42d11a681375c1db22da1f793602ceb6daf2944d15f0173210c0aa3ed94cd
3ded9f245c773291959465b23f7da2e4428f7178a9f9f96072a2904e34078221
e72addd36741684d5bc13daebb7634fcba60bd11a09e1248f92feb963ff25a9a
```

Counterexamples concern the projected guards only. Take U = static_keys
= {1}, a single row at 1, empty context there, no failures, event count
3, declaration 2, extension 3, side value empty at 1, K = stat and the
four other union components empty. For indirect, give the row dependencies
{0}, hence stat = {0,1}. Choose d = 0 outside U. For the other controls
use empty dependencies and d = 1. For table, put the graph in premises
and leave side_direct empty. For late, set declaration to 1. Then d
precedes extension but does not precede declaration.

### Separate static audit

The author checked the eight projected clauses, the substitution k ↦ d
and the entire local implication after the five field substitutions
against the fixed texts. A separate reviewer recorded the argument and
control predictions before reading the results, reconstructed the inputs
by named blocks from Git and checked 28/28 package inputs, 48/48 capture
files and 17/17 fixed source files. The first audit script matched
Structure references as well as declarations. Restricting that search to
declarations fixed the audit. No comparison reran. Shared captures cannot
rule out capture or build errors. No fresh rebuild or signed reproduction.

Local handoffs with SHA-256

```text
92abfd0d275b880f9db034aa623194502b9771f5774475aa18d2b28f7bd15a87  /tmp/typed-support.zuFNwwNt.tar.gz
9e3f6ed1edf701ae4c66d39229f11783467149be4cce3bbf6a0e9de531193da0  /tmp/formal-event-audit.dxhFsbsU.tar.gz
```

No original definition or target changed. No admission, build, solver,
standalone local or full check, pilot execution, R generation or P ⇒ R
validation.

[pred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L442
[quant]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L574-L592
[scope]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L310-L321
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4987-L5006
[prefix]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5925-L5969
[block]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5651-L5704
[instance]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6580-L6614
[law]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5970-L6001
