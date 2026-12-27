# One trace for both addition predicates

**The isolated comparison accepted the full [PlanSatAdditionCorrespondence proof](encoding_addition.miz#L9).**
The [original claim](encoding_lemmas.miz#L9-L11) quantifies over all sets
a, b, c without premises. The declaration is byte-identical through the
formula after removing only `open `. The original file remains unchanged,
including the [historical direct citation input](../../tests/parsing/subsettrans/proof-checks.sh#L517-L522).
All five original declarations retain open status. No formal pin check,
full module check, release decision or independent audit occurred.

## Argument

[SatPlusDef](encoding.miz#L28-L36) and [LibNatAddDef](../foundation/integers.miz#L6-L15)
both require natural a, b and c. In each direction the proof extracts
those guards and the entire existential trace from the source predicate.
The same graph and successor length witness the other predicate. The
read at zero is a and the read at b is c. For each i in b, the same
j, x and y witness the successor of the index and of the value.
Taking c as the output in each implication fixes the result before
combining the implications. When b is zero the two reads share a key
and no step is required. No existence or uniqueness theorem for addition,
open fact, imported proof artifact or changed definition is needed.

This is an unsigned [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)
proof slice for the [#37 encoding plan](../proof-plan-evidence.md#encoding-structure-before-semantics)
supporting #25, FullTruthTableTseitin/v1 and LIB-01/v1.
Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`.
The [specification pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, including
[§14.4](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md)
and [§§16.1–5](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md).
The pending predicate notation remains a pin limitation. No solver,
Algorithm, reference generation or P ⇒ R validation ran.

## Four fresh offline comparisons

| Input | Source definitions + theorems | Exit | Observation |
| --- | ---: | ---: | --- |
| 01-path | 19 + 3 | 1 | Source intake stopped on the child path attempt |
| 02-conflict | 19 + 3 | 1 | Same intake diagnostic on the missing-copy argument, branch stopped |
| 03-sum | 12 + 1 | 0 | Both streams empty, exact equivalence accepted |
| 04-wrong-row | 12 + 1 | 1 | Kernel rejected the altered forward trace |

Counts are declarations in the two source files. The CLI prints no
per-item counts or proof traces. The [staged definition check](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-proof/src/status.rs#L78-L87)
uses the comparison processor's development policy. Only the synthetic
two-module package was checked. The imports in the new file were not tested.

The child attempts use the old and new lengths from SatAppendDef.
The first tries to prove bit preservation by functionality. The second
tries to extract a missed parent row from a non-bit. Both failed before
a theorem verdict. The [collector](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3599-L3622)
compares repeated assumptions structurally, relevant to the first quantified
copy assumption. The second proof lacks the [required explicit witness](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3996-L4006).
The diagnostics identify no particular step. Neither input establishes
child order or append correspondence.

The negative arithmetic control changes only `fol_value(D, b, c)` to
`fol_value(D, b, a)` in FromSat. For 0 + 1 = 1 the trace [0,1] must
end at 1. The altered claim requires 0 there. The theorem statement,
reverse direction and both definitions are unchanged.

## Input and output custody

The prebuilt executable's embedded path points to
`/data/project/worktrees/mizar/dot-252-b909a5fa.P1WVFDVN/checkout`.
Its HEAD was `b909a5faba5cb31877c17e0d6f6359db3972eb55` with no tracked
diff in crates or Cargo.lock. The binary shares an inode with
`deps/cargo_mizar-b00bcd1960fb9d75`. ELF build ID
`70ab2d00e6d30c48ab3fd6327c20e947309faa63`. Target metadata reports
rustc 1.99.1 (58cf8f9c3). These checks identify the supplied comparator
without independently rebuilding it.

Each fresh directory used this command once. The directory names in
order were 01-path, 02-conflict, 03-sum and 04-wrong-row under
`/tmp/am-path.Iq3Fo8vH`. Input hashes matched before and after. The stopped
inputs are preserved for inspection only.

```sh
env -i HOME=/home/nakasho PATH=/home/nakasho/.local/bin:/usr/bin:/bin LC_ALL=C CARGO_NET_OFFLINE=true RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /usr/bin/taskset -c 5 \
  /usr/bin/prlimit --cpu=55:55 --as=2147483648:2147483648 -- \
  /usr/bin/timeout --signal=KILL 59s \
  /data/project/run-targets/dot-252-b909a5fa.epQhLnvA/debug/cargo-mizar mizar verify --locked --offline </dev/null >stdout 2>stderr
```

All file ranges below are inclusive with LF endings. Cargo.toml is
[lines 147–152](../../tests/parsing/subsettrans/proof-checks.sh#L147-L152).
src/lib.rs is empty. Cargo.lock is the output of
`printf 'version = 4\n\n[[package]]\nname = "formal"\nversion = "0.1.0"\n'`.
Concatenate the following ranges without separators. Each entry starts
with `import .syntax;` and a blank line.

| Cases | src/syntax.miz | Remaining entry bytes |
| --- | --- | --- |
| 01, 02 | syntax.miz 8–19, 24–28, 172–236 then encoding.miz 38–51, 84–100 | src/edge.miz uses ../foundation/collection_lemmas.miz 115–129, 148–214 then [raw suffixes](../../tests/evidence/encoding-path.txt) 2–99 or 103–184 respectively |
| 03, 04 | syntax.miz 8–11, 24–28, 172–236 then encoding.miz 28–36 | src/sum.miz uses ../foundation/integers.miz 6–16 then encoding_addition.miz 9–48 with only the stated mutation for 04 |

All stdout files and 03 stderr are empty. The other raw stderr lines,
each with one final LF, are as follows.

```text
cargo mizar: formal: edge: subset.source.unsupported_or_inconsistent
cargo mizar: formal: sum: kernel.theorem.unproved
```

| Bytes | SHA-256 |
| --- | --- |
| Comparator | `d4f752059d3ae98b2dff32e336921e0898db7e2ed8a49cb0fcd8860c8b4df03d` |
| Processor Cargo.lock | `5dc4c5c8116a5b9124fbfe3b1020203e73b6c25d34c11a7c1ca003c1e1c768ab` |
| Cargo.toml | `52b8aaf80b2f53eed08ae6526b8d622ee9e6ab890fb1474d44a2d5b0881959c2` |
| Cargo.lock | `87df55dab1d39167008e48b6b2ccca96b51608a77e439b9715f18872b3dcaf30` |
| Empty file | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| 01–02 syntax | `d5f32e53527c26a5643e894cfc62e6083fbbd1577eeb32679a47856f67b8b928` |
| 01 edge | `23ba12bbcc588b736be5ba1fc59a940a9a62cd26cc3b04830ed2f9101841285f` |
| 02 edge | `725b2b882ab79be08e95916b8ce497bba398dc51fdcab04adcf2ae5d5054cdcd` |
| 01–02 stderr | `e78585c8e1a922eaadbec9c178a3b135894ffa7656c63c588114f18c80576ef1` |
| 03–04 syntax | `7d4545fbea1d80f5b614a34b53817d2512643fbf6e267b4a7463972b4c40f44a` |
| 03 sum | `55e4b87e266192040081bd398a0dd227e13478a3ce010c57235948fcf1b2a291` |
| 04 sum | `87a1b78b6d3cc9a75fa10308aa18512fcba7fefc2518c6093191e27519038d45` |
| 04 stderr | `2b715e7ce71235ab4ef45d0befb6e1262b7c9bb3f44780b6f96e723d09fb409e` |
