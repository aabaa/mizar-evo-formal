# Finite assignments and environment existence

Unsigned [#39](https://github.com/aabaa/mizar-evo-formal/issues/39) author
comparison following [#229](https://github.com/aabaa/mizar-evo-formal/pull/229)
and [#230](https://github.com/aabaa/mizar-evo-formal/pull/230).
FOL-03/v1 over FOL-01/v1 and LIB-01/v1. Formal base
`94a252c69d40df8a67623819ed0169b890e5fdd4`. The [language references](semantics.md#authority-and-assumptions)
at pin `22d63fd0673b9b00e589ef4c363f67ca350277ec` retain the pending
predicate-parentheses extension.

**Every finite natural context and natural depth admit an environment
over any nonempty set domain with set members.** The linked comparison
checks 26 new theorem rows and eight private definitions in the assembled
entry. No evaluation table, enumeration of D, function space or choice
of a semantic history is assumed. D may be infinite.

## Results and reasoning

| Final index | Checked conclusion |
| --- | --- |
| [172](model_assignment_extension.miz#L376-L419) | Given an assignment g on G, natural a outside G and v in D, exactly one assignment on G with a adjoined stores v at a and preserves every old reading. |
| [173–174](model_assignment_extension.miz#L421-L487) | For any D, the two empty graphs give the empty-context, depth-zero environment. Every graph with empty domain equals the empty set. |
| [191](model_assignment_extension.miz#L1170-L1204) | An assignment exists from the two [domain guards](semantics.miz#L42-L46) and `fol_context(G)` alone. |
| [197](model_assignment_extension.miz#L1384-L1448) | Adding `fol_natural(d)` supplies both graphs of [fol_environment](semantics.miz#L54-L65). |
| [198](model_assignment_extension.miz#L1450-L1521) | At any given environment, fresh extension has a unique output assignment with the same stack and all the required readings. |

[The write](model_assignment_extension.miz#L23-L216) uses
`lib_write(g,G,a,v)` on `lib_adjoin(G,a)`. The full Put proof is present
at 134. Its concrete witness theorem **PlanPutWrite** at 133 supplies
these exact terms. The all-object domain law and PlanPutDomainFinite
(129, using PlanFiniteAdjoin at 118) establish finiteness. Every name
is old or equals a. Functionality identifies a read at a with v.
PlanPutRetained at 130 transports every other read through g, so all
values are in D. This also handles repeated names during enumeration.

[Freshness and uniqueness](model_assignment_extension.miz#L218-L419)
use the forward direction of preservation on G. A competing assignment
need satisfy only the stated readings. Each row of the concrete write
transfers to it, either at a or via an old row. PlanGraphEquality at 95
then identifies the graphs. There is no Put premise on the competitor.

[The finite construction](model_assignment_extension.miz#L488-L951)
keeps a single listing R from [FolFiniteDef](syntax.miz#L237-L250).
At cut j the witness is the exact image of positions in j together with
an assignment on that image. At zero use the empty graph. At a successor
the name at j belongs to G and is natural. Adjoining it gives exactly
the next image, even if the name appeared earlier. Write a domain
element at that name. Separate just the missing **lengths** inside the
successor of the listing length. BridgeInduction at 164 excludes any
failure by descent. At the endpoint [both images have set members](model_assignment_extension.miz#L953-L1128),
so equality on set elements gives equality on all objects. The original
context thus has an assignment. [Domain inhabitation](model_assignment_extension.miz#L1130-L1168)
follows by extensionality against the empty set.

[Depth induction](model_assignment_extension.miz#L1206-L1320) uses
the successor domain law to adjoin j to j. Hence any natural d is a
context. A second assignment on d satisfies the exact [tuple clauses](semantics.miz#L8-L13).
The [combination](model_assignment_extension.miz#L1322-L1382) places no
agreement condition on equal free and bound indices.

## Reproduction

Comparison [6a41df21970ca98c7549e5c134069dd03f91e567](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567).
Prebuilt imported probe SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
Use the archived 22-stack edition 2026 package. Complete imports are
`fol.syntax`, `foundation.integers` and `foundation.collections` at the
Formal base. Assemble `src/foundation/model_assignment_extension.miz`
from these inclusive lines in order with one blank line between slices.
The evidence bundle includes the prior source bytes, reports and raw
dependency captures. The [new source](model_assignment_extension.miz)
is a same-entry suffix.

| Source | Source lines | Entry lines |
| --- | --- | --- |
| Put 08-full, map_put_full.miz including finite adjoin 02 verbatim at 1–1141 | 1–1855 | 1–1855 |
| semantics.miz | 8–13, 54–65 | 1857–1862, 1864–1875 |
| Natural addition 38-both, natural_addition_bridge.miz | 1203–1224, 631–1167, 1185–1200, 1529–1648 | 1877–1898, 1900–2436, 2438–2453, 2455–2574 |
| model_assignment_extension.miz | 1–1521 | 2576–4096 |

Entry SHA-256 `39862c7413a7b0905bd05eaaf9954419593c6e361742701dfa279bf4d7c959df`.
From the package root, with PROBE denoting the binary above, offline,
one worker, GPU visibility disabled and stdin from /dev/null, the command was

```sh
/usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$PROBE" foundation.model_assignment_extension indexed
```

22-stack ran 2026-12-26 07:25:45.030113–07:25:48.814100 UTC.
Loaded, collected 199, Kernel schema 1, release registration views 0,
empty stderr, exit 0. The author bundle has before/after package hashes,
exact argv, environment, UTC intervals, raw streams and indexed steps.
No local-only, standalone suffix, full typed import or official-pin run.

## Controls and remaining gap

The 29 distinct entries include 17 passes and five development failures.
01 stopped at intake before the explicit natural-name witness in 02.
03 and 14 reached `kernel.theorem.unproved`. Projecting the input facts
in 04 and isolating the occurrence before image membership in 15 passed.
Controls 23–29 each collected 199 and exited 1 at
`kernel.theorem.unproved` before release. They allowed a collision,
an outside value, a nonnatural name, loss of the new image member, an
empty domain or a nonnatural depth, or swapped the new key and value.
The diagnostic does not identify a failing leaf.

**Collection remains open.** The separate singleton-family attempt 09
stopped at intake. Its sole correction 10 used the exact #229 ModelKeyDef
to group the existential. It collected 152 and exited 1 at
`kernel.theorem.unproved`. Neither candidate is included in 22.
The general missing conclusion is a set E satisfying, for every object z,

```text
z in E iff ex g, b being set st
  z = fol_pair(g, b) & fol_environment(D, G, d, g, b)
```

The induction above produces individual graphs. Collecting all such
graphs still needs an independent set bound or function-space construction.
The [description rule](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L5994-L6047)
has no generic power-set case. Projecting a supplied term table would
assume the coverage needed for its construction. No replay of the
#230 failures or known typed collector failure. No [original target](semantics_lemmas.miz)
closed here. ModelTraceExists still requires the tables and trace induction.
ModelValueExistsUnique also needs agreement across witnesses. No pilot
execution, R generation, P ⇒ R validation, reusable receipt, pin, product,
Kernel, TCB, axiom or HOLD change. Independent parent audit pending.
