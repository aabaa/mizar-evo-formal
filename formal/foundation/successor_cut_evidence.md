# #39: strict successor cut subset and nonemptiness

Two new comparison-checked independent obligations under [#190's specialist review](https://github.com/aabaa/mizar-evo-formal/pull/190#issuecomment-8068887640), item 3. This does not rerun the full unaccepted monotonicity candidate or its historical prefixes. The bounded separation definition (201 bytes, SHA-256 `0025ab4b9d4d621e0ecd15c40fcd42baa9fec345237db1f335a4d60b9f6724b3`) is the exact original definition in #190 R2. Its prior collection alone gave no verdict on admission. These results now establish definition admission in this separate comparison module. No claim is made about the original failure leaf.

## Mathematical scope

`plan_successor_cut(a,q)` consists of the objects x of q equal to a set y containing a. Bounded separation supplies existence; extensionality supplies uniqueness. The original means statement is unchanged. `PlanSuccessorCutSubset` directly specializes its entire membership equivalence at an arbitrary object, concludes membership in q, takes the cut itself as the witness for the subset law and eliminates the equality-bound witness. The reverse inclusion is not asserted (q={∅} is a paper counterexample).

`PlanStrictSuccessorCutNonempty` assumes only a∈b and `fol_successor(b,q)`. The exact successor membership law at b gives b∈q. Taking b as the set containing a establishes the second conjunct of the cut law. Therefore b is a member of the cut. Nonemptiness is derived from a local general membership law: if an existing set C contains z then C cannot equal the zero/empty set, using equality substitution and `FolZeroDef`. The full guarded implication is specialized at the cut with z=b. The already checked subset theorem gives the other conjunct. No naturalness inheritance, minimum existence, minimum identification, or full monotonicity proof is asserted.

## Actual comparison observations

Both one-shot new inputs used the existing imported comparison executable at `6a41df21970ca98c7549e5c134069dd03f91e567`, fixed executable SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`. In an isolated offline CPU-only package the command was the fixed probe with arguments `foundation.successor_cut indexed`, elapsed timeout 60s and CPU rlimit 60s. Each new target had static source/collector/Kernel precheck before its only invocation. Neither the earlier Monotone candidate nor a historical input was re-executed.

| New target | UTC start → end (2026-12-25) | Result |
|---|---|---|
| `PlanSuccessorCutSubset` | 15:25:59.170220 → 15:25:59.667560 | loaded; 62 collected; Kernel schema 1; release registration views 0; exit 0; empty stderr |
| `PlanStrictSuccessorCutNonempty` | 15:30:35.726882 → 15:30:36.256409 | loaded; 63 collected; Kernel schema 1; release registration views 0; exit 0; empty stderr |

The basis hash bytes agree with the previous comparison basis. In the first run the cut definition is row 60 and the theorem row 61. Checked steps include the full CutLaw citation to row 60, Shape proof from both local facts, and `Take(cut)` followed by subset definition 37; final cites the subset witness. The second run included this exact checked subset theorem as a necessary dependency, not as a new result. Its new row 62 cites subset 61, full BoundaryLaw via successor definition 40, `Take(b)` for CutWitness and entire cut law via 60. The checked general empty-set disproof uses row 0, with the subsequent whole guarded specialization to the cut. Final cites local facts 1,6,8, not an unproved statement. The exact internal selection of rules is not instrumented. Two new theorem results only.

## Reproduction and raw identity

Each package has the complete unchanged `formal/fol/syntax.miz` from Formal `94a252c69d40df8a67623819ed0169b890e5fdd4` (11,087 bytes, SHA-256 `1996bf06b367143de011eb81c755a9cf00e5f291ecf8d10bb52b6aeaf2884f2c`) at `src/fol/syntax.miz`, the measured source at `src/foundation/successor_cut.miz`, and the standard 2026 comparison package geometry: `Cargo.toml` 103 bytes SHA-256 `52b8aaf80b2f53eed08ae6526b8d622ee9e6ab890fb1474d44a2d5b0881959c2`; `Cargo.lock` 150 bytes SHA-256 `5b3493e83999804ed865c7da428b0bdb24fde49ef666a9cef7a0f7872b0f8c9f`; empty `src/lib.rs`. All input bytes and the executable were unchanged after each comparison. The first entry is exactly the first 1,060 bytes of the final source; the second is all 2,426 bytes.

| Original artifact | Cut subset (SHA-256) | Strict cut nonempty (SHA-256) |
|---|---|---|
| Measured source | `d3d1030cc4625a5811bc2c59366750d5a36317ff9ab1bdd1eab8296a6e0c3e0a` | `2407de9c77f47009474d5b70cc7be7b951000004e37350bcef4f48a5ef79b80c` |
| Input inventory | `15e32a2706c855dce5b438f66368ddd0bea3abe5573d51345d9679eb544ac2bc` | `88dee5c2d1720c93ac1ba091376930b9e61e6136c82de9665a210d46e1227273` |
| Static precheck | `c61c2d94cc9bb7577bc5e04088b49e9e80b17f82c915360142ff46740a0ca20b` | `ab5da334ec6ec23b617b0f116bfa11dcb39f823ebfb4a2579026feded0d7484f` |
| Invocation record | `acb541c624d7cb7a719fb5f24d5b750c4c546c4e473526f47d594e9cd10110c1` | `2c2d535df1b74fa9c489fabd6b535bd4857e9b497fca725f1a1d07685b5f23b6` |
| Raw stdout | `af9bb0c0c5a567c8303aec8cb80737d60d3585035065ca2485950735ebd0548f` | `5dde6630cb26d052ad845b3a48735c99fed51b3089367ceeca4ecda764bca9e5` |
| Raw stderr | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| Complete original manifest (7 entries each) | `ecc691b4092678811e86917e4662ff2357556383dce71a8ea53fa3c4a7e5ecaa` | `797fb718fe5d6121df64b77bc928d7d273de091ac7b37dcde34cf132f9d2a147` |

Both original manifests matched 7/7. Original records remain under approved local custody; private environment paths and raw logs are not published here. This is unsigned author evidence pending independent review, not a new approval. The official pin `22d63fd0673b9b00e589ef4c363f67ca350277ec` is unchanged and not run. #39 remains OPEN, #188 signature HOLD and existing Kernel/TCB/axiom/runtime/qualification/HOLD/NO-RETEST remain unchanged. The shared extrema results in #193 are not part of these comparison inputs. Their necessary integration for a least cut member and the independent identification of that member remain downstream work.
