# SubsetTrans evidence recovery trial

2026-12-18 JST · TR-02/P0 · [Formal #60 decision][owner] ·
[previous inventory and reconstruction recipe](subsettrans-preservation.md) (#122) ·
Formal base `a26901874257f1c189a0c97c8109c573f85a161f`

**Off-host preservation is blocked.** The assigned destination is
`dev-linux2:~/preservation/mizar-formal-evidence-20261218/`.
Direct LAN SSH on port 22 with batch mode and strict host key checking
returned `Permission denied (publickey)` (255), including on retry.
No remote command ran, no bytes were transferred and the destination
directory, free space and contents remain unconfirmed. Access through
an existing authorized SSH identity is needed. No alternate destination
was selected. All results below are from **dev-linux1 only**.

## What was staged

The private directory on dev-linux1 is
`~/orchestration/runs-mizar-formal/formal-evpreserve-20261218/private-r5/`
(mode 0700, outside the checkout). The originals remain in place.
The gzip tar archive contains the complete [#167 run][d3] `ev/` directory,
including build outputs and all 18 probe binaries omitted from #122's
smaller recovery copy. The two [#116 files][receipt] came directly from
the integration audit directory. No evidence files are in this change.

| Private file | SHA-256 |
| --- | --- |
| `evidence.tar.gz` (1,545,407,919 bytes) | `6ad6aa489f59107c943c9b55c2deb47c01390a250d3a1638b4ae23bc6805e42d` |
| `original.tsv` | `5aac81f3ad3b93e669543e8d3b02255adda51b10f4cabddac5dcca7563523606` |
| `SHA256SUMS` (archive, inventory, inventory program and path list) | `707af6fe96f0f5af3199fc3cb1f5f2695f730b42d4680402c3ef35622adfa56d` |
| `verify.sh` (separate recovery driver) | `1de18d5c81e88303ff991e1e2ced524d6dbc68d402e591df8ad039107a24ebbb` |

The private inventory sorts relative paths bytewise. Each LF-terminated
row contains the path, a tab, and `d` for a directory, `l` plus the literal
link target, or `f` plus decimal length and SHA-256. Tabs separate fields.
The following hashes cover the regular-file rows of each group in that
order. The full inventory also covers 3,371 directories and 17 symlinks.

| Group | Files | Bytes | SHA-256 of file rows |
| --- | ---: | ---: | --- |
| #167 `ev/` | 24,694 | 6,611,784,680 | `546ba012497ba8e6defff82d176460468419ee8cca00b8bbcacbfeeac9646f00` |
| Inherited D3 comparison | 811 | 2,171,345 | `001dce0a587914206f9c36a542e90f1954993102f773321d4d0a51c7345f99d0` |
| D4 fixtures and call record | 386 | 5,002,839 | `130e4da809ad26c12e4cd1b1847687819f163ea20e6941e2465d2d4c0c2cc1ab` |
| #116 payload and signature | 2 | 2,032 | `36f8ab31192a17f3a798dd7b18528387e20525e9172e2f1c9e94d245b36206e0` |
| Prover files and reconciliation references | 16 | 63,584,429 | `4819f23e127f90b804be70ce9fae4c220c7ee2663f8f0d6c7cd494505d7bd6c9` |
| `support/` | 4 | 2,123,947 | `b3e5fde188df4b691b1b3450e225ff142c8a3c0d1d4493b4ed46e39d06714211` |
| **Total** | **25,913** | **6,684,669,272** | |

The archive mirrors source paths below the extraction directory with
the leading slash removed. Under `~/orchestration/` on the source host
the selected paths were as follows.

* `runs/mizar-167integ-20261218/ev/` and the adjacent `repo/.tools/provers/`.
* `runs/mizar-d3-20261218/ev/final-comparison/` supplied `scripts/`,
  `baseline/`, `probe-fixture/`, `unit-fixture/` and `provenance.json`.
* `runs/mizar-d3integ-20261218/ev/d4/` supplied `inputs/`, `cases/`
  and `results/calls.jsonl`.
* `runs-mizar-formal/2026-12-18-formal-pr116-integrated-audit/` supplied
  `receipt.txt` and `receipt.txt.sig`.
* The referenced prover directories came from
  `runs/mizar-165integ-20261218/repo/.tools/provers/`. The archive also
  includes the referenced cvc5 executable and library directory and
  CaDiCaL executable under `/data/project/`. Eight reconciliation inputs
  came from `runs/mizar-s0-integration-20261218/ev/159/` and
  `studies/2026-12-13-mizar-custody-migration/`. See the private `roots`
  list for exact paths.
* `support/` contains #122's `formal.bundle` and `allowed_signers`,
  the derived public key and the input-only Bash block from
  [#122 lines 128–182][recipe]. The bundle SHA-256 is
  `ec87e1d5ae4cc6a9e2829079caa6304777e04e38a66810ec685e2174a7750ec5`.
  It supplies the launcher checkout and historical Formal objects.

## Local empty-directory trial

`bash verify.sh` exited 0. After `sha256sum --quiet -c SHA256SUMS`,
it created an empty `restore/` and ran `tar -xzf evidence.tar.gz -C restore`.
`python3 inventory.py restore restored.tsv` and
`cmp -s original.tsv restored.tsv` found no missing, extra or changed
entries. A second inventory of the original paths also matched.
This comparison covers names, types, regular-file lengths and contents,
and link text. It does not certify filesystem permissions or ownership.

* Both original and restored unsigned manifests passed
  `sha256sum --quiet -c`. The 82-entry `evidence.sha256` hash was
  `7d23fd4b6785117d9dfec8c61c8b94a19248510c16965d67c7dcb8345eb4961d`.
  The 8,782-entry `formal/SHA256SUMS` hash was
  `b60edcb83e4ddedae11ae0768f312ecd8d31d5c9e04ae1d7b994f0bf93c238e2`.
  Applying all three body diffs with `patch --batch --fuzz=0` to the
  inherited bodies reproduced the captured scripts. The sites file,
  unit fixture and both D4 input directories matched directly.
* The #116 payload and signature SHA-256 values were
  `b4075c26fa7f79c648bed6b67279a3f1f2903814305b4a23ad4003913cf5b3ea`
  and `43e77e532735c334d680dc7c0064531833de95128dd679c11c8668d637119834`.
  The [published key][key] fingerprint matched
  `SHA256:2ybjVSTLHhBerJKRwstf/nyZUYpvbcZsEht4qBiX+rE`.
  `ssh-keygen -Y verify -I mizar-formal -n mizar-formal-receipt -f allowed_signers -s receipt.txt.sig < receipt.txt`
  returned 0. Appending one LF in a pipe returned 255.
  The signed head `b6d0553d` resolved to the signed tree `b749e953`
  and was an ancestor of `45532d0b`. This relies on the published key.
* A fresh `git clone -b main` from the bundle, `git bundle verify`
  and `git fsck --full --no-dangling` passed. The frozen `ee847da5`
  archive of `formal` and `tests/parsing/subsettrans` matched `fixed-input/`.
  At detached `ceabd8eb`, `bash "$u/inputs.sh"` with `u` set to the
  restored support directory rebuilt the lists offline with Cargo 1.99.1.
  Each list matched the inherited baseline and both #167 lanes byte for
  byte. The five package manifests per list also matched both lanes.
  Swapping the first two rows in memory failed all six lane comparisons.

| Ordered list | Rows | SHA-256 |
| --- | ---: | --- |
| #106 | 38 | `daf0d776024f7e0299111a7639b1d75cbfee6f7106559a1ecaf9f8acef0f9109` |
| #107 | 66 | `e0f678803a02bc9a72b1f3935cade925843ba5fe63eef49fab0f8ed500672424` |
| #108 | 72 | `ef0bb852eab6c4f53ac32e18e8c6f23260d21ee41a90ff2409dc16d4fe219cc6` |
| Concatenated in that order | 176 | `9b4a30c9b0f54e222091430e362327fbc7a673687fb3bda993a2152372a2a395` |

## Remaining recovery work

All 16 absolute symlinks have corresponding archived targets under the
restore prefix. Their literal paths still point outside that prefix.
The one relative link resolved inside it. Historical scripts also name
the original launcher, run and tool paths. The trial used the bundle
and scratch paths. No links or original scripts were rewritten.
The entire sibling processor checkout, other runs, shared build caches
and system toolchain are outside this snapshot. The referenced
`tests/fixtures/x-base2026/Cargo.toml` matched both archived processor
copies. A relocated full processor replay remains untested.

Once authorized access works, transfer only `evidence.tar.gz`,
`original.tsv`, `inventory.py`, `roots`, `SHA256SUMS` and `verify.sh`
privately by rsync or scp to the assigned directory. Check the two
control hashes above before running `bash verify.sh` in a fresh directory
on dev-linux2. Record the inventory comparison, unresolved absolute
paths, signature control and ordered list comparisons there before
counting off-host recovery.

The historical comparison used processor parent `fbae7f7d`, candidate
`1a7294c3` and merge `cfa83548`. No processor was run. No definitions,
acceptance criteria, [pin](upstream-spec.md), local or linked proof status,
strict execution, independent R, P ⇒ R, M1c or G3 result changed.

[owner]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7843489713
[d3]: https://github.com/aabaa/mizar-evo/pull/167#issuecomment-7838728462
[receipt]: https://github.com/aabaa/mizar-evo-formal/pull/116#issuecomment-7831022390
[key]: https://github.com/aabaa/mizar-evo-formal/pull/115#issuecomment-7830466343
[recipe]: https://github.com/aabaa/mizar-evo-formal/blob/766274ca5667b8a20e347909849ab7c98512e080/docs/subsettrans-preservation.md#L128-L182
