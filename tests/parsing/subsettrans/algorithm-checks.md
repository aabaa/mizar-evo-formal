# Can the importing pilot run?

[Owner handoff][owner] after [#73][base] · 2026-12-16

**The dependency closure still cannot be type-checked.** At the Formal
pin the first dependency fails syntax. Processor #88 gets further, but
its module loader cannot publish even the first public functor. A separate
local checker accepts a small Algorithm control. No pilot Algorithm
reached lowering or execution. These are processor capability tests on
Formal's own source files. No processor binding enters the Tracer.

| Revision of aabaa/mizar-evo | Use |
| --- | --- |
| O `22d63fd0673b9b00e589ef4c363f67ca350277ec` | [Unchanged Formal pin](../../../docs/upstream-spec.md), INIT-02/v1 |
| E `9a1ca42bbf29c1658fd166f067527a658d2b3b9e` | Comparison at the revision of the [strict import capture](README.md) |
| N `605bc144904599b4e6d060f5b9f67861cf863134` | Later comparison of Cargo command availability only |

## Dependencies and imports

`pilot_pair` calls provider and client, both using the restricted formula
and cursor routines. The prefix and application paths call `pilot_group`
and `pilot_head`. The six pilot files also use FOL syntax, SRC-01 syntax,
P0 parsing relations and LIB-01 collections. Their transitive dependencies
add LIB-01 integers and data. [The new term step](https://github.com/aabaa/mizar-evo-formal/blob/a0c3d0d0a81ac7f8f942ee1a7cb5b3834b297f96/tests/parsing/subsettrans/terms.miz) adds no
external dependency.

- **O.** All seven local files parse individually. FOL syntax and then
  integers, collections, data, SRC-01 and P0 give diagnostic/recovery counts
  38/36, 22/22, 24/24, 24/23, 49/46 and 45/44. The first FOL diagnostic is
  `malformed_formula_expression` at bytes [4379,4394). See the existing
  [predicate-call controls and O A.9](../../capabilities/README.md#owner-handoff).
  Collecting direct lexical summaries does not require a successful parse
  of those dependencies.
- **E.** All 13 files parse and pass local declaration collection.
  [E §12.2][roots] lets us stage a single scratch Cargo package named
  `formal`. For example, `formal/fol/syntax.miz` becomes `src/fol/syntax.miz`.
  This package layout is a comparison assumption. [The import probe](https://github.com/aabaa/mizar-evo-formal/blob/a0c3d0d0a81ac7f8f942ee1a7cb5b3834b297f96/tests/parsing/subsettrans/imports.rs)
  asks [E's locked resolver][load] to load source from disk with no saved
  interfaces. It runs the [bounded reference check][references] only after
  a successful load.
- In #73 both FOL and source syntax imports defaulted to the
  [alias][alias] `syntax`. The whole load failed with
  [`path.DuplicateAlias`][conflict]. Removing only the new aliases in
  scratch reproduces that failure. Use `as FolSyntax` at each collision,
  including the one in P0 ([O §12.3][imports]). Paths, import order and
  mathematical definitions of P0 stay intact.
- With aliases, loading `whole`, `terms`, `source.parsing` or `fol.syntax`
  stops at `declaration.unsupported-interface`. [FolZeroDef alone][zero]
  reproduces this. E's [public interface cases][interface] omit functors
  and structures. There is no type verdict on the body. The first useful
  upstream step is to carry this public functor through interface formation,
  check its result guard and then retry the actual module closure.
- **Import control.** A caller passes a set A to an imported set parameter
  of `retain`. E returns one checked reference. Replacing only the actual
  with an object v fails at `checker.operand-type`. [E §3.5][widen]
  permits widening in the other direction. This tests an imported operand,
  without certifying either Algorithm body or the pilot's lock.

## Local Algorithm checks

[The local probe](https://github.com/aabaa/mizar-evo-formal/blob/a0c3d0d0a81ac7f8f942ee1a7cb5b3834b297f96/tests/parsing/subsettrans/types.rs) reuses [the syntax probe's](../../capabilities/parse.rs)
direct lexical provider, refuses diagnostics or recovery, collects local
symbols and prints the Algorithm names. On files with Algorithms it passes
the original node indices, kinds, anchors and children to the processor's
`check_source_algorithm_types`. Only success permits
`lower_source_algorithms`. Each invocation checks one **file**. A rejection can precede inspection
of individual Algorithm bodies.

| Input and independent expectation | O | E |
| --- | --- | --- |
| [Identity](../../capabilities/identity.miz) returns its sole object parameter as declared ([O §20.1][params]) | Checked, Core diagnostics 0, seeds 0 | Same |
| Replace both `object`s by `set`. The return still has the declared type. Separately change only `return a` to `return b` in the original. No b is in scope ([O §4.6][scope]). | Both give `algorithms.unsupported_source_types` | Same |
| [Missing semicolon](../../capabilities/invalid_return.miz) violates [O §20.2.6][return] | One `missing_semicolon` at [180,183), no recovery. Stopped before collection | Same |
| `head`, `group`, `cursor`, `restricted`, `terms` | Collected, then `algorithms.unsupported_source_types` | Same |
| `whole` | Collection stops at `DuplicateDeclaration SrcInput` | Three Algorithms collected, then `algorithms.unsupported_source_types` |
| `words` | Collected, zero Algorithms | Same |

The [O][otype] and [E][etype] ordinary routes require a narrow
single-parameter `object` profile for a value-returning definition.
The set control needs no imports, cursor operations or records to expose
that limit. The same error on the unbound return supplies no evidence
of a specific scope diagnostic. Core seed counts give no VC discharge credit.

**Selector reproducer.** In [the replay](https://github.com/aabaa/mizar-evo-formal/blob/a0c3d0d0a81ac7f8f942ee1a7cb5b3834b297f96/tests/parsing/subsettrans/probe.sh), `Both` has
`field first_input -> Leaf;` and `field second_input -> Leaf;`.
[O §5.2][fields] makes the identifiers before the arrows distinct selectors.
O reports `DuplicateDeclaration Leaf` even with distinct names.
[Selector extraction][selector] uses [preferred spelling][spelling],
which can pick the type token. E collects both. Renaming the second field
to `first_input` gives the same O diagnostic and E's
`DuplicateDeclaration first_input`. Keep the two typed inputs in
`PilotPairResult`. A set-only pair would violate [O §3.4][hierarchy].

## Execution boundary

The `mizar build` check profile exits 3 at filesystem bootstrap on O
and E. [E][ecli] and [N][ncli] both exit 1 with
`expected one Mizar source` on `cargo mizar check` and `build` before
checking the multi-file package. The separate import probe bypasses
only this command restriction.

Even with complete typing, [O §§20.9.2–3][runtime] give no MVM body
to an ordinary `equals` or `means` functor. The very first result
construction in `pilot_pair` needs `fol_zero`. The first gate needs
decisions for `src_input` and `pc_inventory`. Traversal also needs
`pc_get`, `pc_length`, `pc_add`, concrete equality, sequence and record
operations. [E §20.0][execution] requires implementations and admitted
representations throughout executable branches. Even the successful
object control gives no executable representation for arbitrary sets.
No verified library bindings, ground invocation, runtime artifacts,
codec, normal return, proof or production validity result follow.

## Local replay

For the recorded 54 cases use the exact [Formal #74 head](https://github.com/aabaa/mizar-evo-formal/commit/a0c3d0d0a81ac7f8f942ee1a7cb5b3834b297f96).
Run from a Formal Git checkout on Linux with Bash, GNU tools, cached
dependencies, Rust and Cargo 1.99.1 and the three processor revisions
O, E and N available in the upstream Git repository.

```bash
work=$(mktemp -d)
git archive a0c3d0d0a81ac7f8f942ee1a7cb5b3834b297f96 | tar -xC "$work"
(cd "$work" && UPSTREAM=/path/to/mizar-evo bash tests/parsing/subsettrans/probe.sh)
```

[The script](https://github.com/aabaa/mizar-evo-formal/blob/a0c3d0d0a81ac7f8f942ee1a7cb5b3834b297f96/tests/parsing/subsettrans/probe.sh) archives the three commits read-only, uses private
targets, seeds each probe lock from the matching archive, builds offline
and repeats with locked dependencies. It prints its scratch directory.
Keep the manifests, locks, inputs, binaries and per-case `.out`, `.err`
and `.status` files there. The 54 invocations include expected nonzero
exits. Inspect actual names and diagnostic counts as well as the status.
The two syntax invocations each include 19 files. The 38 single-file
runs include zero-Algorithm declaration controls. The remaining 14 are
six CLI attempts and eight import observations. Probe snapshot IDs are
fixtures. Shared lexing and processor code can mask common errors.

### Later launcher

The [current probe.sh](probe.sh) requires a Formal Git checkout containing
[`82b1a605`](https://github.com/aabaa/mizar-evo-formal/commit/82b1a6057670cb3a5f87285f550f2aabad5223db).
It runs `git archive` for the #97 inputs. A standalone source export lacks
that history. Run `UPSTREAM=/path/to/mizar-evo bash tests/parsing/subsettrans/probe.sh`
from the checkout root for this variant. Its arrays add `rows.miz` to the
seven pilot files. With six dependencies and six controls this schedules
20 files per syntax invocation and 40 individual checks. The two syntax,
40 individual, six CLI and eight import invocations total **56 planned**.
The historical results above cover only the earlier 54.

The [strict production pair](README.md#replay) has its own workspace
and independent verification requirements.

[owner]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7751771449
[base]: https://github.com/aabaa/mizar-evo-formal/commit/b497a1c37ba850acd355150994ea681c56554e1c
[zero]: ../../../formal/fol/syntax.miz#L8-L10
[imports]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/12.modules_and_namespaces.md#L125-L181
[params]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L69-L142
[scope]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/04.variables_and_constants.md#L229-L255
[otype]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/crates/mizar-checker/src/type_checker.rs#L1280-L1338
[fields]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md#L35-L61
[selector]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/crates/mizar-resolve/src/symbols.rs#L5070-L5093
[spelling]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/crates/mizar-resolve/src/symbols.rs#L6104-L6108
[hierarchy]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md#L130-L151
[runtime]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L1251-L1299
[return]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L506-L512
[roots]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/12.modules_and_namespaces.md#L25-L49
[load]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/crates/mizar-resolve/src/imports/interface.rs#L80-L114
[references]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/crates/mizar-checker/src/source_sequent.rs#L509-L547
[alias]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/crates/mizar-resolve/src/imports.rs#L302-L306
[conflict]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/crates/mizar-resolve/src/imports.rs#L1595-L1609
[interface]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/crates/mizar-resolve/src/imports/interface.rs#L358-L387
[widen]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/03.type_system.md#L202-L220
[etype]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/crates/mizar-checker/src/type_checker.rs#L1630-L1664
[ecli]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/crates/mizar-driver/src/bin/cargo-mizar.rs#L67-L87
[execution]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/20.algorithm_and_verification.md#L70-L93
[ncli]: https://github.com/aabaa/mizar-evo/blob/605bc144904599b4e6d060f5b9f67861cf863134/crates/mizar-driver/src/bin/cargo-mizar.rs#L448-L472
