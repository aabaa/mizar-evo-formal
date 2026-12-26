# Nonleaf rebuilds with two rows

**The linked comparison proved three families of original
[fol_rebuild](binding.miz#L131-L139) conclusions.** The arbitrary list of
independently headed nullary applications remains open. This is an unsigned
author comparison for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39),
ASSURE-06/v1 and FOL-02/v1. All [19 typed targets](binding_lemmas.miz) remain
open. Independent parent audit is pending.

## What the witnesses cover

In trial 24, E is the empty graph, the root cutoff c is any natural, and
the output is the input t. No premise supplies a trace or a rebuild.
Here 0 denotes fol_zero, 1 denotes fol_one, and a row lists sort, cutoff,
input and output in [FolRewriteRowDef](binding.miz#L65-L76) order.

| Index and theorem | Row at 0 | Row at 1 |
| --- | --- | --- |
| [169 BindingUnaryRebuild](binding_children.miz#L419) | (1,d,x,x) | (1,c,t,t) |
| [177 BindingRepeatedApp](binding_children.miz#L831) | (0,c,x,x) | (0,c,App(h,A),App(h,A)) |
| [178 BindingRepeatedAtom](binding_children.miz#L974) | (0,c,x,x) | (1,c,Atom(h,A),Atom(h,A)) |

For 169 the [basic body](binding_children.miz#L220-L225) at formula sort
is FALSE or Atom(h,0). The [unary guard](binding_children.miz#L288-L293)
requires t = Not(x) and d = c, or t = All(x) or Ex(x) with
fol_successor(c,d). The theorem takes natural d explicitly. BridgeSuccessor
provides the successor for any natural c. The separate attempt to hide d
in one theorem failed at collection.

For 177 and 178, x = App(f,0) and h and f are independent sets.
[BindingRepeatedDef](binding_children.miz#L781-L785) requires an actual
sequence A of arbitrary natural length n with value x at **every** key.
The same earlier row justifies every [argument slot](binding_children.miz#L787-L829)
at the correct sort and cutoff. At n = 0 this row is valid and unused.
For positive n the witness retains all positions and their multiplicity
in A. It does not cover two different child values.

[BindingTwoPositions](binding_children.miz#L36) starts with the singleton
pair at 0 and uses PilotPush to adjoin the second pair at {0}. The proof
checks both reads and the length. Each root proof constructs this graph,
checks the child by [BindingBasicStep](binding_children.miz#L227), proves
the root rule using the earlier read, and exhausts the two keys.
[BindingExactRun](binding_children.miz#L381) supplies the empty finite domain
and packages the actual sequence, successor, all steps and final read.

Trial 24 contains **16 new proofs and ten private predicates** at 153–178.
The other results include [three-position graph existence](binding_children.miz#L99),
[the equation and four connective rules](binding_children.miz#L564),
[both operand steps and their prior reads](binding_children.miz#L650),
and [ordered two-slot argument transfer](binding_children.miz#L714).
These last rules take explicit data. No complete three-row rebuild is
claimed. Trial 02 separately checked retention, one extension given a
prefix and next value, and the zero stage (179–181). That separate
candidate is preserved with its package in the raw evidence.

## Exact linked assembly

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. See [language authority and
the predicate-parentheses exception](binding.md#authority-and-scope) at
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, A.9–A.14 and Chapters 9, 10,
12–14 and 16. Use the **assembled** accepted entries under
`fixed/bindingNUMBER/package/src/fol/` in the transferred bundle.
Its 33-file SOURCE-SHA256SUMS has SHA-256
`90e1b1dcc5928031fb345aef69a5d3c863a04f8b5170152eef80b2122f7efb72`.

| Source | SHA-256 |
| --- | --- |
| V · #231 trial 57 binding_results.miz | `a119810e5501a5ad51f6a68ba0fefb55414a3e76a0138101b820d94c8a2e78f7` |
| L · #249 trial 09 binding_finite_leaves.miz | `56caff6ac0fe72d6a367b4289d8e008de2da52a164b8caa771d7f6e326cb99b7` |
| P · #251 trial 09 binding_primitive_rebuild.miz | `896579dc3a1115f32423f09bda4ad6a0c9c60a36a2fd92e6c3edc87149aacdfe` |
| C · [new fragment](binding_children.miz) | `bbb26cc879ab11e3f2df855e17878243fc7e6df5d5f96ac608821bbc4e4a5130` |
| Original binding.miz | `1f3cd80cab0b77a08ae9ac21ca41371d7a444fe282d21de14530331cf31ee895` |
| Original binding_lemmas.miz | `4ded4f1b4cdc007802f6b321bb76cb18653456108cfe841be9aba915c5f7998d` |
| Trial 24 entry | `a8d96423db25f9f6871372f75c23e1e7f29bbc957c2e9888c1412e31b1810dee` |
| Trial 24 stdout | `d797237f428cd53aa8a8926ab1a6eb4c3ce816dce9f599685800ea71fc0847e8` |

Use P's Cargo.toml, Cargo.lock, empty src/lib.rs and complete src modules
fol/{syntax,binding} and foundation/{integers,collections}. The latter
four match Formal byte for byte. The eighth file is the single entry
`src/fol/binding_children.miz`. Concatenate the following one-based inclusive
ranges with line endings retained and **one extra LF** between ranges.

```text
C 1–6
V 11–15, 93–97, 3140–3192
L 269–706, 1263–1302
P 334–447, 455–557, 679–702
C 8–1115
```

V supplies the membership helpers and PlanFiniteEmpty. L supplies successor,
sequence insertion and the empty sequence. P supplies the singleton graph
and listing, the formula alternatives and BindingPrimitiveArgs. The finite
variable shift theorem is unnecessary for E empty. No failed proof or open
statement enters the dependency chain. The fragment requires this assembly.

## Comparison and limits

The author ran `python3 ../evidence/run.py 24-repeated-atom` from the checkout.
Use the prebuilt [comparison processor](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
at `6a41df21970ca98c7549e5c134069dd03f91e567`, imported SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
With IMPORTED pointing to that file and CARGO_BIN to the directory of the
installed Cargo, the equivalent invocation from the package directory was

```sh
env -i HOME="$HOME" PATH="$CARGO_BIN:/usr/bin:/bin" LC_ALL=C TZ=UTC \
  CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  taskset --cpu-list 6 prlimit --cpu=60:60 -- timeout --signal=KILL 60s \
  "$IMPORTED" fol.binding_children indexed </dev/null
```

Trial 24 ran 2026-12-26 12:25:51.407161–12:25:52.968811 UTC,
1.562 s wall, 1.561 s CPU. Loaded, collected 179, Kernel schema 1,
zero registration views, exit 0, empty stderr. The raw author directories
hold each distinct candidate, package, span hashes, original hashes,
invocation, timings, exit, streams and stage result. The 11 passing entries
overlap. No standalone or official-pin acceptance, reusable receipt,
formation, signature validity, uniqueness, pilot execution, R generation
or P ⇒ R validation follows. No build or change to the originals, pins,
upstream, Kernel, TCB, axioms or HOLD.

| Trials | Observations |
| --- | --- |
| 01, 02 | The transferred PATH lacked the installed Cargo location. Launch 01 returned OS error 2 before loading. With the installed path, the expanded prefix passed at 182. |
| 03–04 | Listing induction stopped at collection, including after separating the input value and prefix witnesses. No arbitrary finite listing existence. |
| 05–07 | Graph existence unproved at 157. Naming the two existential predicates and separating projections passed at 159. Basic steps passed at 164. |
| 08–09 | Inline quantified guard stopped at collection. Naming the exact trace conjunct passed at 169. |
| 10–12 | General supplied-row lemmas stopped at collection with both length arguments. Direct unary construction passed at 170. |
| 13–17 | Internal choice of body depth stopped at collection twice. Binary rule, operand steps and two-slot transfer passed at 172, 174 and 175. |
| 18–21 | Combined parent rule and separate binary reconstruction each stopped at collection twice. |
| 22–24 | Repeated arguments, App and Atom passed at 177, 178 and 179. |
| 25–26 | Arbitrary ordering of two possible children remained unproved at 181, including after isolating the per-key implication. |
| 27–29 | Three invalid changes to 24 collected 179 each and were unproved. They request term sort for a unary formula, change the App output head to f (choose h distinct from f), or allow Free(f) as the repeated Atom argument with E empty (take a nonempty list). |

Collection stops reported `subset.source.unsupported_or_inconsistent`
before a Kernel result. Unproved entries reported `kernel.theorem.unproved`.
Both exited 1 without a failing line. The control explanations are mathematical
examples. The diagnostics supply no countermodels.
