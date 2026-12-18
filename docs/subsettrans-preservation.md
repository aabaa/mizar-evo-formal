# Preserving the SubsetTrans comparison inputs

2026-12-18 · [Formal #60 owner instruction][owner] · TR-02/P0 ·
[connection design at its reviewed revision][design]

**The Formal history and the ordered D3 input lists were recoverable.**
A fresh GitHub clone supplied all the Formal objects. The recipe below
regenerated 38 + 66 + 72 selections without invoking a processor.
All 21 project receipts checked against their signed heads and trees.
**Two dependencies remain local** — the raw [processor #167 evidence][d3]
and the #116 signed files. The GitHub comments alone do not supply those bytes.
There is no off-host or immutable storage guarantee for the local copies.

## Frozen Git inputs

All paths below are in [aabaa/mizar-evo-formal][frozen] unless qualified.
The following SHA-1s were read from the restored Git objects.

| Role | Commit | Tree |
| --- | --- | --- |
| Frozen #117 merge | `ee847da5223de616b3cf008236d0e5589ee7c085` | `67f7429bff13a57007be18d0afa767ed775824f7` |
| Inherited comparison code | `b1004027d2d5335d54a2995eac510cf0b7c2f31e` | `22f37a53fa5010ef83ed6953e59d2dc42de78702` |
| Actual launcher checkout | `ceabd8eb425cb7f7b003913517e6ed460cb6b035` | `a7ed03afa919d5f950ce2cd3e77f05bd94cace47` |
| #118 merge and preservation base | `45532d0bb79f4c220402fb2a7cc690cdb42e73d3` | `a7ed03afa919d5f950ce2cd3e77f05bd94cace47` |

The frozen tree equals signed head `a2469f92`. Its 340 files include the
two subtrees archived in D3's `fixed-input/`. All 225 files in that subset
matched a fresh `git archive ee847da5 formal tests/parsing/subsettrans`.
The [original declarations][parsing] have SHA-256
`45823befaa72780024711708e72e27cc784eb895317453f9ba6c54eb48af4a22`.
Keep their identity, order and imports intact in any future comparison.

| Path at ee847da5 | Git tree |
| --- | --- |
| `formal/` | `8957960c65f76b22dd0bb926cdee08af80ecdbb2` |
| `tests/parsing/subsettrans/` | `91d92e378aa64560efb9d366bacb8636cf523b1e` |
| [Constructors and proof inputs][comparison] under `tests/parsing/subsettrans/comparison/` | `37f6e67fb272d88bbf532bd043ead0179cc2f981` |

The frozen commit reaches 195 commits and 2,027 objects. Include #118
for the launcher. Its complete history reaches 197 commits and 2,037 objects.
The main-only clone, bundle verification, fresh bundle clone and full
`fsck` succeeded with Git 2.43.0. No shallow boundary or alternate object
store was needed. To repeat in an empty directory, use Bash and GNU tools.
The branch in the disposable clone fixes the bundle endpoint if main advances.

```bash
set -euo pipefail
git clone --single-branch --branch main --no-checkout https://github.com/aabaa/mizar-evo-formal.git remote
base=45532d0bb79f4c220402fb2a7cc690cdb42e73d3
git -C remote merge-base --is-ancestor "$base" main
git -C remote branch preserved "$base"
git -C remote bundle create ../history.bundle preserved
git -C remote bundle verify ../history.bundle
git clone -b preserved history.bundle restore
cd restore
git fsck --full --no-dangling
git rev-list --objects --no-object-names "$base" | LC_ALL=C sort | sha256sum
git ls-tree -r ee847da5 | sha256sum
git checkout --detach ceabd8eb425cb7f7b003913517e6ed460cb6b035
```

The following SHA-256 values include the final LF of each listing.

```text
6ce60b800522ad1b409c77f27a755a0519db45c20b13fee26ece39bc3a67341d  sorted object IDs
8e453c40848e22138515a52faa897101a23a20fa113e432749b416e98a8f754d  frozen recursive tree listing
```

The saved bundle used `main` at that same base. Verify object identities
across repacks. The hash of a particular bundle also depends on its encoding.

## D3 mixed input construction

[Processor #167][d3] identifies the run. On the evidence host, start at
`~/orchestration/runs/mizar-167integ-20261218/ev`. The reported SHA-256
of `evidence.sha256` matched
`7d23fd4b6785117d9dfec8c61c8b94a19248510c16965d67c7dcb8345eb4961d`.
It covers `formal/SHA256SUMS` with SHA-256
`b60edcb83e4ddedae11ae0768f312ecd8d31d5c9e04ae1d7b994f0bf93c238e2`.
Both `sha256sum --quiet -c evidence.sha256` and
`(cd formal && sha256sum --quiet -c SHA256SUMS)` exited 0 on the original
82 and 8,782 entries. These are **unsigned** records.

Under that `formal/`, see `README.md` (Reproduction order), `identity.json`,
`prepare.py`, `fixed176.sh`, `fixed176-scripts/`, `fixed176-*.body.diff`
and `{parent,candidate}/{106,107,108}/inputs`. The README describes the
stages but omits explicit calls to `prepare.py` and `operations.py`.
A fresh directory needs an initialized `identity.json` before preparation
and the operation matrix before `matrix.py`. The scripts refer to other
runs by absolute path. Never run them in the evidence directory.

The actual [hit-inputs.sh][hit] and [transfer-inputs.sh][transfer] came
from ceabd8eb. The latter runs inside the inherited binding body.
Their SHA-256 values, respectively, are
`5eec0ae75020d52ca583c5f66f241fbf2ee3aef25537c83551fb593e62f1fe37` and
`edb0f90971d8511850a5ad589138dc03bfb4a1fc4c191f79c3d7a5d858f5840d`.
The [older scripts][old] had already been adapted for capture before D3
removed the Cargo verification blocks. Applying all three saved diffs
with `patch --fuzz=0` to the **inherited** bodies under
`~/orchestration/runs/mizar-d3-20261218/ev/final-comparison/scripts/`
reproduced the saved bodies. The inherited `sites` matched directly.
The unmodified #118 six-mode launcher still selects `555ad256`.

| Input step | Formal commit | Observed check |
| --- | --- | --- |
| #100 baseline | `57ead5d2d1e9c0a4fbda84a817226716aeb96534` | Ordinary and main lists |
| #101 overlay | `1a3d1ea6e1b4de7579fa62bf04a8de0cc80dc9c0` | Strict list |
| #103 cross-check | `7bc6eb3b5851f590fccdcd10a5752328885b4116` | Strict source bytes |
| #104 transfer | `10ee5ad5cd90cc5734509acbdf14948bb9a69c34` | Current list |
| #106 binding | `58de8b751b66fa52e276261871373667543d0661` | 30 Mizar files, 38 selections |
| #107 groups | `28eeb8c20c666a2ede8099c2ada5d26ded3ab613` | 31 Mizar files, 66 selections |
| #108 classification | `8c8a752f3a54ebe78d6c2cfd46e4b9b2ac8c69bf` | 31 Mizar files, 72 selections |

### Reproduce the 176 selections from Git alone

Continue in the clean detached checkout above. This input-only reconstruction
uses Bash, GNU sed/coreutils, tar and Cargo 1.99.1 offline. It first checks
the exact four saved files. In scratch copies it then skips application
execution and transcript comparisons. The original auxiliary probes were
already disabled. The ordered lists bind the SHA-256 of `terms.miz`, case
name, byte offset and historical label. Each list and each package manifest
matched both saved lanes byte for byte. The three base packages also matched
the historical Git blobs above, including #108 where the script copies
from the launcher checkout. A terms hash alone cannot detect every change
to a producer module. Retain the constructors and package manifests too.

```bash
set -euo pipefail
export LC_ALL=C
test "$(git rev-parse HEAD)" = ceabd8eb425cb7f7b003913517e6ed460cb6b035
F=$PWD
P=tests/parsing/subsettrans
C=$P/comparison
mod=tests.parsing.subsettrans
old=b1004027d2d5335d54a2995eac510cf0b7c2f31e
outdir=$(mktemp -d)
echo "$outdir"
mkdir -p "$outdir/unit/src"
sed -n '120,125p' "$P/proof-checks.sh" > "$outdir/unit/Cargo.toml"
touch "$outdir/unit/src/lib.rs"
(cd "$outdir/unit" && cargo generate-lockfile --offline)

for f in binding groups classification; do
  git show "$old:$C/$f.sh" | sed '
    /^($/,/^)$/d
    s|$repo/$P/comparison/site-check.sh|$W/sites|
    s|$repo/$P/comparison/groups.sh|$W/groups.body|
    s|$repo/$P/comparison/classification.sh|$W/classification.body|
    /^cmp .*\.txt"$/s/$/ || echo "transcript changed"/
    /  classification.txt.*sha256sum/s/$/ || echo "transcript changed"/
  ' > "$outdir/$f.body"
done
git show "$old:$C/site-check.sh" | sed '11,17c\  sha256sum "src/$P/terms.miz" | sed "s|  .*|  $id $at $expected|" >> "$W/inputs"' > "$outdir/sites"
(cd "$outdir" && sha256sum -c - <<'HASHES'
bd9260bf9993da984eca0b9b325054ae58b0aa03ad61ae2f9515e921c7b67178  binding.body
964041153d7f3f404cdee9f3f025d24e92985352c1c027e26e71946e5ba9f3d1  groups.body
fbc54c8f1cbd5e3f9ed93863ec9d6924280b50342a046d0b1be7685e1d9e8bd8  classification.body
f2b6bf8c4025565b4f014e10ac39275cac2f450e9d99ac311f753b79bb5cb33a  sites
HASHES
)
for pair in 106:binding 107:groups 108:classification; do (
  W=$outdir/${pair%:*}
  mkdir "$W"
  cp -r "$outdir/unit" "$W/"
  root=$F
  source "$C/hit-inputs.sh"
  cd "$W/strict"
  set -- "$W" "--pilot-${pair#*:}"
  probe() { :; }
  for f in binding groups classification; do
    sed '/ || echo "transcript changed"$/d' "$outdir/$f.body" > "$W/$f.body"
  done
  sed '5,10d' "$outdir/sites" > "$W/sites"
  source "$W/binding.body"
); done
cd "$outdir"
wc -l */inputs
sha256sum -c - <<'HASHES'
daf0d776024f7e0299111a7639b1d75cbfee6f7106559a1ecaf9f8acef0f9109  106/inputs
e0f678803a02bc9a72b1f3935cade925843ba5fe63eef49fab0f8ed500672424  107/inputs
ef0bb852eab6c4f53ac32e18e8c6f23260d21ee41a90ff2409dc16d4fe219cc6  108/inputs
HASHES
```

### Separate input families and limits

* For #111 at `2156aa9d173408b7aec3e82055ba255a5069cc1f`, `prepare.py`
  copies `inputs/` and `cases/` from
  `~/orchestration/runs/mizar-d3integ-20261218/ev/d4/`. Both directories
  matched. All 17 file maps matched each lane's `additional17/calls.jsonl`.
  This checks retrieval and copying of the old fixtures.
* In a fresh scratch directory with `identity.json` initialized to `{}`
  for input preparation only, I ran copies of `prepare.py`, `operations.py`
  and `prepare-guarded.py`, then the construction part of `own-original.py`
  with its indented `observe(...)` call removed. The scripts use the five
  shared modules from the fixed input and the copied D4 inputs. The 64
  initial packages, two guarded cases and four dependency cases matched
  all 630 files in `operation-inputs/`, all 70 candidate input maps and
  `operation-matrix.json` (SHA-256
  `8e777120783c0d4391532434802caefcc52473373cf00a602177e3302b26fa82`).
  These are stages across seven local and linked comparisons.
* In [aabaa/mizar-evo][merge], the GitHub Git commit API returned parent
  `fbae7f7d9b3be8d961db2e003031d45eb0939366` and candidate
  `1a7294c3694dd9b6d28cae041202f892eed347b4` for merge
  `cfa83548dc72d28801ecbad4877794fb18fc4a76`. The merge tree matched the
  local candidate Git tree `077fd32c4bb1bc1272068f0feb1137435047ec0b`.
  No build, processor run, diagnostic replay or 208-stage launcher replay
  was attempted. No new local or linked proof, strict Algorithm execution,
  independent R, integrated P ⇒ R, M1c or G3 credit. The [pin][pin] remains
  `22d63fd0673b9b00e589ef4c363f67ca350277ec`.

## Signed Formal receipts

Scope runs from the earliest package used here (#100) through the launcher
(#118). I extracted the fenced payload and SSH signature from the linked
GitHub API bodies, preserving the final LF. **#116 is the exception**.
Its [handoff][116] points to
`~/orchestration/runs-mizar-formal/2026-12-18-formal-pr116-integrated-audit/receipt.txt`
and `receipt.txt.sig` (signature SHA-256
`43e77e532735c334d680dc7c0064531833de95128dd679c11c8668d637119834`).
I read both locally. #116 and #117 deferred signing to integration.
#102 and #114 each have two distinct signed heads.

Using the [#115 published key][key], fingerprint
`SHA256:2ybjVSTLHhBerJKRwstf/nyZUYpvbcZsEht4qBiX+rE`, all 21 verified
(exit 0). Appending one LF to each payload failed (exit 255). Each signed
head resolved to its stated tree and was an ancestor of 45532d0b. These
checks rely on the published key. They do not independently authenticate
the signer or repeat the audits. Verify each extracted pair with the following commands.

```bash
ssh-keygen -lf signer.pub
ssh-keygen -Y verify -f allowed_signers -I mizar-formal -n mizar-formal-receipt -s receipt.txt.sig < receipt.txt
```

| Receipt source | Signed head | Payload SHA-256 |
| --- | --- | --- |
| [#100 body](https://github.com/aabaa/mizar-evo-formal/pull/100) | `13620609` | `379420874db88a63803b958c36c7b24a6760b5d1416befdf4684389bef085877` |
| [#101 body](https://github.com/aabaa/mizar-evo-formal/pull/101) | `f1e40147` | `4cb602bc08d2683076f5bd4c3706353cd2a125eb73d8f47e18e467ba5fb221a9` |
| [#102 body](https://github.com/aabaa/mizar-evo-formal/pull/102) | `0692b339` | `6903571c6746e3e1c6de2e47743c9d785c874d63ee1e1355aea18a27ae9ecba4` |
| [#102](https://github.com/aabaa/mizar-evo-formal/pull/102#issuecomment-7807561918) | `fadc6084` | `a1680b4696b0a00418af5bb020b1946e2b0fa771c4aa5ef2d0834f91d6d2bc9e` |
| [#103](https://github.com/aabaa/mizar-evo-formal/pull/103#issuecomment-7808539744) | `7fea1eb4` | `a5ae3bcf01d52900b80fdc6665af95102f8e1311e5b31df6cd6a46e5dd498392` |
| [#104](https://github.com/aabaa/mizar-evo-formal/pull/104#issuecomment-7810040033) | `1a5f7762` | `1e6680a95f928f620c7c2bc8d62bb16025207d5461b64cfd60a3352658103074` |
| [#105](https://github.com/aabaa/mizar-evo-formal/pull/105#issuecomment-7812236383) | `c9e7c185` | `019ea9e62c71a684d8aea03216112c70863f2ab9d9084e29353310f44f2e75b3` |
| [#106](https://github.com/aabaa/mizar-evo-formal/pull/106#issuecomment-7821847276) | `e5dc15c4` | `cdcb1f3c4fb952d055b944add9fe0972446bc09e1c95b819998f30238726ef2b` |
| [#107](https://github.com/aabaa/mizar-evo-formal/pull/107#issuecomment-7822963027) | `4075efb0` | `34bcda297c5a5465a96acafd0c19954f4962ae0f18cc0ba5f4afa7a55c8889d6` |
| [#108](https://github.com/aabaa/mizar-evo-formal/pull/108#issuecomment-7825476556) | `8c773981` | `6a39dffb6095f3051d300fd931b6e4b0b49d63e2c75b5a1512fcbc4fe31c7c7f` |
| [#109](https://github.com/aabaa/mizar-evo-formal/pull/109#issuecomment-7826362398) | `b1004027` | `1cebf1aee631d8a975d42104f68b87091870bc8da919aa6e2b57c88a52bd8c4d` |
| [#110](https://github.com/aabaa/mizar-evo-formal/pull/110#issuecomment-7827365902) | `91f2a662` | `a3257aee14571556f055713c918c6609769be64e39e733319e85ab20260dc6fb` |
| [#111](https://github.com/aabaa/mizar-evo-formal/pull/111#issuecomment-7828140282) | `49eaa3f0` | `cb4c65a8a9eb55b59193bb0e2e0cb1a91fd82623159a9749f2ef0491465e0c2b` |
| [#112](https://github.com/aabaa/mizar-evo-formal/pull/112#issuecomment-7828767826) | `567b2f32` | `c93cac06bf84d22d4154afc10a7c4c9b856fc2966c892073fa3b422531a5f9b2` |
| [#113](https://github.com/aabaa/mizar-evo-formal/pull/113#issuecomment-7830466035) | `8ba7487e` | `a07a8b5c6748f1bd3fe8c2e962785ff4a57c09e613d3c8dd7eb4d65ce0a3c2ae` |
| [#114](https://github.com/aabaa/mizar-evo-formal/pull/114#issuecomment-7830480180) | `90011052` | `1ccd7361751f57820ec4f09e780e3afc2945ec6ad18c09c7d6a0f00b9035533b` |
| [#114](https://github.com/aabaa/mizar-evo-formal/pull/114#issuecomment-7830480180) | `4d653e89` | `20638ad7fd2bf2ad47d1793373c29a02b81dea6503fbf459b3f0084b99bc55a8` |
| [#115](https://github.com/aabaa/mizar-evo-formal/pull/115#issuecomment-7830466343) | `8d5cd08f` | `05e197bbe008d0913ac73ef3529bf4a624bb52d8df205a68cdc4be268a6bbd6e` |
| [#116](https://github.com/aabaa/mizar-evo-formal/pull/116#issuecomment-7831022390) | `b6d0553d` | `b4075c26fa7f79c648bed6b67279a3f1f2903814305b4a23ad4003913cf5b3ea` |
| [#117](https://github.com/aabaa/mizar-evo-formal/pull/117#issuecomment-7835405190) | `a2469f92` | `42f252eeaf3ac143f50aa190f9fd1b4ba7da04342384ea762593707db280efe5` |
| [#118](https://github.com/aabaa/mizar-evo-formal/pull/118#issuecomment-7835791856) | `ceabd8eb` | `4c9c017310494cb224cbf17c582dcad8d805e8f5f409794608ad8e43fd493a68` |

I also decoded [integration.tar.xz][audit] and [117.json.xz][receipt].
Both matched the signed #117 digests
`3e603208350ccf99aafca61e7b6ecc484ad77ef5b71df782c64a353a598f6fa3`
and `14b99cb4e3b458c88d9297cf8b40549961c58ae3866988c1ec7085961e74eab8`.
All 28 internal archive checksums matched. Other receipts were checked
at payload level without revalidating every referenced artifact.

## Local recovery copy

A new private copy outside Git is at
`~/orchestration/runs-mizar-formal/formal-r5preserve-20261218/formal-r5-preservation.tar.gz`
(SHA-256 `950be8d5c5de3e81c27ea64a4d236795f4fe091bd076b4bf160269a2e86790d0`).
All 8,822 entries in its own `SHA256SUMS` were read back and verified.
It includes `formal.bundle` (SHA-256
`ec87e1d5ae4cc6a9e2829079caa6304777e04e38a66810ec685e2174a7750ec5`,
clone with `-b main`), `receipts/<head-prefix>` and matching `.sig` files,
the allowed signers file, both #117 archives, inherited scripts and
8,764 files from D3's Formal manifest. The copy omits 18 probe binaries
and does not mirror the entire processor run. Use its top-level checksums
for recovery. The unchanged nested manifests refer to the full originals.
Loss of this host would still put the local-only material at risk.

[owner]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7841488871
[design]: https://github.com/aabaa/mizar-evo-formal/blob/8ae0e28b6ce718ac60003dc0d739efbf475a8e8f/docs/original-connection-design.md#frozen-inputs-and-actual-launcher-revision
[frozen]: https://github.com/aabaa/mizar-evo-formal/tree/ee847da5223de616b3cf008236d0e5589ee7c085
[comparison]: https://github.com/aabaa/mizar-evo-formal/tree/ee847da5223de616b3cf008236d0e5589ee7c085/tests/parsing/subsettrans/comparison
[parsing]: https://github.com/aabaa/mizar-evo-formal/blob/ee847da5223de616b3cf008236d0e5589ee7c085/formal/source/parsing.miz
[hit]: https://github.com/aabaa/mizar-evo-formal/blob/ceabd8eb425cb7f7b003913517e6ed460cb6b035/tests/parsing/subsettrans/comparison/hit-inputs.sh
[transfer]: https://github.com/aabaa/mizar-evo-formal/blob/ceabd8eb425cb7f7b003913517e6ed460cb6b035/tests/parsing/subsettrans/comparison/transfer-inputs.sh
[old]: https://github.com/aabaa/mizar-evo-formal/tree/b1004027d2d5335d54a2995eac510cf0b7c2f31e/tests/parsing/subsettrans/comparison
[merge]: https://github.com/aabaa/mizar-evo/commit/cfa83548dc72d28801ecbad4877794fb18fc4a76
[d3]: https://github.com/aabaa/mizar-evo/pull/167#issuecomment-7838728462
[116]: https://github.com/aabaa/mizar-evo-formal/pull/116#issuecomment-7831022390
[key]: https://github.com/aabaa/mizar-evo-formal/pull/115#issuecomment-7830466343
[audit]: https://github.com/aabaa/mizar-evo-formal/pull/117#issuecomment-7835368865
[receipt]: https://github.com/aabaa/mizar-evo-formal/pull/117#issuecomment-7835405190
[pin]: upstream-spec.md
