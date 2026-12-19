# Algorithm type correspondence: Formal pin and processor main

**12/20 第1回・Z4 · 2026-12-20 JST · unsigned author comparison**

The same plain-set identity that stops at typing on the Formal pin reaches
local typing and Core on main. Its main postcondition generator still
refuses the Core. Structure arguments and the five-field selector example
stop at local typing on both revisions. Type-parameter arguments parse but
stop at typing; type-parameter results stop at syntax. Removing brackets
does not remove the latter stop. None establishes general selector,
Template, linked Algorithm or execution support.

The bounded object control exposes a separate proof-policy difference:
the production return-reflexivity helper returns Kernel `Accepted` on both
revisions, but release policy returns `DischargedBuiltin` at the pin and
`RejectedByPolicy / IndependentEvidenceRequired` on main. Process exit 0
is not proof acceptance. No Formal target or tracked original assertion
receives new proof credit.

## Scope, revisions and evidence reuse

Authorized task: [Formal #60 Z4][formal-z4] and [processor #30 Z4][upstream-z4].
Dependencies and handovers were read before measuring. This is a comparison
of small import-free capability inputs, edition 2026, using the existing
LIB-01/#60 launchers. It does not extend INIT-02/v1 or TR-02/P0.

| Input | Commit | Root tree |
| --- | --- | --- |
| Formal base | `be568c223111c4fd6f8a8913d689d5f6ac1f0262` | `483f03a3013764e601133f32151d39c5d228cc62` |
| O: Formal specification and processor pin | `22d63fd0673b9b00e589ef4c363f67ca350277ec` | `66a834ce653e86ebf4b8a3555feba0e67c6519fb` |
| M: processor latest main at intake | `d2d73c48823bb6488324bc766ad1077112ff2cd3` | `69305e7e90faacab2f7cdfc39891f390112b74e2` |
| LIB-02 original evidence, Formal #141 | `fee509036b0d310643de64676108157c2c7af695` | `8e790732c8ed618d6bb2dba8996d8f57673f6d1c` |
| Z1 additional evidence, Formal #141 | `10a7aaf16a0f5fcb612f0eb5ed928be12e080a4f` | `bfe7eadc067417a81da22d1d03378c92c24463ac` |

GitHub main and the sibling checkout's `origin/main` agreed on M. The sibling
working HEAD was older (`468e20fd`); it was not used as latest main. Both
processors were exported from its Git object store into disposable `/tmp`
copies. The sibling checkout was read-only, including its untracked files.
The Formal pin, TCB, axioms, inference rules and acceptance criteria remain
unchanged. Changed formal definitions: **none**. No implementation, spec,
migration, merge or release decision is included.

| Existing record read and reused | Applicable result and limit |
| --- | --- |
| [T2/#212 handover][t2], S2 [type table][s2-types] and [115-site table][s2] | #125/388 inputs at `cc91e16f`: 25 direct Structure-argument stops, comprising 18 local predicates, five imported predicates and two imported set-result functors. The 15728 predecessor stop belongs to T3. No new 25-site or 115-site run. |
| [T2 isolated records][t2] at `3e601494`, based on `9b266be6` | 45 patched-copy conditions: 19 collections, 18 prerequisite passes, six auxiliary proofs. Algorithm gates and original-site results were not repaired. No patch was used here. |
| [T3/#211][t3], X7 [#203][s3], [#204][s4], and [Formal #136/T8][t8] | Preserve predecessor/direct, changed-goal/original and patched/unmodified distinctions. T8's 17 originals did not reach post-type citation eligibility. The 13/3/1 citation partition is from changed-goal controls. X7's additional-audit/HOLD dispositions remain in force. |
| [T5 run record](limits-t5.md), [T6/W3 handover](pilot-w3-witnesses.md#first-stops-and-proof-boundary), [T7][t7] and T8 Issue handovers | Auxiliary mathematical results and the original program-position checks remain separate. #125/388 and #126/417 series are not combined. Tracked original assertions remain 1/4 (31790 only). |
| [LIB-02 original raw record][lib02-raw] | Reuse O syntax and local intake/type/Core for identity, setid, row, template, duplicate and invalid_return; no baseline rerun. |
| [Z1 additional raw record][z1-raw] | Reuse all three missing O Template variants. Their bytes match Z4's deterministic variants, 3/3. Z4 did not repeat those pin measurements. |

The source bytes, raw new commands/streams/statuses/timestamps, inherited
LIB-02/Z1 text, generated launchers, locks and metadata are retrievable in
[observations.json.gz](../tests/capabilities/z4/observations.json.gz).
Full input SHA-256 values are in its `metadata.inputs`; no temporary directory
is needed to recover them. [reproduce.py](../tests/capabilities/z4/reproduce.py)
constructs all twelve inputs, using the unchanged identity/invalid-return
fixtures and the exact [row](../tests/capabilities/z4/row.miz) and
[Template](../tests/capabilities/z4/template.miz) bytes from #141.
Z1's `template_no_brackets_*` filenames are mapped to Z4's
`template_nobrackets_*` case IDs by byte hash. The local module path differs
for these two filename spellings; there are no imports, qualified uses or
module-name tokens in these inputs. No cross-module identity claim follows.

## Separate routes and stage results

There is no single combined six-stage acceptance run. The unchanged
`types.rs` route performs syntax checks, declaration-shell/signature
projection, local Algorithm inventory, local typing and Core lowering in
that order. Its `collected Algorithms` output is an inventory, not semantic
obligation collection. The new [collect.rs](../tests/capabilities/z4/collect.rs)
route separately invokes M's `source_sequent::check_source_definitions`,
using edition-bound source intake. That mathematical definition collector
refuses these complete Algorithm inputs; it is not a general executable
Algorithm collector. O has no `source_sequent` module. Neither observation
is composed with a different route into whole-module acceptance.

In the table, **D/I** means declaration projection and local Algorithm
inventory (`pass/1` = no projection diagnostic, one Algorithm). **C** means
the separately attempted production source-sequent obligation collection.
**NR** = not reached after an earlier refusal; **NA** = named API unavailable
on O. `unsupported` records `algorithms.unsupported_source_types`.
`C-refusal` records `subset.source.unsupported_or_inconsistent` on the
separate mathematical collector. Each paired cell is **O / M**.

| Same-byte input | Syntax diagnostics/recovered | D/I | C | Local typing | Core | Contract/proof endpoint |
| --- | --- | --- | --- | --- | --- | --- |
| `identity`: object → object | 0/0 / 0/0 | pass/1 / pass/1 | NA / C-refusal | pass / pass | pass / pass | Open VC on both; dedicated proof/policy results below |
| `setid`: set → set | 0/0 / 0/0 | pass/1 / pass/1 | NA / C-refusal | unsupported / pass | NR / pass | NR / postcondition generation refuses Core |
| `rowarg`: Structure argument, return r as object; no selector | 0/0 / 0/0 | pass/1 / pass/1 | NA / C-refusal | unsupported / unsupported | NR / NR | NR / NR |
| `row`: Structure argument, return r.goal as set | 0/0 / 0/0 | pass/1 / pass/1 | NA / C-refusal | unsupported / unsupported | NR / NR | NR / NR |
| `typearg`: x:T argument, object result, `[T]` | 0/0 / 0/0 | pass/1 / pass/1 | NA / C-refusal | unsupported / unsupported | NR / NR | NR / NR |
| `typereturn`: x:object, result T, requires x is T, `[T]` | 3/2 / 3/2 | NR / NR | NR / NR | NR / NR | NR / NR | NR / NR |
| `template`: x:T, result T, `[T]` | 3/2 / 3/2 | NR / NR | NR / NR | NR / NR | NR / NR | NR / NR |
| `template_nobrackets_t`: x:T, result T, no brackets | 3/2 / 3/2 | NR / NR | NR / NR | NR / NR | NR / NR | NR / NR |
| `template_brackets_set`: x:T, result set, `[T]` | 0/0 / 0/0 | pass/1 / pass/1 | NA / C-refusal | unsupported / unsupported | NR / NR | NR / NR |
| `template_nobrackets_set`: x:T, result set, no brackets | 0/0 / 0/0 | pass/1 / pass/1 | NA / C-refusal | unsupported / unsupported | NR / NR | NR / NR |
| `duplicate`: repeated support field | 0/0 / 0/0 | duplicate refusal / duplicate refusal | NR / NR | NR / NR | NR / NR | NR / NR |
| `invalid_return`: missing statement semicolon | 1/0 / 1/0 | NR / NR | NR / NR | NR / NR | NR / NR | NR / NR |

Both Core successes report `diagnostics=0 seeds=0`. This does not mean
there are no contract obligations. The existing production postcondition
generator emits one **Open** `AlgorithmPostcondition` for object identity
on both revisions. For M/setid it returns
`algorithms.postcondition.unsupported_core`; no set VC or set proof follows.
The seven M collection refusals are not seven Kernel proof failures.

The diagnostic-only syntax launcher exits 0 even when `observe` reports
rejected syntax. Stage classification uses diagnostics and recovered nodes,
not that exit status. For the negative return control, AST presence and zero
recovered nodes still accompany a real missing-semicolon diagnostic.

### Template 2×2 and diagnostic bytes

All three diagnostics in each rejected T-result condition point to the
same return-type byte. Intervals are zero-based, half-open UTF-8. O and M
agree on the following syntax observations; O's rows are inherited, not rerun.

| Brackets / result | SHA-256 | Diagnostic interval and actual bytes | First stop |
| --- | --- | --- | --- |
| `[T]` / T | `39ecc7f3072c3e9ef1fcc9882db0c8b4d8dccebc87a51cbad4506660f371976d` | [229,230) = `T`; `[T]` is [219,222) | Syntax, 3 diagnostics/2 recovered |
| none / T | `85f4ef4eee641f1bfcbc902e707bb9431d77843cf1374efda014f888d64f4195` | [226,227) = `T` | Syntax, 3/2 |
| `[T]` / set | `5340ba85d26ca723fb1c7baf5ebf0569ad6ae6541e052b893bfae791e2aefe6d` | No syntax diagnostic | Local typing unsupported |
| none / set | `1e40dd2282046e7e2c2d0c98f6c183a0a504d6580c10cab5e462d545de920edd` | No syntax diagnostic | Local typing unsupported |

The object-result `typearg` also parses cleanly with `[T]` on both versions.
Thus the original diagnostics do not establish rejection of the bracket
suffix itself. They localize a type-parameter return-syntax limitation for
these exact declarations. They establish neither generic binding nor
instantiation correctness. `typereturn` has the same three messages at
[234,235) = `T`. The original #141 prose incorrectly called byte 229 `[`;
[Z1 corrects that attribution][z1-fix] while retaining the old raw evidence.

### Bounded object proof and policy

After the open-VC observation, a separate probe invokes the unchanged
production `check_source_algorithm_return_reflexivity` with release policy.
The helper regenerates the return-profile VC and canonical evidence and
invokes the production Kernel/policy machinery. No host semantics or host
proof was substituted. These are two additional endpoint measurements on
the existing object control, not a replay of the case set.

| Returned payload | O | M |
| --- | --- | --- |
| VC 0, Kernel | `Accepted` | `Accepted` |
| VC 0, release policy | `DischargedBuiltin` | `RejectedByPolicy`, `IndependentEvidenceRequired` |
| Out-of-range VC 999 control | `algorithm.return.handoff.invalid_projection` | Same refusal |
| Process exit | 0 | 0 |

The returned target fingerprint is identical, algorithm ID 18, digest
`2043b43658ca5aa08dc1b74703b6d5ae9c18e0405240ad8e63c11cc79087c274`.
Both report an in-process SAT check with two variables, three clauses and
643 canonical bytes, no used axioms and no policy taint. This operational
Kernel report is not an independently authenticated source/specification
proof. M's explicit policy refusal must be retained. No ATP or Algorithm
runtime was invoked by this experiment.

## Y5: mathematical validity, processor acceptance, independent authentication

The three columns below are independent. Mathematical arguments are hand
reasoning against the pin, not newly mechanically proved Formal lemmas.

| Case family | ① Mathematical validity and assumptions | ② Current processor acceptance | ③ Specification-level independent evidence authentication |
| --- | --- | --- | --- |
| Object and set identities | Reflexivity establishes the stated normal-return equations; no nontrivial library premise. | Exact stages above. O/object has bounded built-in release acceptance; M/object is policy-rejected. M/set reaches Core only. | Not established for either revision. No separate source-bound independent authenticator was demonstrated. A Kernel `Accepted` or audit signature cannot replace it. |
| Structure argument / selector | [§3.4][types] makes Structure a subtype of object, not set. Returning r as object preserves it. [§5.7][structures] gives the declared owner's set-valued goal field under r:Lib02Row. | Both local routes stop before these body/selector judgments can be established. | NR: no authenticated selector correspondence, owner/state extraction, codec or row round trip. T2 auxiliary results retain their separate scope. |
| Type argument / guarded type result | Widening x:T to object is valid for a well-formed T. A normal return of x in T requires its full guard; `typereturn` explicitly assumes x is T. | Argument control stops at typing; guarded result stops at syntax. The requires clause was not semantically checked. | NR: no generic argument/result or substitution witness was authenticated. |
| Template 2×2 | Abstract T-identity is valid. T→set is not uniformly valid: take a Structure type and a non-set instance ([§3.4][types]). Bracketed Algorithm syntax is specified in [§18.8.4][templates] and [§20.1.1][algorithms]. Omission of the schema list remains Z3's specification question. | T-result syntax refuses independently of bracket deletion. Set-result mutations parse but their unsupported-type refusals do not establish detection of that mathematical counterexample. | NR: no checked instantiation or specification-level evidence. Do not decide the separate §18.8.2/§18.11 theorem-schema inconsistency here. |
| Invalid controls | Duplicate field identity and missing required semicolon violate declaration/syntax rules. | O/M refuse at the intended early boundaries. VC 999 refuses the requested out-of-range projection. | These boundary refusals supply no general proof of the processor or evidence authenticator. |

**Drafted:** report, preservation of exact inputs and mathematical reasoning.
**Mechanically checked:** the named local stages and actual proof/policy
payloads above. **Executed:** parser/checker/VC/proof helper software only;
no Algorithm execution. **Proved:** no new Formal theorem, translation
correspondence, representation equivalence, or spec-level independent
authentication. Local/linked pilot execution, independent R generation,
integrated P ⇒ R, M1c and G3 remain outside the demonstrated result.

## Reproduction, checks and exceptions

The [author intent](../tests/capabilities/z4/intent.md) precedes the new
measurements; its missing-proof addendum is explicitly later. Neither is
a blind N1 audit. The archive retains the initial recipe and intent bytes,
generated VC/proof sources, per-revision dependency locks and binary hashes.
Environment: Linux x86-64, Rust/Cargo 1.99.1, Python 3.12.3, offline then
locked/offline builds, separate targets, two Cargo jobs per revision,
debug=0 and incremental=0. Inherited runs used the same tool versions.
Only `z4-probe` was added to each source lock's package identities; unused
workspace packages were pruned (93 O, 98 M). No retained version, registry
source or checksum changed. No timing or memory comparison is claimed.

The actual new measurements comprise **37 process records**: O three
syntax, two local type, one VC and one proof-helper call; M twelve syntax,
eight local intake/type, seven separate collection, two VC and one
proof-helper call. The archive also retains ten build attempts/statuses,
including the two initial failures. Counts include controls and separate
routes; they are not counts of proved inputs. O's other nine syntax and
intake conditions are inherited from LIB-02/Z1. There was no full-suite run.

To reconstruct in a fresh disposable directory, from this repository root:

```sh
python3 -B tests/capabilities/z4/reproduce.py prepare /tmp/z4-new --upstream "$HOME/mizar-evo"
python3 -B tests/capabilities/z4/reproduce.py build /tmp/z4-new --side pin
python3 -B tests/capabilities/z4/reproduce.py build /tmp/z4-new --side main
# Select only a missing/authorized condition; each record path refuses overwrite.
python3 -B tests/capabilities/z4/reproduce.py measure /tmp/z4-new --side main --case setid --route types
```

Use `syntax`, `types`, `collect`, `vc` or `proof` only for the respective
recorded route. `collect` exists only on M. The archived record keys and
commands identify the complete actual selection. Reuse the archive before
dispatching any repeat; this recipe does not authorize a new full retest.
The shared parser, declaration extractor and local type launcher can mask
common defects. Differential agreement and AST validation establish no
faithful source parsing or independent semantics.

Exceptions were preserved without replacing established observations:

- The new VC-launcher copy initially retained a relative `include!` path.
  Both builds exited 101 before any new language measurement. Only that
  include path was fixed; build continuation and its locked check succeeded.
  No measured condition was rerun for this repair.
- A later read-only lock diagnostic incorrectly expected all unused
  workspace packages to remain in the probe lock. Its assertion failed;
  the corrected retained-identity comparison succeeded. This was a record
  check, not a failed language input. No measurement was rerun.
- Z1's filename/namespace exception and continuation remain in its inherited
  raw record. No Z1 condition was remeasured here.

Offline record checks verified all 47 new record identities and raw stream
digests, all twelve constructed input hashes, all Template diagnostic-byte
positions, and the actual proof-policy distinction despite exit 0. The
negative declaration/syntax/projection controls retain their refusal stages.
Local document links and `git diff --check` passed. Fresh independent audit
and signed review are outstanding under the existing [audit evidence
#63](https://github.com/aabaa/mizar-evo-formal/issues/63) route; this Draft
does not claim them.

The [research agenda][agenda] was consulted for missing reproduction and
stage distinctions only. Existing records and signed expectations remain
intact. Share these observations back through #60/#30; any implementation,
specification clarification or further original-site dispatch remains with
those existing tasks and its owner authorization.

[formal-z4]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7869757055
[upstream-z4]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7869756352
[t2]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7865134977
[t3]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7863315602
[t7]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7863175048
[s2-types]: https://github.com/aabaa/mizar-evo-formal/blob/8682a285aefabd64aff9c2d4c9080108366a5e30/docs/pilot-115-s2-types.tsv
[s2]: https://github.com/aabaa/mizar-evo-formal/blob/8682a285aefabd64aff9c2d4c9080108366a5e30/docs/pilot-115-s2.tsv
[s3]: https://github.com/aabaa/mizar-evo/pull/203
[s4]: https://github.com/aabaa/mizar-evo/pull/204
[t8]: https://github.com/aabaa/mizar-evo-formal/pull/136#issuecomment-7866806241
[lib02-raw]: https://github.com/aabaa/mizar-evo-formal/blob/fee509036b0d310643de64676108157c2c7af695/tests/capabilities/lib02/results.txt
[z1-raw]: https://github.com/aabaa/mizar-evo-formal/blob/10a7aaf16a0f5fcb612f0eb5ed928be12e080a4f/tests/capabilities/lib02/z1/results.txt
[z1-fix]: https://github.com/aabaa/mizar-evo-formal/commit/10a7aaf16a0f5fcb612f0eb5ed928be12e080a4f
[types]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md#L132-L151
[structures]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md#L320-L357
[templates]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/18.templates.md#L792-L802
[algorithms]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L79-L97
[agenda]: https://github.com/aabaa/mizar-evo-research/blob/afc1fc0645316f3e15dab6040682354f27474623/research-agenda.md
