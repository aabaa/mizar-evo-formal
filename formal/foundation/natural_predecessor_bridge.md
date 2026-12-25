# #39: predecessor bridge — compared proof slices

This is a follow-up to [#193](https://github.com/aabaa/mizar-evo-formal/pull/193), exact source parent `002eee9c3eb36565c5fd97983bd76acdce6e29cb`, under [#190, comment 8068887640, item 2](https://github.com/aabaa/mizar-evo-formal/pull/190#issuecomment-8068887640). The four previously compared extrema theorems belong to #193; their prior independent outcomes are not counted again. The dependency-included new comparisons below extend that work. #39 remains open, and #188 signature wait remains.

## Mathematical scope

- `PlanNaturalSubsetReflexive` follows from `FolSubsetDef`: every object in n is in n. The direct proof does not introduce a self-witness.
- `PlanNaturalSelfMaximum` applies the complete natural extrema clause at A=n, the already proved subset reflexivity, and the given nonzero assumption. This yields both extrema for n. The set n itself witnesses the equality-bound `ExtremaAtN` fact, and elimination produces the extrema predicate for n. The maximum projection is precisely the existential statement in the final theorem. The proof does not assume existence of a greatest member independently of these facts. The nonzero assumption is essential: the empty natural has no member.

## Exact new comparison observations

Existing comparison processor `6a41df21970ca98c7549e5c134069dd03f91e567`; fixed imported probe executable SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`. The probe reports successful source load, collection, then Kernel checking and release registration views; collection alone earns no proof credit. The basis hash bytes in the two original outputs are identical: `[225,157,206,78,170,237,217,157,24,181,239,231,96,131,251,241,248,235,77,242,216,238,201,98,129,213,194,224,175,162,67,53]`. The official pin `22d63fd0673b9b00e589ef4c363f67ca350277ec` was unchanged and not run; its earlier refusal is not a new result.

| New target | UTC start → end, 2026-12-25 | Actual outcome |
|---|---|---|
| `PlanNaturalSubsetReflexive` | 15:01:22.640369 → 15:01:23.147614 | loaded; 67 items; Kernel schema 1; release registration views 0; exit 0; empty stderr |
| `PlanNaturalSelfMaximum` | 15:06:13.057774 → 15:06:13.579822 | loaded; 68 items; Kernel schema 1; release registration views 0; exit 0; empty stderr |

Both comparisons ran the exact new entry `foundation.natural_extrema indexed` in an isolated package, with an elapsed timeout and CPU limit of 60 seconds, offline CPU-only environment. The actual commands used the same fixed probe, and each new input was run exactly once. The first tested the 4 already compared extrema declarations as necessary dependencies of the extended module plus the new reflexive theorem (new index 66, citation 37). The second added a new proof at index 67. Its actual checked block steps include:

| Local fact | Justification actually present in the checked steps |
|---|---|
| `SelfSubset` | prior theorem 66 |
| `InstanceAtN` | prior theorem 62 |
| `Clause` | local facts 0, 2 |
| `ApplyAtN` | prior theorem 63 |
| `ExtremaAtN` | `Take(n)` with facts 0, 1, 3, 4 |
| `Both` | local fact 5 |
| `MaximumAtN` | prior theorem 65 |
| final existential | definition 60 and local facts 6, 7 |

The final proof cites the maximum implication and the definition. Unfolding the definition also exposes the needed existential conjunct even when bound variable IDs differ. Exact internal rule selection is not instrumented. No separate rerun of the old four cases, earlier rejected predecessor input, or official-pin input occurred.

## Reproduction identities and original custody

For both new comparisons the generated package contains the exact baseline Git `formal/fol/syntax.miz` (origin `94a252c69d40df8a67623819ed0169b890e5fdd4`, 11,087 bytes, SHA-256 `1996bf06b367143de011eb81c755a9cf00e5f291ecf8d10bb52b6aeaf2884f2c`) under `src/fol/syntax.miz` and the measured entry under `src/foundation/natural_extrema.miz`. The first entry is the initial 1,611 bytes of the new exact source; the second is all 2,787 bytes. The initial 1,518 bytes of both are the unchanged #193 parent source. Other package files: `Cargo.toml` 103 bytes SHA-256 `52b8aaf80b2f53eed08ae6526b8d622ee9e6ab890fb1474d44a2d5b0881959c2`; `Cargo.lock` 150 bytes SHA-256 `5b3493e83999804ed865c7da428b0bdb24fde49ef666a9cef7a0f7872b0f8c9f`; empty `src/lib.rs` SHA-256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`. This is the existing comparison fixture geometry, not a new package infrastructure.

| Original artifact | Subset reflexive SHA-256 | Self maximum SHA-256 |
|---|---|---|
| Entry source | `4a08320114805fe8c799f87cce55c5526dc2068b20aa57c970f12bbcb96a9d1e` | `b44b7f0f0d390146f0b73322c8681f37d0064dccf16fc31067c2c3eea404fad5` |
| Input inventory | `8c87b4db7c8c4554e0e28431130af4bc18d11bb30005143edabe3e28b00a0e70` | `d95ef24696b34390173b62d5319cf4e3050a2ec492a3388b79cd31cc53023367` |
| Precheck record | `c2982298852953bd02ad0591f54122b5ead87233aa06467ae16663bac1d2e38b` | `d63de0238eb8149e2a8c4ef1349d23dc40f2ecd61fd8aa43be53f5cbc2d9fcb9` |
| Invocation record | `cb9b043fc5e5f7c39e9885bb7b8b8c98e509d79807b0f347086503de72937879` | `47cf861604ca79cc664b6b1691d33a004a49626515491379e85b88f8b77ea42c` |
| Raw stdout | `42542a83bd81d8f1ca93a4a9f5edd5fab365656546831ba1d48d7290b11bd9e6` | `4eed32b180daac7923ffe0c652994fe6e6afe5334fdded2ef82a050cbce097fd` |
| Raw stderr (empty) | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| Complete original manifest (8 entries) | `03d5c3f4f890a3273237523fc3cf7c63f02333e56ba2879911fb2ef0e5dc3ac9` | `6e4d6a5164acbdbdb6f5a60bd7ba32267694668f00d9b127c82120351f828e3e` |

Both original manifests were verified 8/8. Original records remain under the approved local evidence custody; they are not duplicated or published here. This is unsigned author evidence. Independent review and signature, formal pin acceptance, naturalness inheritance for a member, and the full `PlanNaturalPredecessor` are separate remaining obligations. No runtime or proof qualification change, no new Kernel/TCB/axiom, no merge authorization.

## Third independent obligation: greatest member gives the object-level successor law

`PlanGreatestMemberSuccessorLaw` uses the transparent, nonrecursive `LibGreatestMemberDef` to state the original greatest-member condition. Expanding it gives exactly `b in n & (for x being set st x in n holds x = b or x in b)`. The named guard adds no assumption or semantic strength. The original raw-guard draft was stopped before any comparison: the repeated quantified guard and its occurrence in `assume` receive distinct binder IDs in the existing collector's structural equality check. No diagnostic or Kernel verdict was observed on that static draft. The first and only executable comparison used the named equivalent guard, whose assumption is binder-free.

For natural n with greatest member b, `FolNaturalDef` implies `FolTransitiveDef` and hence b ⊆ n and all objects in n are equal to sets. If an object z belongs to n, choose a set x equal to z, apply maximality to x and substitute, obtaining z ∈ b or z=b. Conversely, either z∈b gives z∈n by inclusion, or z=b gives z∈n by b∈n. This establishes the exact membership equivalence for every **object**. The explicit `take b` witnesses the base yielding that same law, and equality elimination closes the original object-level conclusion. If maximality were omitted, n=2, b=0, z=1 would be a counterexample (paper only). No naturalness of b is assumed or proved here.

The completely new separate module `foundation.natural_successor_law` imports only unchanged `fol.syntax`; the extrema module was not re-run in this comparison. Its entry has 1,884 bytes, SHA-256 `780411d30f569e673e311cdf52d974149d585dc30e4b46a3941785fcc541e045`. All other package contents and the probe identity match the geometry above. Actual first run, 2026-12-25 15:16:03.161661 → 15:16:03.681654 UTC, loaded, 62 collected, Kernel schema 1 with the same basis, release registration views 0, exit 0, empty stderr. New definition at index 60 and theorem at index 61. The actual checked block includes Greatest via citation 60, Trans via 39, Sub via 38 and facts 1,2, the object-to-set condition via 38,36, forward/earlier/top guarded proofs, `Take(b)` in the base witness with fact 5, and final elimination with fact 6. Exact intermediate inference selection is not instrumented.

| Original artifact | Greatest-member law SHA-256 |
|---|---|
| Input inventory | `b798756e366895fdb2c1a893682a0afa267586879960936d1cc316601fdf8768` |
| Precheck record | `c233d80285af7358cb1ed1c708744ac05488c92401a387caad88aa937a7e9949` |
| Invocation record | `5a0dcd7baf77e7fdd72065cd29b23231bc5f86058acecfb184e76808cf4278a9` |
| Raw stdout | `46fe3bac0755a1a4aed8a3c3ca84b6f5bb08700f52f057d625ff6a2d5c83209c` |
| Raw stderr (empty) | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| Complete original manifest (7 entries) | `48ecef5d116daa3d090ab4538ceeba46c526bfe53b80a732e859969f0b6c4692` |

The original manifest matched 7/7. Original records are retained under approved local custody and are not duplicated or published here. This comparison did not load the two final modules together; no cross-module theorem reuse or full predecessor proof is asserted. Together this follow-up has three new compared theorem results, not seven or more: reflexivity, self maximum, and the greatest-member successor membership law. The official pin was not run. The full `PlanNaturalPredecessor` remains open pending member naturalness and checked composition. Existing pin, Kernel, TCB, axioms, execution/proof qualification and HOLD/NO-RETEST remain unchanged.
