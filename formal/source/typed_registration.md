# Typed registration guards and set membership

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-03/v1 · FOL-01/v1 · Unsigned author comparison

**Eight auxiliary proofs passed together in the [caller](typed_registration.miz).**
For signatures and vocabularies built from arbitrary fields, one actual
[typed step](registrations.miz#L205-L215) gives finite F and H and both
set-member guards required by [#250](https://github.com/aabaa/mizar-evo-formal/pull/250).
With a supplied [universe](registrations.miz#L249-L258) at the same S, V,
G and W, U is finite. Testing inclusion on **set** facts suffices for
the **object** inclusions F ⊆ H, F ⊆ U and H ⊆ U. **The three tests
themselves remain open.** No original target closed.

## Proof scope

The records are the original [FolSignature](../fol/syntax.miz#L252-L259)
and [TypVocabulary](types.miz#L36-L44). The following are zero-based
rows in run 09. There are no new definitions or axioms.

| Row | Original input and checked consequence | Citations |
| --- | --- | --- |
| [84](typed_registration.miz#L6-L10) | A fixed step K → K gives the database and the state K for arbitrary S and V, as needed for the comparison point in TypClosureLeast. | 82 |
| [85](typed_registration.miz#L12-L15) | For arbitrary S, [a conjunction](types.miz#L133-L148) gives set members of F through finiteness. This covers the fact carrier only. | 70, 44 |
| [86](typed_registration.miz#L17-L27) | [An instance](registrations.miz#L189-L201) gives registration of the same r, the terms judgment and t ∈ W for the actual subject. | 81 |
| [87](typed_registration.miz#L29-L38) | [A database](registrations.miz#L57-L66) gives the same vocabulary, finite R and set members of R. | 78, 44 |
| [88](typed_registration.miz#L40-L49) | [A state](registrations.miz#L162-L170) gives the same vocabulary and terms, finite F and set members of F. | 80, 44 |
| [89](typed_registration.miz#L51-L59) | A step F → H gives the database and both states, with arbitrary V. | 82 |
| [90](typed_registration.miz#L61-L104) | A step alone gives finiteness and set members on both sides. The proof takes H itself as the output. | 82 twice, then 80 and 44 for each side |
| [91](typed_registration.miz#L106-L173) | A step and a universe give finite U and the three inclusion equivalences above. | 83, 80, 82 twice, 80 and 44 twice, 36, 37 |

Rows 86–88 quantify over all nine fields and name the resulting aggregates
with typed S and V and explicit constructor equalities. Row 89 does this
only for S. Rows 90–91 pass both constructors directly to the original
predicates. Their only logical inputs are the indicated step and, for
91, universe. No rule identifying an arbitrary record with a reconstruction
from its fields is assumed. The constructor cases do not discharge the
unrestricted two-record projection.

[Set members and subset](../fol/syntax.miz#L172-L184) use object
quantifiers. By [FolFiniteDef](../fol/syntax.miz#L237-L244) a finite
side A has set members. For an object x ∈ A take its set representative
b = x. Then b ∈ A, so a set-level inclusion test puts b and hence x in
the destination. Conversely object inclusion applies to every set fact.
Row 91 supplies F and H for the two representative claims. It repeats
the projections locally because the attempt to apply row 90 failed.

### What remains

* Informally [TypStepDef](registrations.miz#L209-L214) retains b ∈ F by
  the first disjunct. A set member of either state has a subject t ∈ W
  and a literal l by TypStateDef, so TypUniverseDef covers that very
  fact. The direct retention and stored witness attempts failed. No
  retry of the quantified witness or claim of checked inflation or coverage.
* [#252](https://github.com/aabaa/mizar-evo-formal/pull/252) constructs a
  set candidate inside a supplied finite carrier. No such candidate or
  set-only proof was imported here. A common J representing exactly the
  pairs (A,b) witnessed by r ∈ R and typ_instance at some t, rule
  correspondence, closure of U and construction of a typed universe
  remain open. [#248](https://github.com/aabaa/mizar-evo-formal/pull/248)
  still needs the typed trace and truth connections. See the
  [original targets](type_registration_lemmas.miz#L13-L88).
* The [SRC-03 authority](types-registration.md#authority-and-selected-fragment)
  includes §§3.4, 17.4–5 and 17.7 at the unchanged [specification pin](../../docs/upstream-spec.md)
  `22d63fd0673b9b00e589ef4c363f67ca350277ec`. Predicate parentheses
  retain the documented grammar caveat. No full-package or local-only
  check, pin check, build, reusable receipt, semantic execution, R
  generation or P ⇒ R validation. No Kernel, TCB or binder change.
  Independent root audit and owner disposition remain pending.

## Observations

The [#254 comparison](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
used the supplied prebuilt imported probe and fixture snapshot.
All inputs loaded. Each pass had empty stderr, Kernel schema 1 with
the built-in TG basis, zero release registration views and all indexed
rows. Totals overlap. All other runs exited 1 without a Kernel line or
release result. Except for 06, stderr was `Error: "kernel.theorem.unproved"`.
No failing leaf or counterexample was reported.

| Run | Change | Collected | Exit | Wall / CPU seconds |
| --- | --- | ---: | ---: | ---: |
| 01 | Fixed step | 85 | 0 | 0.5078 / 0.5075 |
| 02 | Added arbitrary S,V step guards | 86 | 1 | 0.4018 / 0.4016 |
| 03 | 01 plus conjunction set members | 86 | 0 | 0.5112 / 0.5110 |
| 04 | Added instance guards | 87 | 0 | 0.5170 / 0.5168 |
| 05 | Added database, state and step guards | 90 | 0 | 0.5337 / 0.5334 |
| 06 | Added finite sides without explicit witness | — | 1 | 0.3789 / 0.3787 |
| 07 | Introduced H in the sides proof | 91 | 0 | 0.5523 / 0.5521 |
| 08 | Added inclusion tests citing row 90 | 92 | 1 | 0.4656 / 0.4653 |
| 09 | Derived both sides locally in row 91 | 92 | 0 | 0.5792 / 0.5789 |
| 10 | 09 plus retention at b | 93 | 1 | 0.4690 / 0.4688 |
| 11 | 09 with t ∈ W negated in row 86 | 92 | 1 | 0.4671 / 0.4668 |
| 12 | 09 plus stored subject and literal | 93 | 1 | 0.4719 / 0.4717 |

Run 11 changes only [line 26](typed_registration.miz#L26) to conclude
`not t in W`. Both original instance branches require membership.
A hand example uses the [first chain rule](type_registration_examples.miz#L60-L71)
at t = fol_free(fol_zero), W = {t}, the [seed](type_registration_examples.miz#L94-L99)
as requirements and the positive finite attribute at t as conclusion.
This example was not executed.

Static clues at the comparison revision are separate from diagnostics.
The [guarded equivalence](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L5970-L6001)
in 02 has seven Boolean atoms including two structure guards, the
step, database, two states and a quantified clause. The [bounded rule](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L4990-L5005)
allows six. The [Boolean check](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L5458-L5497)
treats a quantified clause as an atom. Run 06 stopped at
`subset.source.unsupported_or_inconsistent`. The [block collector](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L4016-L4029)
requires a take. In 08 the nine field variables occur only inside
constructors, which [instance inference](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L6583-L6618)
does not traverse.

## Portable assembly of run 09

Start at the Formal root with the new caller and the providers from base
`94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The following
recreates the scratch package in a fresh
external directory P. Each omitted byte up to the last cut becomes a
space except LF. Module paths, record fields, offsets and record blocks
46 and 5 are preserved. Later registration block numbers are local to
the excerpt. The scratch package has no full-package identity guarantee.

```sh
P=$(mktemp -d)
export P
mkdir -p "$P/src/fol" "$P/src/source"
: > "$P/src/lib.rs"
cat > "$P/Cargo.toml" <<'TOML'
[package]
name = "formal"
version = "0.1.0"
edition = "2021"
[package.metadata.mizar]
edition = "2026"
TOML
cat > "$P/Cargo.lock" <<'LOCK'
# This file is automatically @generated by Cargo.
# It is not intended for manual editing.
version = 4

[[package]]
name = "formal"
version = "0.1.0"
LOCK
python3 -B - <<'PY'
from pathlib import Path
import os
dest = Path(os.environ["P"]) / "src"
cuts = {
    "fol/syntax.miz": [(1, 351)],
    "source/types.miz": [(1, 5), (10, 157)],
    "source/registrations.miz": [(1, 4), (6, 66), (154, 170), (189, 215), (249, 258)],
}
for name, spans in cuts.items():
    lines = (Path("formal") / name).read_bytes().splitlines(True)
    for i in range(1, spans[-1][1] + 1):
        if not any(a <= i <= b for a, b in spans):
            lines[i-1] = bytes(10 if x == 10 else 32 for x in lines[i-1])
    (dest / name).write_bytes(b"".join(lines[:spans[-1][1]]))
PY
cp formal/source/typed_registration.miz "$P/src/source/"
```

Equivalent invocation for an authorized comparison, with IMPORTED the
absolute path to the supplied binary. The [probe recipe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
documents the loaded, collected, Kernel and release stages. The shared
binary and capture environment cannot independently establish tool provenance.

```sh
cd "$P" || exit 1
env -i HOME="$HOME" PATH="$HOME/.cargo/bin:/usr/bin:/bin" LC_ALL=C TZ=UTC \
  CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RUSTUP_AUTO_INSTALL=0 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" source.typed_registration indexed </dev/null
```

| SHA-256 input or observation | Digest |
| --- | --- |
| Supplied binary | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| Eleven-file transfer manifest | `9f9507ccd478742e24e104da096cf553c15cefcdfc0876c14046e7d4955bb238` |
| fol.syntax | `587753de903b7a50c0776d541d4863e5a50fb20dcb27e2a99f135d0aea3d35b8` |
| source.types | `33d5a68cb2e86a3adf316f3772eba293e48bee73c780b34c4526d601c88beb33` |
| source.registrations | `5891fac77a6a40db973151cc8f59719949c8b16f5fb39a9772f5d46f168b5db2` |
| source.typed_registration | `554507ba3b96641a71d9634df2df0eb29eced3eb13f3953e5f567a6b7b7a4ac0` |
| Package before and after | `0563a0fcf62c8f1a0b94786c7dcbf149bc2f4334063a64b8103abfc6a38cb8d2` |
| stdout | `dc08e83d997ac4665e8c035f4e567c40485dc87b1a4ade36a0106d575b9ed464` |

Exact inputs including the failed callers, full source originals, UTC,
argv, environment, CPU and wall time, status, both streams and manifests
are in the separate author evidence for root review.
