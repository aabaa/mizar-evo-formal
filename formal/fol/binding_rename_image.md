# Which free IDs contribute to a renaming?

[BindingRenameImage](binding_rename_image.miz) passed one isolated comparison.
The original [BindingRenameFv](binding_lemmas.miz#L82-L86) remains open.
This is an unsigned [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)
observation for [FOL-02/v1](binding.md#authority-and-scope) at Formal
`94a252c69d40df8a67623819ed0169b890e5fdd4`. The [official pin](../../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec` (Chapters 9, 14 and 16).
The parenthesized predicate syntax caveat still applies at that pin.

## Exact connection

For arbitrary A, R and t, the three clauses together give the following
equivalence for every b. The left side is the original existential.

```text
(∃a. fol_occurs(t,a) ∧ fol_rename_value(A,R,a,b))
  ↔ (fol_occurs(t,b) ∧ b ∉ A)
    ∨ (∃a. a ∈ A ∧ fol_occurs(t,a) ∧ fol_natural(b) ∧ fol_value(R,a,fol_free(b))).
```

* **Retained** takes b itself. [Occurrence](binding.miz#L37-L47) supplies naturalness.
* **Mapped** takes the occurring key a of the displayed row. There is no
  second lookup at b, even when b is also a key.
* **Recover** starts with the existential. If the first alternative fails,
  the identity branch of [the relation](binding.miz#L205-L210) is impossible.
  The same source a must occur and supply the pair in R. This proves the
  remaining alternative without assuming a graph, totality or injectivity.

The displayed equivalence is a hand reading of the checked conjunction.
The natural target test is internal to the mapped alternative. As an invalid
case, take t = Free(2), A = {2}, b = {1} and R = {pair(2,Free(b))}.
The zero-edge path witnesses 2. Dropping the test would admit that row,
although b lacks transitivity (0 ∈ 1 ∈ b but 0 ∉ b) and cannot be an image
under the relation. This boundary case was checked by hand only.

Under the original [renaming guard](binding.miz#L212-L222), it remains to
prove that occurrence in **u** is equivalent to this disjunction. That
requires relating the finite rebuild to occurrence paths, including the
effect of shifting a free leaf. Neither the substitution FV law nor any
other open theorem was used. No assertion about reads outside A is needed.

## Isolated comparison

The prebuilt executable matched the SHA-256 below and ELF build ID
`70ab2d00e6d30c48ab3fd6327c20e947309faa63`. It shares an inode with
`deps/cargo_mizar-b00bcd1960fb9d75`. Its embedded path pointed to
`/data/project/worktrees/mizar/dot-252-b909a5fa.P1WVFDVN/checkout`.
HEAD `b909a5faba5cb31877c17e0d6f6359db3972eb55` and tree
`44340024bf08b11641e3910adcd7c2e1be615690` matched the saved identity.
The target directory matched and the tracked crates and Cargo files had
no diff. Target metadata reports rustc 1.99.1 (58cf8f9c3). No rebuild.

Exact construction from the repository root, with a fresh directory
`dir=/tmp/bx-rename.KgKRiR9w/01`. Only definition excerpts and the new
proof suffix enter the package. Source counts are 34 syntax definitions,
three binding definitions and one theorem. No prior proof was loaded.

```sh
mkdir -p "$dir/src"
sed -n '147,152p' tests/parsing/subsettrans/proof-checks.sh > "$dir/Cargo.toml"
printf 'version = 4\n\n[[package]]\nname = "formal"\nversion = "0.1.0"\n' > "$dir/Cargo.lock"
: > "$dir/src/lib.rs"
sed -n '8,11p;24,80p;101,105p;111,160p;172,236p' formal/fol/syntax.miz > "$dir/src/syntax.miz"
{
  printf 'import .syntax;\n\n'
  sed -n '24,48p;203,211p' formal/fol/binding.miz
  cat formal/fol/binding_rename_image.miz
} > "$dir/src/rename_image.miz"
```

From that directory, one invocation on CPU 3 with limits of 55 CPU seconds,
59 wall seconds and 2 GiB address space. No correction or rerun.

```sh
env -i HOME=/home/nakasho PATH=/home/nakasho/.local/bin:/usr/bin:/bin LC_ALL=C TZ=UTC \
  CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= NVIDIA_VISIBLE_DEVICES=none \
  /usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=55:55 --as=2147483648:2147483648 -- \
  /usr/bin/timeout --signal=KILL 59s \
  /data/project/run-targets/dot-252-b909a5fa.epQhLnvA/debug/cargo-mizar \
  mizar verify --locked --offline --message-format json </dev/null >stdout 2>stderr
```

2026-12-27 14:50:56.668014576 to 14:50:57.157100143 UTC. Exit 0.
All five package hashes matched before and after. Stderr was empty.
Raw stdout was one LF-terminated line (94 bytes).

```json
{"command":"verify","error":null,"kind":"command_finished","schema_version":1,"success":true}
```

| Input or stream | SHA-256 |
| --- | --- |
| cargo-mizar | `d4f752059d3ae98b2dff32e336921e0898db7e2ed8a49cb0fcd8860c8b4df03d` |
| binding_lemmas.miz (unchanged) | `4ded4f1b4cdc007802f6b321bb76cb18653456108cfe841be9aba915c5f7998d` |
| binding_rename_image.miz | `695093b6efc01f65fcf45f04fb8bc80d3b22ef851cc276a51b764d0ac56aa35d` |
| Cargo.toml | `52b8aaf80b2f53eed08ae6526b8d622ee9e6ab890fb1474d44a2d5b0881959c2` |
| Cargo.lock | `87df55dab1d39167008e48b6b2ccca96b51608a77e439b9715f18872b3dcaf30` |
| src/syntax.miz | `92fd2a890b1eea168b57cc5b816e8de7e044c7814d535e04235839840f336897` |
| src/rename_image.miz | `4dfc6d047a458226eb624647e6dc177e98feb71ef78b4447b3657f4e69e3b187` |
| stdout | `afc48738041d7bd38fbf66dbd3df24abc25ff6da99d6cf67048abfedf5dc97d7` |
| src/lib.rs and stderr (each) | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |

The [driver](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-driver/src/bin/cargo-mizar.rs#L1291-L1309)
uses development policy for this [staged mathematical check](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-proof/src/status.rs#L78-L137).
The CLI emitted no per-item counts or reusable certificate. No official
Formal acceptance, full module check, independent audit, pilot execution,
R generation or P ⇒ R validation follows.
