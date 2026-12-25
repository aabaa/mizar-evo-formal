# #39 P0: removing one enumerated member

Unsigned author evidence for [Formal #39][issue], using the candidate in
[comment 8031878776][candidate] as supplied in the task. Reuse
[audit evidence #63][audit]; this is neither an audit receipt nor issue
completion. The checked-in [#39 handoff](../assure06.md) supplies the #37
dependency and #38 representation boundary. No network access was used to
refresh issue state. Work started clean on branch
`dot/f39-enumeration-drop-one-20261225` at Formal main
`94a252c69d40df8a67623819ed0169b890e5fdd4`.

**Result:** one new linked comparison proof, `PlanEnumerationDropCarrier`.
The unique-position proof is unproved on the comparator. The substantial
last-position and repair correctness bodies, last-value exclusion, and
zero-predecessor body are explicit **open drafts**. The full
`PlanEnumerationDropOne` remains an open obligation. No #39 completion,
official-pin proof, or whole-file acceptance is claimed.

The only added definition is private `DropMembersDef`, bounded separation
of A by x <> y at **object** arguments. Existing `LibEnumeratesDef`,
`FolSuccessorDef`, and all shared files are unchanged. The new source is
[enumeration_drop_one.miz](enumeration_drop_one.miz), SHA-256
`3fc62ede787a98dc42a7cd0f36a532a23629abdca08019244768a06d39bb0292`.

## Mathematical argument and explicit remainder

Use exactly [LibEnumeratesDef](collections.miz) and
[FolSuccessorDef](../fol/syntax.miz). Neither `LibReplaceDef` nor
`LibDifferenceDef` asserts the set existence needed here. No finiteness
closure is assumed or used.

1. Separate B = {x in A | x <> y}. Its membership equivalence quantifies
   over objects. Every object member of B is in A, so `FolSetMembersDef`
   supplies an equal set witness. Thus B retains the required set-member
   guard. This is the checked carrier theorem; its definition's existence
   and uniqueness are included in the comparator's definition sequence.
2. Reverse range correspondence supplies i in n with E(i) = y; enumeration
   injectivity makes i unique. Successor membership puts m in n and gives
   k in n iff k in m or k = m. Naturalness of n applied to m gives
   m not in m. Totality of E at m supplies z = E(m). If k in m and E(k) = z,
   enumeration injectivity would give k = m, a contradiction.
3. On paper, separate P inside E by retaining exactly rows with key in m.
   All members of P have the required set coordinates. Pair injectivity
   gives, for each k in m, P(k,x) iff E(k,x). Totality and functionality
   follow from E at that key, so P is a sequence of length m. This is the
   existing prefix construction, not a new assumed sequence witness.
4. If i = m, take F = P. A retained row cannot have value y by enumeration
   injectivity. Conversely, x in A and x <> y has an old position k; k = m
   would force x = y by functionality, so k in m and the row is retained.
   P inherits injectivity. `PlanEnumerationDropLast` gives the complete
   source argument **conditional on an actual P with this prefix law**.
5. If i <> m, successor membership gives i in m. Set
   Q = {p in P | p <> fol_pair(i,y)} by separation, then
   F = Q union {fol_pair(i,z)} by pairing and union. These are set
   constructions, not applications of a relational existence assertion.
   Every old row at i is precisely the deleted pair, by functionality;
   no row at another key is that pair, by pair injectivity. The inserted
   pair cannot alias a different key. Thus F has exactly one value at i,
   namely z, and the old unique value at every other retained key. Every
   object member of F is one of these pairs. This proves graph shape,
   totality and row uniqueness, and hence `fol_sequence(F,m)`.
6. The exact repaired row law is
   F(k,x) iff (k=i and x=z) or (k<>i and E(k,x)), for k in m.
   Forward range follows from the old range and uniqueness of y's
   position; z <> y follows from i <> m and enumeration injectivity.
   For reverse range, x=z is now at i; otherwise an old position of
   x<>y is neither i nor m, so its row survives. A collision involving
   the repaired row contradicts z's exclusion from the prefix image;
   a collision between unchanged rows contradicts E's injectivity.
   `PlanEnumerationDropRepair` supplies a complete source proof body
   conditional on the actual sequence F and this exact row law.
7. If m=0, n has only key 0; therefore i=m and A has only member y.
   The guard on A extends this claim from sets to objects. B=F=0 works.
   `PlanEnumerationDropZero` spells out these empty witnesses without
   citing any other open result. No replacement at an empty domain occurs.

Steps 2–7 are mathematical derivations and unverified source drafts,
not mechanically proved results. Remaining source work is to construct
P, Q, F, establish their object shape and exact row law, and compose the
branches into the unchanged full target. No open theorem is cited as a fact.
The reviewed `PlanSequencePrefix` and `PlanPairInjective` bodies remain in
the shared collection file. They are not imported here: its open suffix
is a known intake boundary, and cross-module theorem citations on this
comparator have the [recorded restriction](../../tests/parsing/subsettrans/offsets.md#reproduction-and-scope).
No known import failure was rerun.

The language authority remains [pin 22d63fd0][spec]: Chapter 10 §10.3.2
requires existence and uniqueness for `means`; Chapter 13 §§13.4 and
13.8.6 governs bounded set formation; Chapter 16 governs theorem proofs.
The source uses the repository's existing predicate-parentheses convention;
this comparator observation does not resolve its official-pin compatibility.

## Exact targeted checks

Only the authorized prebuilt `imported` probe was executed, at comparator
`6a41df21970ca98c7549e5c134069dd03f91e567`, executable SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
The probe loads the module graph, collects the definition sequence, checks
it in the native Kernel, then applies the release registration policy.
Its snapshot identifier is a fixture identity, not an authenticated build
snapshot. The exact probe source, manifest, lock and original historical
build records are retained with each case. No verifier was rebuilt or changed.

The [capture script][capture] was invoked once per case in this order:

```sh
python3 tests/capabilities/enumeration-drop-one/check.py positive
python3 tests/capabilities/enumeration-drop-one/check.py carrier-position
python3 tests/capabilities/enumeration-drop-one/check.py carrier
python3 tests/capabilities/enumeration-drop-one/check.py wrong-carrier
```

Each invocation ran this exact command from its retained `CASE/package`
directory (the absolute cwd is in that case's `invocation.json`):

```sh
timeout --signal=TERM --kill-after=5s 60s /data/project/worktrees/mizar/dot-f39-imported-6a41df21.FsNuKcm9/target/debug/imported foundation.enumeration_drop_one indexed
```

| Case | UTC start → end, 2026-12-25 | Probe exit / result |
| --- | --- | --- |
| [positive][positive] | 14:26:25.879568 → 14:26:26.482633 | 1; loaded; `subset.source.unsupported_or_inconsistent`, no collection count |
| [carrier-position][position] | 14:27:00.770502 → 14:27:01.376212 | 1; 94 items collected; `kernel.theorem.unproved` |
| [carrier][carrier] | 14:27:28.374430 → 14:27:29.089320 | 0; 93 items; Kernel schema 1; release registration views 0 |
| [wrong-carrier][negative] | 14:28:00.620472 → 14:28:01.226851 | 1; 93 items collected; `kernel.theorem.unproved` |

`positive` contains the original four-body candidate, cut before the full
open target. `carrier-position` further cuts before last-value exclusion;
`carrier` cuts before the unique-position theorem. These are distinct new
inputs, not replays of historical controls. The final case changes only
`take drop_members(A,y)` to `take A` in the carrier prefix. Independently,
A={y} shows why that proposed witness is invalid. The original theorem
remains true; the negative control rejects this particular proof.

The 93-item success includes DropMembersDef at index 91 and the carrier
proof at index 92. The 94-item failure adds only the unique-position
theorem (plus comments): this localizes the smallest observed mathematical
blocker to its direct `by LibEnumeratesDef` proof. It does not establish
that the theorem is false or diagnose a particular inference deficiency.
No correction loop followed. The larger intake failure was not fully
localized. The final repair and zero drafts were authored after checking;
they were not submitted to the comparator. All unaccepted bodies now carry
`open`; the checked carrier declaration and proof bytes are unchanged.

Exact entry source SHA-256 values:

| Case | SHA-256 |
| --- | --- |
| positive | `dc539acb4538e11f6c783ded5ebdcedf6439ae3f5b357aa4f614f8a963c8c0fe` |
| carrier-position | `df5a92e5dca88d571c6707e89ea1f976092f3648b9397c5677d5aef8b28c0448` |
| carrier | `090bf1d88a95bdf2a3fec0c59911a5feebaccba6605ce3b9f5271ffe24413c92` |
| wrong-carrier | `297f0cc39a4e565565ed84924438f5d37ae5fd9affc77fca3093eb6e117f6bd1` |

Every case retains exact package files, `authored.miz`, `inputs.sha256`,
unaltered `stdout.txt` and `stderr.txt`, `invocation.json` (argv, cwd,
start/end, exit and resource observations), and `outputs.sha256`.
The frozen authored source hash is
`7ee127895a42a901c235a5b166cd10ce84c9161e375677c21bf2adfd07d2169c`.
For an independently authorized future audit, the capture script can use
a new output directory as its second argument; it recreates these frozen
inputs and refuses to overwrite existing captures. It does not operate on
the later draft source. The existing [comparison recipe][recipe] documents
the probe's Cargo layout and build dependencies; rebuilding is outside
this task. The capture script's successful exit means capture completed;
the verifier's actual exit is the recorded `exit_code` above.

Final integrity checks passed for all 76 retained input/output checksums,
the exact dependency copies, unchanged checked carrier prefix, and the
single-witness negative mutation. The capture script parses as Python;
new-text whitespace checks pass. No existing tracked file changed.

The four bounded invocations together used about 2.53 seconds elapsed and
2.55 seconds child CPU, with maximum reported RSS 43,260 KiB. Child usage
includes the small identity-reading subprocess. Energy was not measured.
No new toolchain, network, real job, runtime pilot, or configuration change
was used. Checks at the official pin `22d63fd0673b9b00e589ef4c363f67ca350277ec`
were not repeated: [its established blocker](../assure06.md) remains.
No flattened local check, reusable theorem artifact, faithful parsing
claim, independent R generation, or P ⇒ R validation follows. #188's
signature wait, HOLD/NO-RETEST, TCB, axioms and all pins remain untouched.
Changes are left uncommitted for parent review and Draft PR handling;
no push, merge, upstream report or external message was made.

[issue]: https://github.com/aabaa/mizar-evo-formal/issues/39
[candidate]: https://github.com/aabaa/mizar-evo-formal/issues/39#issuecomment-8031878776
[audit]: https://github.com/aabaa/mizar-evo-formal/issues/63
[spec]: https://github.com/aabaa/mizar-evo/tree/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en
[capture]: ../../tests/capabilities/enumeration-drop-one/check.py
[positive]: ../../tests/capabilities/enumeration-drop-one/positive/invocation.json
[position]: ../../tests/capabilities/enumeration-drop-one/carrier-position/invocation.json
[carrier]: ../../tests/capabilities/enumeration-drop-one/carrier/stdout.txt
[negative]: ../../tests/capabilities/enumeration-drop-one/wrong-carrier/invocation.json
[recipe]: ../../tests/parsing/subsettrans/comparison/imports.sh
