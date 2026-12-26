# Substitution outside the domain · Formal #39 E

**The linked comparison proved six auxiliary theorems** in trial
11-empty-map. [BindingSubstVariable](binding_subst_leaves.miz#L230-L266)
and [BindingSubstUnary](binding_subst_leaves.miz#L269-L307) construct the
leaf graph and the actual term reconstruction for two families. All
[19 typed statements](binding_lemmas.miz) remain open, including
[BindingSubstEmpty and BindingSubstIrrelevant](binding_lemmas.miz#L62-L71).
This is an unsigned [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)
author comparison for ASSURE-06/v1 and FOL-02/v1.

## The checked component

Take arbitrary sets A and h and natural numbers c and k. Let t be
Bound(k), even if k belongs to A, or Free(k) with k outside A.
For p equal to t or App(h,[t]), the output is p. Here [t] is the
singleton sequence with value t at zero. Neither result takes an image,
graph, argument rewrite or trace as a premise.

* [153–154](binding_subst_leaves.miz#L26-L150) use k for the variable
  and the unchanged branch. The actual E is the singleton with row
  ((c,t),t). BindingLeafGraph (140) gives its finite exact domain,
  the read and both coordinates of any paired key, including the local
  depth. Every object in E has the prescribed nested pair shape.
* [156–157](binding_subst_leaves.miz#L160-L266) construct the one-row
  sequence with judgement (term,c,t,t). The row reads E. Its only index
  is zero, which is also the final index in [FolRebuildDef](binding.miz#L131-L139).
* [158](binding_subst_leaves.miz#L268-L307) uses the same explicit E
  with BindingUnaryRebuild (150). The second row uses the first at the
  sole argument slot, preserving the head, term sort and cutoff.
* [159](binding_subst_leaves.miz#L309-L364) establishes the empty context,
  exact empty graph, absence of any read and coverage for H = G in
  [FolSubstitutionDef](binding.miz#L166-L176). The substitution map R can
  be empty while the reconstruction graph E must store a variable.

Three private predicates name the [leaf and graph conditions](binding_subst_leaves.miz#L8-L24)
and the [existential witness](binding_subst_leaves.miz#L152-L158).
The first factors out the common equality y = x and natural local depth
from the free miss and bound branches of [FolSubstLeafDef](binding.miz#L178-L188).
Its free alternative requires absence from A, never a failed lookup in R.
At c = 0 the witness supplies [lines 196–200](binding.miz#L190-L201)
with this stronger condition on every read. The correspondence to the
typed definition is by inspection. R, S, H and d do not occur in either
selected branch. No replacement can be captured in these cases. A mapped
free ID would still require a real R image and its typed root shift by the
local depth, inserted once.

In particular, setting A and c to zero makes the free miss automatic.
That specialization is informal. The single combined corollary stopped
at intake. For general irrelevance, deriving the miss from nonoccurrence
in the parent remains open here. Public substitution still requires
the full admissibility contract and input and output formation, including
scope, signature and arity. The [#294](https://github.com/aabaa/mizar-evo-formal/pull/294)
report records the nontrivial signature guard at the proof collector.
No typed retry, general existence, uniqueness, FV or composition claim.

[#256](https://github.com/aabaa/mizar-evo-formal/pull/256) used empty E
with nonvariable children. [#239](https://github.com/aabaa/mizar-evo-formal/pull/239)
treated zero shift and [#243](https://github.com/aabaa/mizar-evo-formal/pull/243)
compared supplied mapped images. Only the generic construction from
#294 and its providers enters here. The shift operation is absent from
the new proof. No previous entry was rerun or counted.

## Exact linked input

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [language authority and
predicate-parentheses exception](binding.md#authority-and-scope) at
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, A.9–A.14 and Chapters
9, 10, 12–14 and 16, remain unchanged. The prebuilt imported comparator
uses [processor #254](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202).
The binary, fixture snapshot and built-in basis are shared trust dependencies.

| SHA-256 | Digest |
| --- | --- |
| imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| U, #294 trial 13-existence entry | `20e336b0b5d1eb945d09d53e55fc8e10f1ce24dfbedf51ae5ce134af8802221a` |
| F, [new fragment](binding_subst_leaves.miz) | `c577b82c5eedd103ab6fbcdb963d3af4c54c9b7c5f83537e6cbdb844b59543a1` |
| Trial 11 entry | `b0df2c58b317bc55ea811fe5be6fcc9a84ec22ce8996513dd14e4b9631ff7ec2` |
| Trial 11 stdout | `1ad9eac75395ac9e7c9912bc21f3411c8bbbdd3edaea57648b81005bee613303` |

Use the supplied prior/author/13-existence/package with Cargo.toml,
Cargo.lock, empty src/lib.rs and the complete original fol/{binding,syntax}
and foundation/{collections,integers} modules. Each original matched the
fixed Git blob. The open binding_lemmas.miz was checked as a reference only.
Replace U (src/fol/binding_unary_shift.miz) with src/fol/binding_subst_leaves.miz
assembled from these inclusive lines with endings retained and one extra
LF between ranges. The fragment requires these same-entry dependencies.

```text
F 1–6
U 8–45, 75–516, 1073–1112, 1636–1640, 1834–2021, 2033–2413
F 8–364
```

Author command `python3 ../evidence/science/run.py 11-empty-map` from
the checkout. With IMPORTED pointing to the fixed binary, the command
from the assembled package was equivalent to

```sh
env -i HOME=/home/nakasho PATH=/home/nakasho/.cargo/bin:/usr/bin:/bin \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /usr/bin/taskset --cpu-list 7 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" fol.binding_subst_leaves indexed </dev/null
```

Trial 11 ran 2026-12-26 20:53:16.176591–20:53:17.792147 UTC, 1.615 s
wall and 1.614 s CPU. Loaded, collected 160, Kernel schema 1, zero
registration views, exit 0, empty stderr. The first 151 items are
dependencies. The author checked the 16 distinct entries, byte spans,
hashes and indexed proof steps with `python3 ../evidence/science/verify.py`.
The sibling science directory holds attempts.tsv, theorems.tsv, prior
inputs, control diffs and each package, candidate, driver, invocation,
UTC times, status and both raw streams under author/.

## Failed inputs and limits

Passes 02, 03, 05, 08 and 11 overlap. Only 11 counts. All other entries
exited 1 without a failing line. Trials 12–13 stopped after load at
`subset.source.unsupported_or_inconsistent`. All other failures reached
`kernel.theorem.unproved`. No failed batch gives proof credit.

| Trials | Observation |
| --- | --- |
| 01–05 | Separate existential alternatives failed in 01. A common serial passed in 02 and the singleton in 03. The inline variable derivation failed in 04. Separating the one-row trace passed in 05. |
| 06–07 | Arbitrary repeated slots with App and Atom stopped, including after splitting the formula alternatives. |
| 09–10 | Deriving the free miss by a one-edge occurrence path stopped, including after separating the path and child rule. |
| 12–13 | Combining the two root instances for empty A stopped with both a hidden and an explicit serial. |
| 14–16 | Three controls each collected 160. Removing the miss guard admits Free(0) with A = {0}. Changing the unary conclusion to formula sort requests an App formula. Storing the key at zero fails the required read at c = 1. These are informal counterexamples. |

No standalone or official-pin check, build, reusable proof artifact,
semantic or pilot execution, R generation, P ⇒ R validation, Stage 2 or
qualification. No original definition, statement, upstream, pin, Kernel,
TCB, axiom or HOLD change. Independent root audit remains pending.
