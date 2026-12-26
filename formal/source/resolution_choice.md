# Two public equality providers at one root

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · D · ASSURE-06/v1 · SRC-02/v2 · SRC-01/v1.1 · FOL-01/v1 · LIB-01/v1

**STOP at the named candidate and the combined occurrence result.**
The linked comparison proves the exact equality-provider set with three
environment predicates expanded. It also proves a concrete Neq lookup
and distinct external IDs separately. No checked theorem joins them into
an `env_candidate`, `env_ambiguous`, `env_missing` or `env_selected` result.

## What the construction proves

[EnvRootEqualitySet](resolution_choice.miz#L368-L422) has no hypotheses.
For any sets m, a, b and proposed identity d, the expanded test succeeds
iff d = a or d = b. Here are all the fields used by
[EnvCoreCandidateDef, EnvAccessibleDef and EnvExportedDef](environments.miz#L252-L272).
The proof builds the tables directly. It uses `pc_support_members(x,y)`
for the unordered pair, including x = y.

| Field | Value |
| --- | --- |
| modules and roots | {m} |
| reexports | ∅ |
| public_symbols | {a,b} |
| owners | {(a,m),(b,m)} |
| roles | {(a,src_eq),(b,src_eq)} |

Read the defining bodies from the role test through the root and home
existentials. Substitution of the table entries above and reassociation of
conjunction give exactly [lines 373–377](resolution_choice.miz#L373-L377).
The graph reads and [env_reach](environments.miz#L199-L207) retain their
original predicates. Both witnesses are m. The path is `src_seq1(m)`,
length one, last index zero. Its sole value is in the module set.
An edge would require a successor index in {0}, thus a member of ∅.
In reverse, the role read alone forces one of the two keys by pair
injectivity. The set collapses to a singleton when a = b. This is an
explicit enumeration, with no separate proof of `fol_finite` or of
[environment validity](environments.miz#L229-L250).

Run 11 checked all 236 items, including five new auxiliary proofs. Rows
are zero-based and overlap across runs.

| Row | Linked result |
| --- | --- |
| [230](resolution_choice.miz#L185-L305) | Every n ∈ M reaches itself for any edge set D. |
| [232](resolution_choice.miz#L326-L366) | The two rows with common payload x give exactly keys a and b at x. |
| [233](resolution_choice.miz#L368-L422) | The expanded visible provider set above. |
| [234](resolution_choice.miz#L424-L454) | The [three-row constructor](syntax.miz#L275-L279) stores a Neq formula at 2 with child slots 0 and 1. The first two rows and span are arbitrary. The proof supplies all five [kind witnesses](environments.miz#L39-L44). |
| [235](resolution_choice.miz#L456-L526) | For any m, the two [external IDs](environments.miz#L33-L37) at keys 0 and 1 differ. An equality would force 0 = 1. |

Rows 227–229 reuse [parsing lines 46–223](parsing.miz#L46-L223)
verbatim, including two private functions. Lines 192–246 reuse
[239–293](parsing.miz#L239-L293) of the same file. Row 231 reuses
[PlanPairInjective](../foundation/collection_lemmas.miz#L130-L146) with
those private helper names. No new credit for these dependencies.
No semantic definition changed.

## Where composition stopped

**Informal instance.** Put a = env_external_id(m,0) and
b = env_external_id(m,1) in row 233. Row 235 separates the identities.
At site 2, row 234 supplies the Neq alternative of
[EnvReferenceDef](environments.miz#L274-L281). Choosing src_eq for both
[core alternatives](environments.miz#L283-L293) would supply two distinct
witnesses of [ambiguity](environments.miz#L326-L333). This argument needs
no uniqueness or completeness claim about the other reference roles.
It does not establish an S0 input, valid environment, declaration checks
or a resolver disposition.

* Run 08 attempted the named reference at 2. Run 09 separated the
  triple membership and proved only the stored kind.
* Run 10 attempted the exact two-key equivalence at `env_core_candidate`
  with the original SrcEnvironment constructor, explicit export and
  accessibility witnesses. That route stopped. No typed closure assumed.
* Run 12 attempted a common role with the Neq clause and a universal
  provider equivalence. Run 13 moved d to the outer quantifiers and
  separated the role guard. Both stopped. No further attempt.

All four unsuccessful inputs above reached `kernel.theorem.unproved`.
The diagnostic identifies no failed leaf. Their complete entries remain
in the handoff. The retained proofs give no checked passage through the
structure guards. This example uses one root with two keys and Neq.
[EnvCoreAmbiguityRejected](environment_examples.miz#L321-L325) uses
two modules, Eq, S0 and a selection exclusion. It stays open, as do
[PlanSourceChildEarlier, PlanResolutionUnique and PlanSelectionExcludesErrors](proof_plan_lemmas.miz#L6-L16).
No original theorem or example closes. The work does not replay
[#263](https://github.com/aabaa/mizar-evo-formal/pull/263),
[#264](https://github.com/aabaa/mizar-evo-formal/pull/264) or
[#267](https://github.com/aabaa/mizar-evo-formal/pull/267).

## Inputs and observations

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [language pin](../../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See the
[SRC-02 authority](environments.md#authority-and-supported-constructs)
for §§9.9.2, 11.2.4, 12.4–6, 14.7 and 19.4, including the predicate
notation caveat. This used the prebuilt [#254 comparison](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
and [indexed probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L81)
with step reporting. The supplied #264 report records Rust and Cargo
1.99.1 for the historical build. No rebuild or independent toolchain
check here.

Use #264 run 07-source's Cargo.toml, Cargo.lock and empty src/lib.rs.
Under src/ preserve the complete Formal files fol/syntax.miz,
foundation/{integers,data,collections}.miz and source/{syntax,environments}.miz
relative to formal/. The sole entry is source/resolution_choice.miz.
No prior proof entry, example or open theorem module is included.
From each package root with IMPORTED the absolute path to the supplied
`../fixed/imported`, the command was

```sh
env -i HOME="$HOME" PATH="$HOME/.cargo/bin:/usr/bin:/bin" LC_ALL=C TZ=UTC \
  CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RUSTUP_AUTO_INSTALL=0 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 7 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" source.resolution_choice indexed </dev/null
```

All starts were on 2026-12-26 UTC. Each distinct package ran once.

| Run | Start | Collected | Exit | Wall / CPU seconds |
| --- | --- | ---: | ---: | ---: |
| 01-path | 20:37:14 | 231 | 1 | 1.4865 / 1.4853 |
| 02-root | 20:37:42 | — | 1 | 1.4125 / 1.4104 |
| 03-label | 20:37:53 | 231 | 0 | 1.9236 / 1.9218 |
| 04-keys | 20:38:17 | — | 1 | 1.4227 / 1.4218 |
| 05-code | 20:38:33 | 232 | 1 | 1.5038 / 1.5018 |
| 06-invert | 20:38:54 | 233 | 0 | 1.9543 / 1.9527 |
| 07-public | 20:39:13 | 234 | 0 | 1.9886 / 1.9869 |
| 08-neq | 20:39:29 | 235 | 1 | 1.5232 / 1.5208 |
| 09-node | 20:39:55 | 235 | 0 | 1.9836 / 1.9824 |
| 10-core | 20:40:22 | 236 | 1 | 1.5959 / 1.5937 |
| 11-distinct | 20:40:52 | 236 | 0 | 2.0156 / 2.0147 |
| 12-providers | 20:41:18 | 237 | 1 | 1.6237 / 1.6208 |
| 13-point | 20:41:42 | 237 | 1 | 1.6345 / 1.6328 |
| 14-last | 20:42:18 | 236 | 1 | 1.5708 / 1.5695 |
| 15-key | 20:42:20 | 236 | 1 | 1.4756 / 1.4749 |
| 16-private | 20:42:22 | 236 | 1 | 1.4758 / 1.4751 |
| 17-role | 20:42:23 | 236 | 1 | 1.4752 / 1.4747 |
| 18-node | 20:42:25 | 236 | 1 | 1.4794 / 1.4788 |
| 19-identity | 20:42:26 | 236 | 1 | 1.4824 / 1.4816 |

All loaded. Exit 0 yielded Kernel schema 1 on the comparison TG basis,
all indexed rows, zero release registration views and empty stderr.
Runs 03, 06, 07, 09 and 11 end at lines 305, 366, 422, 454 and 526.
Run 01 specialized the path to a singleton. Run 02 generalized it and
decoded the stored pair explicitly but hit `checker.definition.duplicate_label`.
Run 03 renamed the root assumption. Run 04 stopped at
`subset.source.unsupported_or_inconsistent`. Run 05 supplied the pair
code explicitly. Run 06 instead separated the two implications with
pair inversion and a stored key witness. All other exit 1 results besides
02 and 04 gave `kernel.theorem.unproved`. No failure gave a release result.

Each negative changes one line of 11. Rejection tests proof sensitivity
and supplies no countermodel.

| Run | Line | Mutation and reason |
| --- | ---: | --- |
| 14 | 301 | Take last = 1. A length-one path ends at 0. |
| 15 | 332 | Replace d = b by d = a. The second key can differ. |
| 16 | 374 | Publish only a. A distinct b loses its export. |
| 17 | 373 | Store zero as b's role. Its equality read is no longer guaranteed. |
| 18 | 428 | Request the kind at 0. The first operand is arbitrary. |
| 19 | 458 | Compare the key-zero ID to itself. Strict distinction fails. |

| Asset | SHA-256 |
| --- | --- |
| imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| 11 entry | `319689350a86007a130fc80f3bdace8c84c1930c7fd44d7252b7bd19b056d90a` |
| 11 stdout | `a0c09bec5418378f0b9bb7f870d4a2c55bf74b003c6d17f10cc1f316e7d4498e` |
| choice-raw.sha256, 338 files | `286d2f0a5b646c80c1a6d56b66f4bb803a203e6586ef4f049b925ceec554b2e6` |

The author handoff under `../evidence/choice/` retains all packages,
commands, environments, raw streams, UTC endpoints, exit codes,
resource measurements, byte spans and pre/post inventories. The
offline inventory check compared the six complete imports to the base,
verified reused spans, all controls and the retained entry, and checked
stream hashes and row indices. Shared binary, fixture and capture
errors remain risks for [independent audit](https://github.com/aabaa/mizar-evo-formal/issues/63).
Keep #39 open. No standalone local or pin acceptance, reusable receipt,
semantic execution, runtime test, R generation, P ⇒ R validation or
Stage 2 work. Kernel, TCB, axioms, signing, eligibility and HOLD remain
unchanged.
