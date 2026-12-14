# Independent reproduction of PR #65

**[Issue #63][issue] · I63 · 2026-12-14 JST · FOL-01/v1**

**S rejected the duplicate declaration. Cyclic detection remains
unconfirmed.** The full draft, its first definition and the self-reference
all parsed cleanly and passed declaration collection. The type runner
reported the same input-extraction failure on all three. It gave no type
judgment, even for the ordinary empty set.

This reproduces the [merged procedure][recipe] on branch
`issue-63-independent-reproduction` at Formal
`eed24176f7a8509e8a330ac77f1d7dd8d44e67a5`. The [transcript][log] retains
both streams for every build and probe, including warnings, empty streams
and the full payload diagnostic. The [commands](#rebuild-and-replay)
reconstruct the inputs and sidecars from source.

## What the tools did

Each linked row gives the separate one-file invocations. Syntax records
the launcher exit and its printed verdict. Each declaration and type cell
is **one discovered and executed case**, with the process exit first.
Exit 0 there means 1 passed, 0 failed, 0 errors. Exit 1 means 0 passed,
1 failed, 1 error. Each CLI cell is one invocation with **zero package
checks**. Dashes mean no invocation.

| Input and raw streams | Syntax | Declaration | Type runner | CLI |
| --- | --- | --- | --- | --- |
| [Original draft](semantic-checking-reproduction.txt#L159-L214) | 0 clean | 0 pass | 1 extraction | 3 |
| [`zero` · minimal](semantic-checking-reproduction.txt#L215-L269) | 0 clean | 0 pass | 1 extraction | 3 |
| [`twice` · duplicate](semantic-checking-reproduction.txt#L270-L325) | 0 clean | 1 conflict | 1 lower stage | 3 |
| [`cycle` · self-reference](semantic-checking-reproduction.txt#L326-L380) | 0 clean | 0 pass | 1 extraction | 3 |
| [`relabel` · distinct labels](semantic-checking-reproduction.txt#L381-L432) | 0 clean | 1 conflict | 1 lower stage | — |
| [`badit` · unavailable result](semantic-checking-reproduction.txt#L433-L483) | 0 clean | 0 pass | 1 extraction | — |
| [`ordered` · earlier reference](semantic-checking-reproduction.txt#L484-L534) | 0 clean | 0 pass | 1 extraction | — |
| [`forward` · later reference](semantic-checking-reproduction.txt#L535-L585) | 0 clean | 0 pass | 1 extraction | — |
| [`nosemi` · missing terminator](semantic-checking-reproduction.txt#L586-L592) | 0 rejected | — | — | — |

The eight ordinary declaration runs yielded six passes and two conflicts.
All eight type runs failed the harness assertion. The table abbreviates
the actual singleton detail lists as follows.

| Result | Assertion on stderr | Actual detail key |
| --- | --- | --- |
| Conflict | `E-DECLARATION-SYMBOL-ASSERT` | `declaration_symbol.signature.same_signature_definition_conflict` |
| Lower stage | `E-TYPE-ELABORATION-ASSERT` | `type_elaboration.lower_stage.declaration_symbol.signature.same_signature_definition_conflict` |
| Extraction | `E-TYPE-ELABORATION-ASSERT` | `type_elaboration.external_dependency.ast_payload_extraction` |

All corpus runs printed counts on stdout and nine warnings on stderr
(seven missing optional roots, planned requirement with no tests and
sidecar naming). The original type run also warned about size, for ten.
The [CLI][cli] printed `mizar: filesystem build bootstrap is unavailable`
on stderr with empty stdout after argument parsing, before workspace I/O.
Only the original CLI target was in PR #65. The other three give separate
exit values for the requested controls.

The [original syntax batch](semantic-checking-reproduction.txt#L140-L158)
exited 0 for seven files, six clean and one expected rejection. Both
predicate controls parsed cleanly. `invalid_return.miz` had one
`missing_semicolon` at bytes `180..183`. The nine single-file runs above
include explicit `clean` checks for `twice` and `cycle`, which were only
`observe` in the batch. `nosemi` had one `missing_semicolon` at `56..59`.
Every parse produced an AST with zero recovered nodes. Only the two
rejected parses had diagnostics. All syntax output went to stdout.
The [launcher][probe] returns success for a matched `reject` request.

## Expectations derived from S

The [English specification at S][spec] supplies the rules. The processor
and the PR's `pass` settings supply observations. I used the following
criteria to distinguish the cases.

- **Original.** The [source][original] uses ordinary `func` and `pred`
  definitions and a `struct` with four fields. Expect their declaration
  roles to be distinguishable, including `fol_zero` as a functor,
  `FolSignature` as a structure and `fol_sentence` as a predicate
  ([§5.2][struct], [§9.10][pred], [§10.13][grammar]). [§14.2.1][calls]
  permits both nonempty predicate argument styles in the controls,
  subject to precedence of complete interpretations. The historical
  filename `invalid_predicate_call.miz` supplies no rejection rule for S.
  The full module's well-typedness is unknown.
- **`zero`.** In [lines 8–10][blocks] the ordinary pattern has no loci.
  An empty enumeration has no element obligations and denotes the empty
  source set, conditional on admitted construction and correspondence
  ([§13.4][sets]). Thus `{}` is the candidate for the `set` result.
  [§§10.1–10.3][func] still require an admitted right side and result
  guard. No separate `means` uniqueness proof is called for.
- **`twice` and `relabel`.** Two blocks can parse. In the same scope the
  second ordinary `fol_zero` repeats the empty parameter signature.
  Changing only the second label to `OtherDef` leaves that signature
  unchanged. Expect a declaration conflict in both, independent of repeated
  label text ([§10.9][conflict], [§19.4.1][overload]). A later report of
  the same conflict adds no evidence about either body.
- **`cycle`, `ordered` and `forward`.** An identifier can occupy a term
  position ([§13.9][term]). A new spelling becomes active only after
  the complete item ([§2.5.2][active]). In `cycle` there is no earlier
  `fol_zero` to use in its own body, and [§10.3.3][func] forbids circular
  admission. By contrast, in source order the second definition can
  refer to an admitted first one in `{fol_zero}`. Reversing just those
  two blocks creates an unavailable forward reference without a cycle.
  Expect the invalid uses to fail binding or admission. Establishing
  cycle detection would require a diagnostic attributable to the
  self-reference with the ordinary control reaching the corresponding
  check. Neither distinction was observed.
- **`badit`.** [§13.9][term] includes `it` among term primaries.
  [§13.1.2][it] denies it a result binding in `equals`. Expect clean
  syntax and a body error even with a fresh, unique signature. This
  invalid body also passed declaration collection. Its semantic
  rejection is unconfirmed.
- **`nosemi`.** Deleting the semicolon after `{}` violates the
  [`func_def` production][grammar]. Expect syntax rejection, just as a
  missing `return` terminator violates [§20.2.6][return]. A diagnostic
  suffices even if the AST has no recovery nodes.

## What the assertions establish

The sidecars ask for empty detail lists on **all** inputs to expose any
difference. The [runner][pass] checks that request. A zero-case report
would be inconclusive. The [declaration check][decl] permits an empty
requested payload list to skip equality. A pass alone therefore gives
no inventory guarantee.

The [separate partial-payload run](semantic-checking-reproduction.txt#L593-L615)
on the original requested only `declaration_symbol.symbol.kind.fol_zero.functor`.
It exited 1 with one case, zero passed, one failed, one error
(`E-DECLARATION-SYMBOL-ASSERT`) and nine warnings. Actual detail keys
were `[]`. The longer **actual** payload after the last `but got` included
all three expected kinds. Counting source lines starting with a declaration
keyword gives 36 `func`, 20 `pred`, one `struct` and four `field` entries.
The actual `symbol.kind` list contains 36 functors, 20 predicates, one
structure and four selectors. Counting the requested key as another
observation would incorrectly give 37 functors. These counts compare
roles only, without establishing complete binding or checked bodies.

The [declaration collector][collect] projects shells and signatures.
The [type runner][dispatch] propagates earlier conflicts before trying
source-specific routes. Its [functor route][route] handles a guarded
form or an [exact fixture profile][profile]. These inputs have no term
cases and fall outside that profile's 262–282 byte range. The
[extraction key][key] is returned when the [fallback][fallback] cannot
extract its `reserve` input. The [node check][guard] and
[allowed forms][nodes] exclude functor definitions. This explains the
observed boundary without inferring a missing package from the key.

Under the [specified phases][phases], parsing, resolution, typing and
proof checking have distinct outputs. For every input there were zero
confirmed type judgments or definition admissions and zero proof runs.
Source-to-AST correspondence remains unverified. No Algorithm, Tracer,
Translation Checker or ATP ran. No proof, coverage or mainline status
changes follow. The [Formal pin][pin] remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec` (O). Its
[earlier evidence][old] was left intact and O was not rerun.
This reproduction leaves #63 open.

## Source and input identity

Isolation was by fresh source exports, Cargo home, target, temporary
directory and test workspaces on this host. The run used local Git
objects, the installed Rust toolchain and cached registry index and
crate archives. It used no earlier Mizar binaries, Cargo build products,
temporary workspaces or standing MF3 resources. The run shared F, S and
the build recipe with PR #65. I derived the language expectations and
additional controls separately. This rerun of the same processor provides
no independent parser or signed attestation.

| Material | Revision or digest |
| --- | --- |
| [Procedure at merge][recipe] | SHA-256 `1380598dfd3579fe0375eb899e94f99d2424b95c6c2c2b19ba2575eb27aeec1c` |
| Formal F, merge's first parent | `cfb23d04134d42af10eafdcb9be5d31a91477a16`, tree `f25c132a87acae6872b4b40cdc772bc92f7224f4` |
| [Processor and specification S][spec] | `092f6fc3c688420c1fa8e80d789cb806d91ab37f`, tree `db5587d7ffb1986675df8f7ee379914a7ebf4176`, English tree `e3c6548c41f5c1d1d75107838e0896ac56f6c60e` |
| F `tests/capabilities/parse.rs` | SHA-256 `51b23a6d7a04d00cfc33c6797aeec1ee2246c14a10a7f133d754cc30e7800d91` |
| S `Cargo.lock`, also initial probe lock | SHA-256 `eeb83a3365d451325c125d63235585d026f5fe00b3d2892cd978514e4bfffd4a` |
| Probe lock after build | SHA-256 `0e71ac8bd6796f2444061e0740860079d883199b84e999400f83ab6a2ef314cb` |

The three scoped Formal diffs and the scoped S-to-plan diff below
exited 0. All five F exports matched their blobs. All 742 exported S
files matched the Git blob IDs during the run and after the probes.
Exporting just the listed paths excludes S's tracked `target` symlink.
No change to upstream or Formal definitions was required.

| Primary input | Lines | Bytes | SHA-256 |
| --- | ---: | ---: | --- |
| `formal/fol/syntax.miz` | 367 | 10160 | `c49710e0fe885bcd6123e9c7f2ec7a865525d444f4f77f62c629a4da2b5f4aae` |
| `zero.miz` | 3 | 62 | `0a8c3d088933312c6d61e1a8654d47ecf47acbe02e91a04207ac5612efec8f79` |
| `twice.miz` | 6 | 124 | `0672883f06bf5aa9c069abd0f2adbc25e18aeadf0f13f18f3e834e56034ec05e` |
| `cycle.miz` | 3 | 68 | `e2f2f90ced7a0670d978180feb1d3d1ebf85e2601580ee1917dcc8a5c5bc62b1` |

All `cmp` calls exited 0, including before and after every corpus
invocation. The syntax launcher used `lib01-probes` with the module
derived from the input path. Each corpus runner [reopened its own copy][input]
as `mizar-test-corpus`, module `tests.miz.pass.fol.fol_001`. Both use
edition 2026. Identical source bytes went through separate frontend runs.
No AST was transferred between stages.

The [transcript][log] groups 34 invocations by input. Each record gives
the capture name used below, exit status, relevant file hashes, and the
length, SHA-256 and complete bytes of stdout followed by stderr. Its own
SHA-256 is `acf234109d82e508a833079c02ab524928783de116a79a398d666428cf689c27`.
The absolute run path `/tmp/i63.lK7x3H0h` is retained in diagnostics.
Paths, binary hashes and timings can vary across builds.

## Rebuild and replay

Run the Bash blocks in order from the Formal repository with the stated
commits available locally. `R` locates the existing upstream Git object
store. A fresh `D` replaces the recorded path. These blocks consolidate
the shell sessions for replay. `capture_i63` saves each child status
before continuing, including deliberate mismatches. Read the saved
status for the child, independent of the shell's final exit.

### Export and build

The [three Cargo invocations](semantic-checking-reproduction.txt#L7-L139)
each exited 0 with empty stdout. The initial probe build took 14.26 s,
its locked repeat 0.01 s, and the locked processor build 1 min 43 s.
The locked repeat reused only this run's build products. The host was
`x86_64-unknown-linux-gnu`, rustc 1.99.1 (`58cf8f9c3`) and Cargo 1.99.1
(`5f94df478`).

```bash
set -euo pipefail
D=$(mktemp -d /tmp/i63.XXXXXXXX)

M=eed24176f7a8509e8a330ac77f1d7dd8d44e67a5
F=cfb23d04134d42af10eafdcb9be5d31a91477a16
S=092f6fc3c688420c1fa8e80d789cb806d91ab37f
R="$HOME/mizar-evo"
U="$D/S"
A="$D/F"
I="$D/input/src"
L="$D/log"
export CARGO_HOME="$D/cargo" CARGO_TARGET_DIR="$D/target"
export CARGO_BUILD_JOBS=1 CARGO_PROFILE_DEV_DEBUG=0 TMPDIR="$D/tmp"
unset RUSTC_WRAPPER RUSTC_WORKSPACE_WRAPPER RUSTFLAGS CARGO_ENCODED_RUSTFLAGS
B="$CARGO_TARGET_DIR/debug"
capture_i63() {
  local name=$1 rc=0
  shift
  "$@" >"$L/$name.out" 2>"$L/$name.err" || rc=$?
  printf '%s\n' "$rc" >"$L/$name.exit"
  printf '%s exit %s\n' "$name" "$rc"
}

files=(formal/fol/syntax.miz tests/capabilities/{parse.rs,invalid_return.miz,invalid_predicate_call.miz,predicate_prefix.miz})
git rev-parse HEAD "$M^1" "$F^{tree}"
git show "$M:docs/semantic-checking.md" | sha256sum
for rev in f1d311b03fbdb05f5bc97fa0d4a67ea8f6d4b7e9 17616255f9ab56e7e230ecc6f3c26bc1ef07a215 "$M"; do
  git diff --exit-code "$rev" "$F" -- "${files[@]}"
done
git -C "$R" rev-parse "$S^{commit}" "$S^{tree}" "$S:doc/spec/en"
git -C "$R" diff --exit-code "$S" 7f5d58ad9d4c2bd4267d9b0b5d1a9e790ea7d37f -- Cargo.toml Cargo.lock crates doc/spec/en
mkdir -p "$U" "$A" "$D/parse" "$I/formal/fol" "$I/tests/capabilities" "$L" "$TMPDIR" "$CARGO_HOME/registry"
git -C "$R" archive "$S" Cargo.toml Cargo.lock crates doc/spec/en | tar -x -C "$U"
git archive "$F" -- "${files[@]}" | tar -x -C "$A"
for f in "${files[@]}"; do git show "$F:$f" | cmp - "$A/$f"; done
cp -R "$HOME"/.cargo/registry/{index,cache} "$CARGO_HOME/registry/"
test ! -e "$CARGO_TARGET_DIR"
cd "$D"
rustc -Vv
cargo -V
wc -lc "$A/formal/fol/syntax.miz"
sha256sum "$A"/tests/capabilities/parse.rs "$U/Cargo.lock" "$U/doc/spec/en/10.functors.md"
cp "$A/formal/fol/syntax.miz" "$I/formal/fol/"
cp "$A"/tests/capabilities/*.miz "$I/tests/capabilities/"
(cd "$I" && sha256sum formal/fol/syntax.miz tests/capabilities/*.miz)
cat > "$D/parse/Cargo.toml" <<EOF
[package]
name = "lib01-syntax-probe"
version = "0.0.0"
edition = "2024"
[[bin]]
name = "lib01-syntax-probe"
path = "$A/tests/capabilities/parse.rs"
[dependencies]
mizar-frontend = { path = "$U/crates/mizar-frontend" }
mizar-session = { path = "$U/crates/mizar-session" }
mizar-lexer = { path = "$U/crates/mizar-lexer" }
EOF
cp "$U/Cargo.lock" "$D/parse/Cargo.lock"

capture_i63 seed cargo build --offline --manifest-path "$D/parse/Cargo.toml"
capture_i63 locked cargo build --offline --locked --manifest-path "$D/parse/Cargo.toml"
capture_i63 tools cargo build --offline --locked --manifest-path "$U/Cargo.toml" -p mizar-lsp --bin mizar -p mizar-test --bin mizar-test
sha256sum "$D/parse/Cargo.lock" "$U/Cargo.lock" "$B"/{lib01-syntax-probe,mizar,mizar-test}
```

### Construct inputs and run the syntax checks

```bash
cd "$D"
src=formal/fol/syntax.miz
cmp "$A/$src" "$I/$src"
for p in tests/capabilities/{invalid_return,invalid_predicate_call,predicate_prefix}.miz; do
  cmp "$A/$p" "$I/$p"
done
sed -n '8,10p' "$A/$src" > "$I/zero.miz"
cat "$I/zero.miz" "$I/zero.miz" > "$I/twice.miz"
sed 's/equals {}/equals fol_zero/' "$I/zero.miz" > "$I/cycle.miz"
sed '5s/FolZeroDef/OtherDef/' "$I/twice.miz" > "$I/relabel.miz"
sed 's/equals {}/equals it/' "$I/zero.miz" > "$I/badit.miz"
sed -n '12,14p' "$A/$src" > "$D/one.miz"
cat "$I/zero.miz" "$D/one.miz" > "$I/ordered.miz"
cat "$D/one.miz" "$I/zero.miz" > "$I/forward.miz"
sed '2s/;$//' "$I/zero.miz" > "$I/nosemi.miz"
(cd "$I" && wc -lc "$src" *.miz && sha256sum "$src" *.miz)

cd "$D"
src=formal/fol/syntax.miz
capture_i63 batch "$B/lib01-syntax-probe" "$D/input" clean "$src" \
  clean tests/capabilities/invalid_predicate_call.miz clean tests/capabilities/predicate_prefix.miz \
  reject tests/capabilities/invalid_return.miz clean zero.miz observe twice.miz observe cycle.miz
for item in original zero twice cycle relabel badit ordered forward nosemi; do
  p="$item.miz"
  if [ "$item" = original ]; then p="$src"; fi
  mode=clean
  if [ "$item" = nosemi ]; then mode=reject; fi
  capture_i63 "$item.syntax" "$B/lib01-syntax-probe" "$D/input" "$mode" "$p"
done

git -C "$R" ls-tree -r "$S" -- Cargo.toml Cargo.lock crates doc/spec/en > "$D/tree"
cut -f1 "$D/tree" | cut -d' ' -f3 > "$D/expected"
(cd "$U" && cut -f2 "$D/tree" | git hash-object --no-filters --stdin-paths) > "$D/observed"
cmp "$D/expected" "$D/observed"
wc -l "$D/observed"
```

### Run CLI and corpus checks

```bash
cd "$D"
src=formal/fol/syntax.miz
for item in original zero twice cycle; do
  target=$item
  if [ "$item" = original ]; then target=formal.fol.syntax; fi
  capture_i63 "$item.cli" "$B/mizar" build --workspace "$D/input" --profile check --target "$target"
done

for stage in declaration_symbol type_elaboration; do
  phase=resolve
  if [ "$stage" = type_elaboration ]; then phase=type_check; fi
  W="$D/$stage"
  P="$W/tests/miz/pass/fol"
  mkdir -p "$P" "$W/tests/coverage"
  cp "$U/doc/spec/en/10.functors.md" "$W/"
  cp "$A/$src" "$P/fol_001.miz"
  cat > "$W/tests/coverage/spec_trace.toml" <<EOF
[[requirement]]
id = "i60.functors"
source = "10.functors.md"
section = "10.1 Overview and Syntax"
stage = "$stage"
status = "planned"
required = false
coverage = "pass_and_fail"
tests = []
EOF
  cat > "$P/fol_001.expect.toml" <<EOF
schema_version = 1
id = "fol_001"
kind = "pass"
stage = "$stage"
domain = "functors.definition"
source = "fol_001.miz"
expected_outcome = "pass"
expected_phase = "$phase"
tags = ["active_$stage"]
diagnostic_codes = []
spec_refs = ["i60.functors"]
EOF
done

for item in original zero twice cycle relabel badit ordered forward; do
  for stage in declaration_symbol type_elaboration; do
    W="$D/$stage"
    p="$I/$src"
    if [ "$item" != original ]; then
      W="$D/$item/$stage"
      p="$I/$item.miz"
      mkdir -p "$W"
      cp -R "$D/$stage/." "$W/"
      cp "$p" "$W/tests/miz/pass/fol/fol_001.miz"
    fi
    P="$W/tests/miz/pass/fol"
    cmp "$p" "$P/fol_001.miz"
    sha256sum "$P/fol_001.miz" "$P/fol_001.expect.toml" "$W/tests/coverage/spec_trace.toml" "$W/10.functors.md"
    capture_i63 "$item.$stage" "$B/mizar-test" "${stage/_/-}" --workspace-root "$W"
    cmp "$p" "$P/fol_001.miz"
  done
done

cp -R "$D/declaration_symbol" "$D/payload"
P="$D/payload/tests/miz/pass/fol"
echo 'declaration_symbol_payloads = ["declaration_symbol.symbol.kind.fol_zero.functor"]' >> "$P/fol_001.expect.toml"
cmp "$I/$src" "$P/fol_001.miz"
sha256sum "$P/fol_001.miz" "$P/fol_001.expect.toml" "$D/payload/tests/coverage/spec_trace.toml" "$D/payload/10.functors.md"
capture_i63 payload "$B/mizar-test" declaration-symbol --workspace-root "$D/payload"
cmp "$I/$src" "$P/fol_001.miz"
sed -n 's/.* but got \[\(.*\)\]$/\1/p' "$L/payload.err" |
  grep -o 'declaration_symbol\.symbol\.kind\.[^"]*' |
  grep -E '\.(fol_zero|FolSignature|fol_sentence)[.%]'

awk '$1 ~ /^(func|pred|struct|field)$/ { n[$1]++ } END { for (k in n) print k, n[k] }' "$A/$src" | sort
sed -n 's/.* but got \[\(.*\)\]$/\1/p' "$L/payload.err" |
  grep -o 'declaration_symbol\.symbol\.kind\.[^"]*' | cut -d. -f5 | sort | uniq -c

(cd "$U" && cut -f2 "$D/tree" | git hash-object --no-filters --stdin-paths) | cmp "$D/expected" -
```

[issue]: https://github.com/aabaa/mizar-evo-formal/issues/63
[recipe]: https://github.com/aabaa/mizar-evo-formal/blob/eed24176f7a8509e8a330ac77f1d7dd8d44e67a5/docs/semantic-checking.md
[log]: semantic-checking-reproduction.txt
[pin]: upstream-spec.md
[old]: ../tracer/proof-continuation-review.md#actual-checks
[original]: https://github.com/aabaa/mizar-evo-formal/blob/cfb23d04134d42af10eafdcb9be5d31a91477a16/formal/fol/syntax.miz
[blocks]: https://github.com/aabaa/mizar-evo-formal/blob/cfb23d04134d42af10eafdcb9be5d31a91477a16/formal/fol/syntax.miz#L8-L14
[probe]: https://github.com/aabaa/mizar-evo-formal/blob/cfb23d04134d42af10eafdcb9be5d31a91477a16/tests/capabilities/parse.rs#L96-L142
[spec]: https://github.com/aabaa/mizar-evo/tree/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en
[active]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/02.lexical_structure.md#L217-L237
[struct]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/05.structures.md#L47-L68
[pred]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/09.predicates.md#L180-L197
[func]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/10.functors.md#L37-L96
[conflict]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/10.functors.md#L160-L172
[grammar]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/10.functors.md#L257-L282
[it]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/13.term_expression.md#L57-L63
[sets]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/13.term_expression.md#L116-L124
[term]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/13.term_expression.md#L243-L273
[calls]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/14.formulas.md#L53-L59
[overload]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/19.overload_resolution.md#L94-L100
[return]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/20.algorithm_and_verification.md#L468-L479
[phases]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/23.package_management_and_build_system.md#L538-L551
[cli]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-lsp/src/main.rs#L24-L39
[pass]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner/shared.rs#L101-L111
[decl]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner/declaration_symbol.rs#L159-L194
[collect]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner/shared.rs#L208-L229
[input]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner/shared.rs#L231-L270
[dispatch]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner.rs#L4821-L4871
[route]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner/type_elaboration/source_functor_definition.rs#L866-L924
[profile]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner/type_elaboration/source_functor_definition.rs#L976-L994
[key]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner.rs#L1040-L1041
[fallback]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner.rs#L5779-L5792
[guard]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner/type_elaboration/source_reserve.rs#L454-L473
[nodes]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner/type_elaboration/source_reserve.rs#L1367-L1402
