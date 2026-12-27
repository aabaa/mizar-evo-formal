# Replacement reads at occurring IDs

[BindingIrrelevantRead](binding_irrelevant.miz) passed one isolated comparison
for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39), FOL-02/v1.
[BindingSubstIrrelevant](binding_lemmas.miz#L67-L71) remains open and unchanged.
This is an unsigned author result against Formal
`94a252c69d40df8a67623819ed0169b890e5fdd4`. The [language pin and predicate
notation caveat](binding.md#authority-and-scope) remain at
`22d63fd0673b9b00e589ef4c363f67ca350277ec` (Chapters 9, 10, 14 and 16).

## Pointwise step

Keep the original signature, contexts, depth, sort, formation and substitution
hypotheses. For arbitrary a, [admissibility](binding.miz#L168-L176) gives
`fol_graph(R,A)` and the implication from a ∈ G and a ∉ A to a ∈ H.
The original irrelevance guard gives a ∈ A ⇒ ¬fol_occurs(t,a). These are
the three premises of the suffix. Specializing the two universal guards
is the hand connection to the typed statement.

If a [occurs in t](binding.miz#L37-L47), it is natural and outside A.
It survives in H whenever it belongs to G. Moreover **no r can be read
at a from R**, even though [fol_value](syntax.miz#L213-L229) tests only
pair membership. The proof adapts the [domain argument](../foundation/collection_lemmas.miz#L157-L177)
in place. Graph shape makes the restriction to A equal to R. A stored
pair would therefore have first coordinate in A, contradicting exclusion.
For every b the [identity-extended ID relation](binding.miz#L203-L210)
holds exactly when b = a. This last conclusion needs no restriction to
variable-valued images elsewhere in R.

In the [free-leaf clause](binding.miz#L178-L188), at any natural cutoff,
a itself can therefore witness the unchanged branch for Free(a). No
shift witness is needed. This application is by hand. The comparison
does not construct the joint leaf graph or the finite rewrite trace,
prove occurrence containment in G or target formation, or establish
[fol_subst](binding.miz#L190-L201). No existence result was assumed.

**Invalid input checked by hand.** Take t = Free(0), G = H = {0}, A empty
and R = {pair(0,Free(0))}. The singleton path witnesses occurrence.
The two pointwise implications hold, but the extra row violates graph
shape and gives a raw read at 0. Dropping the exact graph premise would
make the conclusion false. This case was not submitted to the CLI.

## Comparison record

The supplied binary's embedded checkout path matched
`/data/project/worktrees/mizar/dot-252-b909a5fa.P1WVFDVN/checkout`,
HEAD `b909a5faba5cb31877c17e0d6f6359db3972eb55`, tree
`44340024bf08b11641e3910adcd7c2e1be615690`. The saved identity and target
directory agreed. The tracked crates and Cargo files had no diff.
ELF build ID `70ab2d00e6d30c48ab3fd6327c20e947309faa63`.
The executable shared an inode with `deps/cargo_mizar-b00bcd1960fb9d75`.
These are identity checks on the prebuilt comparator, without a rebuild.

The fresh package at `/tmp/bv-irrelevant.nr9yYM7N/01` had 34 syntax
definitions, six entry definitions and one new theorem. All definitions
are unchanged excerpts. No previous theorem or proof artifact was loaded.
The following gives the exact bytes from the repository root with
`dir` denoting the empty package directory.

```sh
mkdir -p "$dir/src"
sed -n '147,152p' tests/parsing/subsettrans/proof-checks.sh > "$dir/Cargo.toml"
printf 'version = 4\n\n[[package]]\nname = "formal"\nversion = "0.1.0"\n' > "$dir/Cargo.lock"
: > "$dir/src/lib.rs"
sed -n '8,11p;24,80p;101,105p;111,160p;172,236p' formal/fol/syntax.miz > "$dir/src/syntax.miz"
{
  printf 'import .syntax;\n\n'
  sed -n '24,48p;203,211p' formal/fol/binding.miz
  sed -n '115,129p;148,156p' formal/foundation/collection_lemmas.miz
  cat formal/fol/binding_irrelevant.miz
} > "$dir/src/irrelevant.miz"
```

One offline invocation from that directory at 2026-12-27 14:42:09 UTC,
CPU 6 only, 55 CPU seconds, 59 wall seconds and 2 GiB address space.

```sh
env -i HOME=/home/nakasho PATH=/home/nakasho/.local/bin:/usr/bin:/bin LC_ALL=C TZ=UTC \
  CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= NVIDIA_VISIBLE_DEVICES=none \
  /usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=55:55 --as=2147483648:2147483648 -- \
  /usr/bin/timeout --signal=KILL 59s \
  /data/project/run-targets/dot-252-b909a5fa.epQhLnvA/debug/cargo-mizar \
  mizar verify --locked --offline --message-format json </dev/null >stdout 2>stderr
```

Exit 0, no correction. All five package file hashes matched before
and after. Empty stderr. Raw stdout was one LF-terminated line.

```json
{"command":"verify","error":null,"kind":"command_finished","schema_version":1,"success":true}
```

The [driver](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-driver/src/bin/cargo-mizar.rs#L1547-L1624)
uses [staged mathematical checking](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-proof/src/status.rs#L78-L137).
Counts above are source counts. The CLI gave no per-item result or reusable
certificate. No official Formal acceptance, independent audit, full module
check, execution, R generation or P ⇒ R validation is claimed.

| File | SHA-256 |
| --- | --- |
| cargo-mizar | `d4f752059d3ae98b2dff32e336921e0898db7e2ed8a49cb0fcd8860c8b4df03d` |
| binding_lemmas.miz (unchanged) | `4ded4f1b4cdc007802f6b321bb76cb18653456108cfe841be9aba915c5f7998d` |
| binding_irrelevant.miz | `b189f92d35d9ed4a3df877b67c7255589b618908cf701fac92918ea60439abdb` |
| Cargo.toml | `52b8aaf80b2f53eed08ae6526b8d622ee9e6ab890fb1474d44a2d5b0881959c2` |
| Cargo.lock | `87df55dab1d39167008e48b6b2ccca96b51608a77e439b9715f18872b3dcaf30` |
| src/syntax.miz | `92fd2a890b1eea168b57cc5b816e8de7e044c7814d535e04235839840f336897` |
| src/irrelevant.miz | `e83231ca66b0a462a21e72cdf4191cd479dd345149fcfc024bd68af0021e4b8f` |
| stdout | `afc48738041d7bd38fbf66dbd3df24abc25ff6da99d6cf67048abfedf5dc97d7` |
| src/lib.rs and stderr (each) | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
