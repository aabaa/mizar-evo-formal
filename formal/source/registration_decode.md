# Decoding registration codes

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-03/v1 · FOL-01/v1 · unsigned author comparison

**Run 15 checked 19 new structural theorems together in 103 linked items.
This slice closes zero of the 19 original registration targets.** The
[proof fragment](registration_decode.miz) uses arbitrary sets, including
empty, coincident and malformed fields. No finiteness or distinctness
hypothesis is required. Independent audit is pending.

## What the code determines

Write E(i,T), C(i,T,A,B) and F(i,t,T,B) for the three
[original constructors](registrations.miz#L8-L32). The table gives the
zero-based indices in the accepted entry.

| Rows | Checked result and argument |
| --- | --- |
| [72](registration_decode.miz#L5) | Zero is empty, one contains only zero, and two contains both. This proves all three inequalities. The membership argument at lines 8–33 matches [foundation/examples.miz](../foundation/examples.miz#L233-L258). |
| [73–75](registration_decode.miz#L59) | No E equals a C or F and no C equals an F, even with independently chosen payloads. Transport the code through a singleton of its defining pair. Pair injectivity would equate the outer tags. |
| [76–78](registration_decode.miz#L206) | Within a kind, peel each nested pair. This recovers i and T for E, i, T, A and B for C, and i, t, T and B for F, in order. |
| [83–87](registration_decode.miz#L419) | Each ID witness puts i in the first position of the inner pair. Two witnesses for one code therefore agree. Conversely, supply the actual fields to the original ID disjunction. For each constructor with first argument i, the ID relation at j holds iff i = j. |
| [93](registration_decode.miz#L728) | Factor the [static conflict disjunction](registrations.miz#L49-L55) both ways through one opposed set D. The possible codes are E(j,typ_type(X,D)), C(j,X,Y,D) and F(j,X,Y,D). The first case can take Y = ∅. |
| [95–97](registration_decode.miz#L919) | Exclude both wrong kinds, decode the remaining fields and construct the reverse witness. The exact three tests appear below. |
| [100](registration_decode.miz#L1182) | A set belongs to the union of the three images iff it has exactly one ID. The [two predicates](registration_decode.miz#L1169-L1180) quantify over the ID and keep all remaining fields existential. |
| [101–102](registration_decode.miz#L1264) | Negative and positive boundary proofs use nonemptiness of pairs and the actual [signed opposition test](types.miz#L98-L102). An empty code has no ID. E(i,∅) has ID i and no static conflict. Opposite signs for p in A alone do not trigger conflict for C with empty B. Placing both in B triggers conflict for C and F. Empty B clears the F test too. |

For every set T, including a set outside the image of `typ_type`, row 95
uses the [exact existential](registration_decode.miz#L912-L917).
Expanding that single private abbreviation gives

```text
typ_static_conflict(E(i,T))     iff ex q,L being set st T = typ_type(q,L) & typ_opposed(L)
typ_static_conflict(C(i,T,A,B)) iff typ_opposed(B)
typ_static_conflict(F(i,t,T,B)) iff typ_opposed(B)
```

The private abbreviations name subformulas and witnesses. The distinct
membership guards used to open existential witnesses all hold by
reflexivity, since x belongs to {x,y} for every y. They impose no input
conditions. The common header alone does not establish that a set is a code.

These laws fix the branch and fields for [TypObligationExists](type_registration_lemmas.miz#L20-L23).
ID uniqueness goes from a code to its ID. Different codes can share
an ID. The reverse implication inside a database still needs
[TypDatabaseDef](registrations.miz#L57-L65). The same decoded code can be
used as a key in [activation](registrations.miz#L112-L120) without inferring
eligibility, visibility or correctness evidence from its shape.

## Frozen inputs and assembly

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`. The
[language pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. See the
[SRC-03 authority table](types-registration.md#authority-and-selected-fragment)
for chapter 17 and grammar A.17. The set codes belong to this selected
mathematical fragment. The predicate syntax boundary under L2 remains.

The [#223 signed facts](https://github.com/aabaa/mizar-evo-formal/blob/8c8b890c51c34b94b6bdd42c958534eca1d0c81d/formal/source/registration_literals.miz)
use the same pair proof and zero/one argument. The following frozen
slices cover different obligations. None is imported or replayed.

| Slice | Inspected Formal revision |
| --- | --- |
| #225 finite requirements and conclusions | `96216faa620ff854759e80736446755c27166cfa` |
| #226 activation no-retroactivity | `09197ae40faee621f5a3953ec7c95cf39c291cf3` |
| #227 activation existence and uniqueness | `fe922ad19cf63d2099a440f5249c6d47441f2967` |
| #228 conjunction traces through all prefixes | `ceb91ea04f7eea7857e820defd8742b2d4fe1086` |

Use a fresh directory `$unit` outside the checkout. From the repository
root the following constructs the accepted five-file fixture. The author
copied the shared manifest, lock, empty Rust library and complete syntax
source from the #223 comparison. The entry has one import, then ten
verbatim slices separated by blank lines, then the complete fragment.
Line ranges include both endpoints and the final LF.

```sh
mkdir -p "$unit/src/fol" "$unit/src/comparison"
sed -n '147,152p' tests/parsing/subsettrans/proof-checks.sh > "$unit/Cargo.toml"
cat > "$unit/Cargo.lock" <<'LOCK'
# This file is automatically @generated by Cargo.
# It is not intended for manual editing.
version = 4

[[package]]
name = "formal"
version = "0.1.0"
LOCK
: > "$unit/src/lib.rs"
cp formal/fol/syntax.miz "$unit/src/fol/syntax.miz"
{
  printf 'import ..fol.syntax;\n\n'
  for range in 16,19 21,24 26,29 98,102; do
    sed -n "${range}p" formal/source/types.miz
    printf '\n'
  done
  for range in 8,12 14,18 20,24 26,32 49,55; do
    sed -n "${range}p" formal/source/registrations.miz
    printf '\n'
  done
  sed -n '115,146p' formal/foundation/collection_lemmas.miz
  printf '\n'
  cat formal/source/registration_decode.miz
} > "$unit/src/comparison/registration_decode.miz"
```

Rows 0–59 come from [fol.syntax](../fol/syntax.miz), 60–68 from
[types](types.miz) and [registrations](registrations.miz), and 69–71
from [two private helpers and PlanPairInjective](../foundation/collection_lemmas.miz#L115-L146).
The latter is an existing proof checked inside this input. The remaining
31 items comprise 12 private predicates and the 19 new proofs.

| File or range | SHA-256 |
| --- | --- |
| Cargo.toml | `52b8aaf80b2f53eed08ae6526b8d622ee9e6ab890fb1474d44a2d5b0881959c2` |
| Cargo.lock | `5b3493e83999804ed865c7da428b0bdb24fde49ef666a9cef7a0f7872b0f8c9f` |
| fol/syntax.miz | `1996bf06b367143de011eb81c755a9cf00e5f291ecf8d10bb52b6aeaf2884f2c` |
| types.miz | `7fc5be7cfd24fef5cfb5918b385b06c7490454fd2f108c3c4fbbfa7a90f58303` |
| registrations.miz | `022a877701f22495235d8829d71054c077145339c60cf80b5e1fb9108b374585` |
| collection_lemmas.miz lines 115–146 | `ed9d407674a0ad899cb1a9ff0d251bbce130f9cb9369d86250645d3dbac6b681` |
| Delivered fragment, 52,291 bytes | `8983d3ba068b3fc96df75533eba0bf39efd3ef5c6a04e5fb4c2718bd4d60e409` |
| Run 15 entry, 55,128 bytes | `e455e6f4f2f29d540ef5970390c5cc327cd3a7e1b92d6b89ffda9cd1065a934a` |

## Linked comparison

The prebuilt [processor #158](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
at `6a41df21970ca98c7549e5c134069dd03f91e567` used imported SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
The [probe source recipe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L81)
uses both Kernel and release sections. Its imported.rs SHA-256 is
`6d445a1e8948c7bc19bbd77ea452c506b39fcbe40bfbee62e7f144c6d9f8342f`.
The [probe manifest recipe](../../tests/parsing/subsettrans/proof-checks.sh#L105-L145)
includes mizar-kernel as in the offsets route. Recorded Rust 1.99.1,
x86_64-unknown-linux-gnu, probe lock SHA-256
`807271eafb4d5b5cf9871195f23a39cff71127412f6d274c76614ff7d3c52d02`.
No build ran here. The loader uses a fixture snapshot and the comparison
Kernel's built-in TG basis. Shared binary, fixture or collector errors
could affect all runs.

CPU 4 was online and the capture process confirmed affinity {4}. With
`$imported` the absolute executable and HOME and PATH from the prior
fixture, the effective invocation from each fresh package was

```sh
cd "$unit"
env -i HOME="$HOME" PATH="$PATH" LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  GPU_DEVICE_ORDINAL= NVIDIA_VISIBLE_DEVICES=none RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /usr/bin/taskset --cpu-list 4 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$imported" comparison.registration_decode indexed </dev/null
```

All runs loaded on 2026-12-26 UTC. Each pass printed Kernel schema 1
and zero release registration views, with empty stderr. Counts overlap.
Every passing fragment is a byte prefix of the delivered file. Append
the indicated number of bytes to the same 2,837-byte prelude to identify
each accepted input. The refused fragments are separate private captures.

| Run | Fragment bytes | UTC start–end | Wall s | Collected | Exit | Result | Entry SHA-256 |
| --- | ---: | --- | ---: | ---: | ---: | --- | --- |
| 01 | 1653 | 04:08:49.155898–04:08:49.722767 | 0.567 | 73 | 0 | pass | `669e9333d1077953f587d7fa2e7ab436d8d58edf86fdfb6ef0c399ffd621c396` |
| 02 | 7347 | 04:09:16.985596–04:09:17.622365 | 0.637 | 76 | 0 | pass | `cad54d81167e3c2c5d2824274c21568ca7ff4c4402b894e41d7089bfa7bcb8b3` |
| 03 | 14245 | 04:09:20.855723–04:09:21.634970 | 0.779 | 79 | 0 | pass | `bdcd45f850b55557e0ad720b7ff0fe8e38b40e6f429b7b2a7bf1ca6e7b803181` |
| 04 | 18829 | 04:10:14.526991–04:10:15.397471 | 0.870 | 84 | 0 | pass | `26a2729d734bc8cb5ee5f85b119cb95dc7974bb1fb5c1d6c1d6a97aee4cc3b17` |
| 05 | 20826 | 04:10:31.279305–04:10:32.003691 | 0.724 | — | 1 | collection | `f5783f0a3644f6591622b219c072b50f6ccd995caa6e77b5b43918be1d40dfb8` |
| 06 | 21018 | 04:10:54.578736–04:10:55.471012 | 0.892 | 85 | 0 | pass | `f656ec7404787968938eaf34739821d95ef52730edee17a5ef06f9f68c7d27b6` |
| 07 | 25045 | 04:11:08.123369–04:11:09.093745 | 0.970 | 88 | 0 | pass | `1e691ec2297bf5db1978a615897d55516303cc11984d8c7d12d102be5035b733` |
| 08 | 33618 | 04:12:06.997911–04:12:08.119725 | 1.122 | 94 | 0 | pass | `47ebee91197978c0eaf3520f06b2855f97fc9137332c392934df02b2d2f78259` |
| 09 | 37536 | 04:12:47.358863–04:12:48.603137 | 1.244 | 96 | 0 | pass | `9de3702b3a3997af2e35a82ae60229e1e9bb0bcf5198f783ad037438b6248952` |
| 10 | 43400 | 04:12:52.706620–04:12:53.987098 | 1.280 | 98 | 0 | pass | `c075ce00f791714034ebd524e2c4dd76863def4047bf3cf808431a8e140d1aaf` |
| 11 | 45854 | 04:13:28.045732–04:13:29.201731 | 1.156 | 99 | 1 | unproved | `b98768c456742a6b97fc9810740ed2ebf96eea98d11409d2211a0dde2d5c7c8e` |
| 12 | 46077 | 04:13:49.049009–04:13:50.273539 | 1.224 | 99 | 1 | unproved | `932becfcf3b3e34cffe3a4c4398bb167a4a8cd63fcea7ee74014b0b3d3a39e53` |
| 13 | 46746 | 04:14:22.038992–04:14:23.413203 | 1.374 | 101 | 0 | pass | `772c130939b1329fe2d76cd342150c85197c76ced764e133284466be39a4b47b` |
| 14 | 50352 | 04:14:53.669628–04:14:55.095182 | 1.425 | 102 | 0 | pass | `cf996240325372f48d0efb509d8c78106c355162198a3e702c14b9946016458e` |
| 15 | 52291 | 04:15:11.678360–04:15:13.144678 | 1.466 | 103 | 0 | pass | `e455e6f4f2f29d540ef5970390c5cc327cd3a7e1b92d6b89ffda9cd1065a934a` |
| 16 | 60891 | 04:16:02.085119–04:16:03.547060 | 1.462 | 108 | 1 | unproved | `625447d0e946046f2da981082cffeb5251581cbe5c4eb26fb1570565fcdd8453` |
| 17 | 60352 | 04:16:25.378420–04:16:26.785687 | 1.407 | 107 | 1 | unproved | `32df110d631d7f24dafe4dccf604080ed61f530d682759f936fdfe02ece6481f` |

* 05 returned `subset.source.unsupported_or_inconsistent`. RegIdUnique
  lacked an explicit witness, sufficient for refusal under the
  [proof block intake rule](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3567-L3578).
  06 takes the common pair as witness for equality of both header codes.
* 11 and 12 returned `kernel.theorem.unproved` on entries extending 10
  with RegTypeConflict. The second proof held T as a variable during
  inversion. Informally, when T is typ_type(q,L), pair injectivity fixes
  the two coordinates of any competing decomposition, so the test in
  row 95 reduces to typ_opposed(L). This additional specialization has
  **no checked proof here**. Work resumed from 10 on the independent
  ID domain and boundary cases.
* 16 and 17 extended 15 with an optional attempt at unique syntactic
  output for fixed c and e under every decoding. The proposed outputs
  were fol_ex(c), fol_all(fol_imp(c,e)) and fol_imp(c,e), respectively.
  17 exposed the results as explicit witnesses in place of a private
  uniqueness predicate. Both returned `kernel.theorem.unproved`.
  No supported conclusion about these proofs or actual obligations follows.

The diagnostics identify no failing leaf. Both repeated failures ended
their respective branches. No refused suffix enters run 15 or supplies
a premise. No prior standalone proof, typed import, private bridge,
guard, model, or #228 finite wrapper was retried.

## Audit boundary

Private captures retain individual packages, source slices, statements,
argv, environment, UTC, resource usage, exits and both streams. Input
and tool hashes matched before and after every invocation. A separate
read of all 17 records checked byte assembly, distinct inputs, indexed
proof names and prior citation indices without executing the comparator.
The 269-file SHA-256 manifest passed `sha256sum -c`.

| Evidence | SHA-256 |
| --- | --- |
| Run 15 stdout | `9e08f0301abac3509ca9eee7aeefcb22acf4e1cf660b9d996aa30da52d9a2299` |
| Run 15 stderr | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| Run 15 statements, each header through LF before proof | `ca500160f367574dfa0266bb83d1d4b3fbf23635a812f1580ba69e085b8cad93` |
| Raw manifest | `8176c98dac0beaa4d083ed7369fbc6c16dba78bd1bbe49547070d932c7262dfa` |

No separate local, pinned or original typed graph check ran. No public
definition or open statement changed. The earlier #226 result keeps its
own scope and count. TypObligationExists, formation, guard and conjunction
witnesses, semantics, soundness and closure gain no proof credit here.
No admission, reusable receipt, pilot execution, R generation or P ⇒ R
validation. The pin, Kernel, TCB, axioms, specification, proof eligibility,
#188 signature and HOLD/NO-RETEST boundaries remain unchanged. No #254
draft was applied.
