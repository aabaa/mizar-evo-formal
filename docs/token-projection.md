# T4 · Reading the last field of a token at 11838

[Formal #60](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7862937773) · [Processor #30](https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7862933756) · TR-02/P0 · unsigned author comparison

[The new module](../tests/parsing/subsettrans/token_projection.miz)
proves the [original four-variable formula](../tests/parsing/subsettrans/terms.miz#L251-L252)
locally and through imports. In a scratch copy, citing `PilotTokenWordResult`
at **11838..11958** passes. The original citation still fails, including
with the new import alone. **Tracked originals remain 1/4**, with
[31790..31813](../tests/parsing/subsettrans/terms.miz#L519-L523) passing after the write.
18210 and 32207 were outside this run.

## Proof

At [the pin](upstream-spec.md), [§10.12.3][means] gives the result law
for each admitted functor. [§14.4][quant] keeps the restriction with
the quantified claim. [§16.5][by] requires justification of the thesis
and [§20.4.2][assert] requires the assertion at its program point.

1. [PilotCoordinates](../tests/parsing/subsettrans/singleton.miz#L1232-L1256)
   supplies a witness equal to the pair. Eliminate that equality for
   `(k,B)`, then instantiate the result at `(s,(k,B))`. This imposes
   no inequality or nonzero hypothesis.
2. Fold [#126's PcLeftUse and PcRightUse](original-connection-design.md#uses-of-left-right-and-get-after-125)
   into the [pilot predicates](../tests/parsing/subsettrans/projections.miz#L5-L38).
   Both include the zero fallback. Combine the actual reads at `z`
   and specialize the split again at `pc_right(z)`.
3. [TokenSpecialization](../tests/parsing/subsettrans/token_projection.miz#L62-L70)
   instantiates [PilotTokenProjection](../tests/parsing/subsettrans/projections.miz#L83-L135)
   with all five hypotheses and all three equalities. The only new
   definition, private `token_code`, groups the token equation with
   both coordinate facts. This keeps the two splits explicit while
   applying the implication with three guard atoms and three result
   atoms. The comparison [Boolean check][bound] has a six-atom bound.
4. `TokenReadFields` discharges the four extra hypotheses.
   `PilotTokenWordResult` specializes that checked implication and
   supplies the actual nested read as a witness equal to B.
   Each proof cites only checked sources and its own local facts.
   No earlier Algorithm assertion supplies a premise.

[means]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md#10123-means-definitions-as-unique-existence
[quant]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L332-L399
[by]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L471-L516
[assert]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L643-L649
[bound]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-kernel/src/checker.rs#L4993-L5000

## Results on the 417-item input

| Revision | Commit | Tree |
|---|---|---|
| Formal base | `f2dd6638ea5171d968801f2c93148df7f1315ccf` | `7f9a8113cd9c913cd64dafc005dc991e6826c69c` |
| #183 | `53d49bb51143d03f3f692177904b2c00d81f3b2e` | `9fcdbb89005f3d79fee5376e82c4e9dc618cc8da` |
| #194 updated candidate | `9b266be6d7fe0848bf4c5f0c2a35e84d8d72ac07` | `6317645c3356c4d41dbc3bb317177b25c4745551` |

The [S2](pilot-115-s2.md) and [S5](pilot-115-s5.md) results on
#125's 388 items remain separate. No rerun of that series or of the
pre-integration #194 processor `cc91e16f`. Here 417 describes parsing.miz
with its dependencies. Each selected assertion has its own dependency set.

On each processor the standalone local and linked checks both collect and
accept **563** items under release policy with the built-in TG basis.
The 552 prerequisites precede ten theorems and one private predicate.
The two routes check the same statements. Removing `Step` from the
word witness justification in the last theorem gives 563 collected and
`kernel.theorem.unproved` on each route.

| Selected inputs per processor | Collected | Prerequisites passed | Assertion passed |
|---|---:|---:|---:|
| 11838 original | 1 | 1 | 0 |
| 31790 original | 1 | 1 | 1 |
| All guards and three outputs by PilotTokenProjection | 1 | 1 | 1 |
| All guards and only the last equality by the same theorem | 1 | 1 | 0 |
| Drop one coordinate or split, or change B to k in the full result | 5 | 5 | 0 |
| Import alone, original citation | 1 | 1 | 0 |
| Import and cite PilotTokenWordResult | 1 | 1 | 1 |
| New citation without the token equation or with result k | 2 | 2 | 0 |
| New citation with damaged word proof | 1 | 0 | 0 |

Each processor collected 14/14 selections, checked prerequisites for
13/14 and proved 3/14 selected assertions. The three passes are distinct
experiments. Only the write is an unchanged original. The ten assertion
refusals include four separate omissions. A failed search on a weaker
guard does not show the mathematical implication is false. For the wrong
value, take distinct k and B in a token, whose last field must be B.

All refusals exit 1 with `kernel.theorem.unproved`. The damaged
producer stops before the assertion. For the other refusals the
[Kernel checks the prefix first][order]. The replay compares every
collected item and its proof steps with a passing selection in the same
package path. The full instance matches the original prefix (433 items,
slot 425), and the successful new citation covers the auxiliary prefix
(563, slot 562). All 11838 selections show zero local steps. The write
control uses 224 items, slot 201. Success requires exit 0, empty stderr
and final `release accepted`.

[order]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-kernel/src/checker.rs#L5333-L5356

## Reproduction

Run in a clean checkout of this PR with Bash, GNU sed, Python 3.12.3,
Rust/Cargo 1.99.1, Linux x86_64, cached dependencies and `UPSTREAM` set
to an absolute local processor repository containing both commits.
Use the build portions of the existing launchers only. The extra scratch
binary prints the prefix and local steps before the same release call.
No launcher or expectation file changes. The existing probe sources
and shared loader can share defects. This is an author check.

```bash
set -euo pipefail
export CARGO_PROFILE_DEV_OPT_LEVEL=2
P=tests/parsing/subsettrans
set -- --pilot-115
source <(sed '/^# Restore the selected parsing file/,$d' "$P/proof-checks.sh")
set -- "$W" --pilot-115
source <(sed '/^if \[\[ \$suite = functors/,$d' "$P/comparison/imports.sh")
root=$PWD
source <(head -n 76 "$P/comparison/application.sh")
A=$W
B=$(mktemp -d)
cp -r "$A/unit" "$A/probe" "$B/"
mkdir "$B/processor"
V=9b266be6d7fe0848bf4c5f0c2a35e84d8d72ac07
test "$(git -C "$UPSTREAM" rev-parse "$V^{tree}")" = 6317645c3356c4d41dbc3bb317177b25c4745551
echo "$V" > "$B/processor.rev"
git -C "$UPSTREAM" archive "$V" | tar -xC "$B/processor"
cmp "$A/processor/Cargo.lock" "$B/processor/Cargo.lock"
for W in "$A" "$B"; do
  export CARGO_TARGET_DIR="$W/target"
  (
    cd "$W/probe"
    sed '/println!("candidate {goal:?}");/a\            for (i, item) in sequence.items().iter().enumerate() {\n                println!("prefix {i} {item:?} {:?}", sequence.proof(i));\n            }\n            println!("local {:?}", sequence.proof(sequence.items().len()));' application.rs > checkpoint.rs
    printf '[[bin]]\nname="checkpoint"\npath="checkpoint.rs"\n' >> Cargo.toml
    cargo build --locked --offline
  )
  python3 "$P/comparison/token-projection.py" "$W"
done
```

[The replay](../tests/parsing/subsettrans/comparison/token-projection.py)
keeps case inputs, manifests, stdout, stderr and exit statuses in
`$W/t4`. Raw prefix hashes include the absolute scratch path. The local
source removes imports from complete dependency bodies. The linked
source uses public imports. In the scratch client the added import
replaces an equal number of spaces after import commas. Both theorem
names have the same length. The assertion formula and byte interval
are identical in the citation comparison.

| Input | SHA-256 |
|---|---|
| Processor Cargo.lock | `5dc4c5c8116a5b9124fbfe3b1020203e73b6c25d34c11a7c1ca003c1e1c768ab` |
| Probe Cargo.lock | `26a51169f2e8fd4580de19c9311386b12c358bc549afaa32c450b76c1e8ab5c9` |
| checkpoint.rs | `f612f8539184c1a54eb9bf42bab20e679d767fc521e4119510b647f3299caf55` |
| parsing.miz | `80303d50d7b220f485ea0fe1249edf715c32b60f26638cefe497ac706daf2176` |
| terms.miz | `5cbaadff028c8eefe2a8c667df1032a2945d99e54a314b83a8ff2c783cafc384` |
| token_projection.miz | `9b0cf200a81fbbf0b580de006ad4bb2d81c10d2e48154bcb5b383ac11d6d62db` |
| Original 11838..11958 | `c52f6bced03d6b446bc9c5fc0d9e2a26414d7f0b537b9c78c560e5543053ee6f` |
| Scratch citation 11838..11958 | `bb72d836de2cecd16e130ec6931dbe180c9948eeebce51664483e08b0b355da7` |
| Original 31790..31813 | `c605f77263b4ed0fe91e6d61e9c6d466ceb89acd6a469303fe259efc1754579f` |
| Original package manifest | `f4648c90438dc1d79007a20aa5e6a97cfa489dabe59553688276a28dd197d67e` |
| Auxiliary citation package manifest | `5ba27f6ee71fa964ff4c4b6e240984ac29e9f5ac906f9294efadfa0990aa7cff` |

No integration or pin, TCB, axiom, inference rule or acceptance change.
No strict execution, independent R, integrated P ⇒ R, M1c or G3 credit.
Loop proofs 0/3 and normal returns 0/2 are carried forward. Both issues stay open.

## Limited replay of the corrected syntax (2026-12-22 JST)

This replay tested Formal `aa965130a8d9110d0004eb10cf5cc9fcbe261a51` (tree `3e52f78c4e41fdf8185eb7f88041ccd9f9977542`). The corrected `tests/parsing/subsettrans/token_projection.miz` SHA-256 is `5b9f732facd4352c36ff0babdb59a3b14c87a568727a1c41ca4a192d2cbecb34`. The tracked `terms.miz` remained `5cbaadff028c8eefe2a8c667df1032a2945d99e54a314b83a8ff2c783cafc384`. The historical inputs, hashes and receipts above are unchanged.

- Formal pin `22d63fd0673b9b00e589ef4c363f67ca350277ec`: AST present, **0 syntax diagnostics / 0 recovery nodes** for the corrected file. This is not an audit of its full import graph.
- Comparison processors `53d49bb51143d03f3f692177904b2c00d81f3b2e` and `9b266be6d7fe0848bf4c5f0c2a35e84d8d72ac07`: `token-projection.py` independently checked **18/18 expected outcomes on each** (5 accepts, 13 expected rejects). All 18 case outputs agree between processors after normalizing only the scratch-root paths.
- At `terms.miz` bytes 11838..11958 the original citation and import-only variant were rejected (433 items, slot 425); the same interval with the scratch-only changed citation accepted (563, slot 562). The unchanged 31790 case accepted (224, slot 201). The historical original score is **1/4**; **2/4** is the controlled changed-citation experiment only. 18210 and 32207 were not rerun.
- Run `d5-d4e19a947b3978be62d689ae624a416e` completed on 2026-12-22 01:47:23 JST; wrapper exit 0. Independent audit verified all 166 entries in the supplied evidence manifest. Evidence archive SHA-256: `fa7a099150f5fc0dd20efeeb56321f8d00facbab692a23ba4d533c142a606623`; manifest SHA-256: `b5adb9d99ed2923eb3f7b51e370d98468a149ca09e80bdbe096f16d6469b1284`. Two aggregate files referenced in the fuller host manifest were outside the supplied evidence; all 36 individual stderr records were included.

No full 115-site rerun, Kernel evidence authentication, new accepted original, or merge decision is claimed.
