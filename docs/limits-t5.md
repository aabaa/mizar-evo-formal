# T5 · Limits at byte 18210

[Formal #60](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7862937773) ·
[processor #30](https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7862933756) ·
TR-02/P0 · 12/19 第3回 · unsigned author checks

**The original assertion remains unproved.** On comparison #183 with the
417-item parsing input, all 451 declarations before the selection check.
The Kernel rejects the selected proof. The tracked score stays **1/4**.
Only 31790 passes. T5 rechecked that positive control and 18210. The
other two results are carried from [S2](pilot-115-s2.md), with no new
417-item verdict here for 11838 or 32207.

[The comparison proofs][proof] separate three results.

* Given the three initializations and an explicit three-element enumeration
  premise, `LimitsScale` establishes Scale for the actual middle value.
  `LimitsAtInit` then proves the requested predicate via `PilotScaledLimits`.
  Replacing just that use by `LimitsByCuts` also checks.
* `LimitsSums` proves the closed formula
  `pilot_limits(pc_four, pc_add(pc_four, fol_two))` without the enumeration
  premise. Its direct argument uses both computed offsets.
* With three visible initializer equalities in a **changed program**,
  `LimitsFromInit` proves the selected predicate. Neither the mathematical
  result nor this edited selection proves the original at 18210.

## What the selection needs

The [pinned specification](upstream-spec.md) treats [ghost constants][ghost]
as immutable specification values. [§20.4.2][assert] requires the entire
proposition in the current state. [§16.5][by] requires justification from
the cited evidence. The edition 2026 comparison is separate from acceptance
at that pin.

Apply [S7 #202][s7] to [pilot_terms lines 326–335][site]. Resolve the three
set bindings by their declaration identities, distinct from the imported
nullary functor `pc_four`. Keep the original ordered arguments and read the
initializer at each declaration. Carry these equalities to the named goal
on the straight-line path, with no intervening write. Byte spans below are
zero-based, half-open UTF-8, from the keyword through the semicolon.

| Declaration | Required equality | Statement SHA-256 |
|---|---|---|
| 17642..17687 | `five = pc_add(pc_four, fol_one)` | `c2bd7f2b4f38e95f2ccae9991208cd5aceadfe3f72331633adf1fcc734be2a3d` |
| 17692..17736 | `six = pc_add(pc_four, fol_two)` | `2ae5bffc4fb7d10bb13d83b131f9441951a34fc4e1b2d26904aaaabb5c20ac50` |
| 18015..18043 | `four = pc_four` | `d00a82e16913f5287004e4ae8c17d191ec48e42bd3a11c3afc2e9197cf8bab76` |

The Scale site precedes the declaration of `four`. Use `pc_four` there.
At 18210 the earlier declarations still have to be traced even though
`five` occurs only in the proof. The original goal reads the functor and
the captured `six`. Resolve its sole citation to [PilotCuts][cuts].
Recheck every required producer, retain the original citation and
introduce any required specialization and witness elimination as explicit
checked steps. Swapping in another theorem is a separate experiment.

For a future S7 state collector, cross the intervening specification
declarations by following the resolved reads. Retain their scope, types,
RHS applications and immutable versions. Check that no intervening statement
changes a dependency or shadows a use. Stop on a missing origin or an
unverified required transition. Do not promote any of 17741, 17865 or
18048 to a fact. The [#183 suffix walk][walk] handles ordinary `var` and
stops after including the nearest ordinary `const`. A ghost declaration
ends this walk without an equality. The measured candidate at 18210 is
`App(432, [App(252, []), Var(4142)])`, with no initializer antecedent.
A previous claim proposed for local checking still needs its own proof.

## Arithmetic and the two Scale proofs

[PcFourDef][add] identifies the functor with the admitted result of
`pc_add(fol_two, fol_two)`. [PilotAddOffsets][offsets] constructs a shared
successor pair and proves both complete sum relations at every natural
start. `LimitsSum` checks the result against PcAddDef, using AddUniqueness
in the natural case and the common zero fallback otherwise.
`LimitsSteps` identifies both witnesses with the actual functor values.

`LimitsBase` proves the steps from zero to one to two.
`LimitsChain` applies the paired increments first at two and then at
`pc_four`, whose naturalness follows from the first pair. This yields

```text
fol_two → pc_add(fol_two, fol_one) → four → five → six
```

Each arrow is [FolSuccessorDef][succ]. The last two arrows share the
same initialized `five`. The extra step for [PilotScaleDef][scale] is to
identify the computed third value with [fol_three][three].

**Remaining mathematical proof obligation on #183.** The only new
definition is the private scratch predicate `limits_listed(A)`. Every
object in A must equal zero, one or two. It is required at the literal
`{fol_zero, fol_one, fol_two}`. Informally, [§13.4.1][enum] enumerates
exactly those elements. By the first two successor laws and emptiness of
zero, the members of the successor of two are exactly the same three.
Extensionality identifies the sets. The comparison proof
`LimitsThird` checks this reasoning with the upper inclusion explicit.
It proves the lower inclusion by the three listed cases. It transfers
the successor law, including naturalness, using the resulting equality.
PcSupportSuccessorUnique then identifies the computed third value.

Here are the one-item local reductions. Both collect. Introduction checks
and elimination stops at `kernel.theorem.unproved` (exit 1). This records a
bounded search result. The experiment establishes no impossibility theorem.

```mizar
theorem Listed: for a,b,c,x being object st x = a or x = b or x = c holds x in {a,b,c};
```

```mizar
theorem Listed: for a,b,c,x being object st x in {a,b,c} holds x = a or x = b or x = c;
```

With Scale established under that guard, `LimitsAtInit` uses `four = pc_four`
to obtain Scale at **(pc_four, five, six)**. Two checked continuations agree.

1. [PilotScaledLimits][scaled] gives the exact atom. In its proof, Scale
   and PilotScaledDef first put `six` in the scaled set. PilotCutTransfer
   transports this member to the limited set. PilotLimitedDef recovers Limits.
2. `LimitsByCuts` specializes PilotCuts with that same middle value. From
   `∃n. n = six ∧ pilot_limits(pc_four,n)` substitute the equal endpoint.
   The proof exhibits `six` for the guarded result. This avoids the set
   transfer. Both routes depend on PilotCuts.

**Equality alone cannot introduce a member.** In an isolated context
take `six = fol_zero`. Scale would imply that `five` belongs to the empty
set. Both sets are empty and equal, and the required zero membership in
`six` fails. This is a counterexample without the initializers.
The 95-item local controls check the endpoint proof and reject both
`take five` in its place and a membership claim from the equality alone.

**Direct comparison.** `LimitsAdvance` proves that two successive steps
preserve every previous member, include the starting ordinal and exclude
the new endpoint from itself. `LimitsFromInit` applies this at zero, two
and four to prove all six positive and three negative clauses of
[PilotLimitsDef][cuts]. It uses the computed third value throughout.
It needs no enumeration elimination. Keep this route available while
the Scale premise and ghost capture are open.

## Measurements

Both proof variants collect and check **598/598** items locally and
through public imports under release policy. These are overlapping checks
of the same eleven new theorems and one private definition. The linked
client is a scratch extension of singleton to retain its private pair
constructor. The full 417-item parsing input is unedited. No source proof
count from this comparison is added to the integrated corpus.

Selections are independent. For a refusal the [Kernel][order] must reach
`definitions::assertion` after the entire prefix loop. A separate GDB
replay observed this for every selected refusal below with the same probe
stdout and diagnostic. A pass requires exit 0, empty stderr and terminal
`release accepted`. No subsequent policy refusal occurred.

| Unchanged 417 input | Collected | Premises checked | Selected proved / released | First stop or result |
|---|---:|---:|---:|---|
| 17741..17860 initial three steps | 0 | — | — | Collection, conjunction |
| 17865..18010 Scale | 0 | — | — | Collection, citation list |
| 18048..18110 membership | 0 | — | — | Collection, preceding declaration |
| 18115..18205 equality | 1 | 1 (94) | 1 | PilotCutTransfer |
| 18210..18258 Limits | 1 | 1 (451) | 0 | Selected, PilotCuts slot 433 |
| 31790..31813 post-write | 1 | 1 (224) | 1 | Positive control |
| **Six selections** | **3** | **3** | **2** | Three unreached, one refused |

Collection failures return `subset.source.unsupported_or_inconsistent`.
The localizations reuse [S2](pilot-115-s2.tsv) and [S5](pilot-115-s5.md#18210--limits)
on identical statements. The new measurements are the diagnostics and
stages above. The previous 388-item Limits prefix was 422 at slot 404.
The 417 input changes the prefix by 29. The new Limits stdout SHA-256 is
`23262c0106f9bb2823a610e094e8517682b72dbf6fab275e9a67d153d962c97a`.

**Edited selections only.** Each starts at byte 18210 with a 598-item
prefix. Padding preserves that offset, without preserving source identity.
Use `by LimitsFromInit` unless indicated. All nine collect, all nine pass
premise checking, **two** prove and release. Each other selection stops
at `kernel.theorem.unproved` (exit 1).

| Case | Capture or change | Initializer equalities in candidate | Proved |
|---|---|---:|---:|
| ghost | Original declarations | 0 | 0 |
| const | Three ordinary constants | 1, only four | 0 |
| visible | Ordinary const five, var six, var four, no writes | 3 | 1 |
| no-prior | Visible, blank all four assertions at 17741 through 18115 | 3 | 1 |
| scale | Visible, ask for Scale by LimitsScale | 3, missing enumeration premise | 0 |
| conditional | Visible, Limits by LimitsAtInit | 3, same missing premise | 0 |
| wrong-four | Visible, initialize four to two | 3, one changed | 0 |
| wrong-five | Visible, use +2 for five | 3, one changed | 0 |
| wrong-six | Visible, use +1 for six | 3, one changed | 0 |

The visible candidate has the three nested equality antecedents in
declaration order. The goal uses the same `six` variable as the second
antecedent. Changing five breaks this proof even though five is absent
from the goal. Such a rejection tests the guard and does not imply the
resulting proposition is false. The ordinary declarations are diagnostic
inputs only. Their erasure, executability and equivalence to ghosts have
no certification here.

## Inputs and replay

| Role | SHA | Tree |
|---|---|---|
| Formal base | `f2dd6638ea5171d968801f2c93148df7f1315ccf` | `7f9a8113cd9c913cd64dafc005dc991e6826c69c` |
| [#126 integration](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7862296399) | `2a5f7f7f3e2acabc15acea79bcae6f3f7995e101` | `4eee69e94605cc56d929fa6ebfa3ef4a404e7d27` |
| Processor #183 | `53d49bb51143d03f3f692177904b2c00d81f3b2e` | `9fcdbb89005f3d79fee5376e82c4e9dc618cc8da` |
| S7 design only | `ad8c8c64400e7cc35d5f7d944887be017bdfb403` | `d95b7b6084d3a8cf154037000648590f0ad96277` |

No T5 run of #125 (`e9c91ba7`, 388 items), #194 pre-integration
`cc91e16f` or #194 updated candidate `9b266be6`. Preserve the
[historical comparison](pilot-115-s2.md) separately. No census rerun.

| SHA-256 | Input |
|---|---|
| `f4648c90438dc1d79007a20aa5e6a97cfa489dabe59553688276a28dd197d67e` | 31-source package manifest including Cargo files and lib.rs |
| `80303d50d7b220f485ea0fe1249edf715c32b60f26638cefe497ac706daf2176` | parsing.miz |
| `5cbaadff028c8eefe2a8c667df1032a2945d99e54a314b83a8ff2c783cafc384` | terms.miz |
| `ea93624b6c7cbb963e3036eddf68c502a923d024cb39895ea8344e5e107c51ef` | 18210..18258 |
| `c605f77263b4ed0fe91e6d61e9c6d466ceb89acd6a469303fe259efc1754579f` | 31790..31813 |
| `b4056367bdf7f9d0e78799c920568178b9435b984b5776f05c65782a8d360e37` | scan.miz |
| `426ead882f8b55e250ea03401e88bd48d8ec04a17af547b13d25b2137c45b7d3` | singleton.miz |
| `516b877ee7b08d520e26e7e63c50786e67b4887133b735b09a7709be5f84b1fa` | [T5 fragment][proof] |
| `749c60555c0462ed3d9eb87ff93cc27ece66b22c27ec4e3f7f9bfdfb0be4ef1a` | scaled linked singleton |
| `f1655d696bc78b4e83c11c13b93a56baf92439bea2d580ce7b1d69b0165ac930` | cuts linked singleton |
| `bf967c065d6890a344a06a05e753d13354f4865b6d798eef86811cde0274cec7` | visible terms |
| `08da86333053736802c90659abcf698ade1bc16b468c3f45c1fa7454bfaf3106` | no-prior terms |

Linux x86-64, Rust/Cargo 1.99.1, Python 3.12.3, GDB 15.1, offline
Cargo cache. Set UPSTREAM to a separate Git repository containing #183.
From the Formal root, reuse only the build portions of the base scripts
and the unchanged probes. The first stdout line of the build gives W.
The [replay][replay] retains each input, stdout, stderr and exit status in
`$W/t5`. Run it once per fresh output directory. Shared launchers, loader,
fixture snapshot and processor can mask common errors. These checks have
no independent audit status.

```bash
set -eo pipefail
P=tests/parsing/subsettrans
{
  sed '/^# Restore the selected parsing/,$d' "$P/proof-checks.sh"
  echo 'suite=application.sh repo=$PWD'
  sed -n '41,82p' "$P/comparison/imports.sh"
  sed -n '13,76p' "$P/comparison/application.sh"
} | UPSTREAM="$UPSTREAM" CARGO_PROFILE_DEV_OPT_LEVEL=1 bash -s -- --pilot-functors | tee ../t5-build.log
W=$(head -1 ../t5-build.log)
sha256sum "$W"/{processor,probe}/Cargo.lock
python3 -B "$P/comparison/limits.py" "$W"
```

Processor and probe lock SHA-256, respectively,
`5dc4c5c8116a5b9124fbfe3b1020203e73b6c25d34c11a7c1ca003c1e1c768ab`
and `26a51169f2e8fd4580de19c9311386b12c358bc549afaa32c450b76c1e8ab5c9`.

No pin, TCB, axiom, inference rule, acceptance criterion, integrated
definition, launcher or regression expectation changes. No strict pilot
execution, independent R generation or integrated P ⇒ R check. Loops
0/3 and normal returns 0/2 carried forward. No M1c/G3 certification.
Both issues stay open.

[proof]: ../tests/parsing/subsettrans/comparison/limits.miz
[replay]: ../tests/parsing/subsettrans/comparison/limits.py
[site]: ../tests/parsing/subsettrans/terms.miz#L326-L335
[add]: ../formal/source/parsing.miz#L2015-L2027
[offsets]: ../tests/parsing/subsettrans/singleton.miz#L730-L1064
[succ]: ../formal/fol/syntax.miz#L206-L211
[three]: ../formal/fol/syntax.miz#L20-L22
[scale]: ../tests/parsing/subsettrans/scan.miz#L210-L216
[cuts]: ../tests/parsing/subsettrans/scan.miz#L285-L406
[scaled]: ../tests/parsing/subsettrans/scan.miz#L1083-L1135
[s7]: https://github.com/aabaa/mizar-evo/blob/ad8c8c64400e7cc35d5f7d944887be017bdfb403/doc/design/individual_assertion_verification.md
[walk]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4228-L4250
[order]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-kernel/src/checker.rs#L5332-L5357
[ghost]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L159-L195
[assert]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L643-L649
[by]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L471-L516
[enum]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md#L368-L378
