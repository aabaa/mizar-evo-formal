# Boolean coordinates from one supplied valuation

Unsigned author comparison for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39),
ASSURE-06/v1 and FullTruthTableTseitin/v1. The linked comparison checked
[SatCoordinateExistsUnique](coordinate.miz#L516-L597) at index 122.
This is a new prerequisite for the [encoding argument](../proof-plan-evidence.md#same-assignment-model-construction).
All five [original helper statements](encoding_lemmas.miz) remain open.

## Statement and argument

Take [rup_valuation(V,g)](rup.miz#L130-L135), a length-r sequence X and
the [ID condition](coordinate.miz#L320-L324) from
[PlanSatExclusionTruth](encoding_lemmas.miz#L93-L99). Every X read
must return an element of V. These are the only premises. There exists
a finite graph b on exactly r satisfying [sat_bits(b,r)](encoding.miz#L173-L177)
and, for **all** sets i and s,

    b[i] = s   iff   some v satisfies X[i] = v and g[v] = s.

Each read abbreviates [fol_value](syntax.miz#L213-L244). Those two input
reads also imply i ∈ r, s ∈ fol_two and b[i] = s. Any two solutions
agree. The [uniqueness relation](coordinate.miz#L412-L417) requires just
sat_bits and the displayed equivalence. It imposes no particular
constructor or separate finiteness premise on either solution.

| Index in 14-coordinate | Checked step |
| --- | --- |
| 109–110 | [Separate pairs](coordinate.miz#L3-L68) in r × fol_two using both reads with the same intermediate ID. The grid excludes junk objects. |
| 112–114 | [Recover the bounds](coordinate.miz#L70-L206) from lookup on X and the Boolean clause of the supplied valuation. The bounds discard no composite read. |
| 116, 118 | [Transfer totality and functionality](coordinate.miz#L208-L410) from g at the ID obtained from X at each index. This constructs a graph and establishes the original sat_bits predicate. |
| 120 | [Transfer reads between arbitrary solutions](coordinate.miz#L419-L466) and use PlanGraphEquality on their common domain. |
| 121–122 | [Enumerate the graph and take the witness](coordinate.miz#L468-L597). EcSequenceMeasure supplies fol_finite by listing complete pairs, including keys. |

For example, X = [2,1,2] with g[1] = 0 and g[2] = 1 gives [1,0,1].
The graph has three rows even though it has two different payloads.
For r = 0 the grid is empty and no read is possible. These examples
illustrate the proof by hand. No semantic execution was attempted.

## Linked check

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`.
The [specification pin](../../docs/upstream-spec.md) stays at
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, including
[Chapter 10](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md)
and [Chapter 16](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md).
Predicate parentheses remain pending at the pin. The prebuilt imported probe
uses [comparison #254](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
and a fixture snapshot. Shared tool and fixture errors remain possible.
No standalone, full encoding module or pin check is claimed.

The six new private definitions and ten proofs form a same-entry suffix.
No original definition changed. Use the archived vocab07 Cargo fixture,
empty src/lib.rs, [syntax.miz](syntax.miz) lines 1–351 and full
[rup.miz](rup.miz) in src/fol. For src/fol/encoding.miz use
`import .syntax;` followed by original lines 173–177, a blank line and
189–196. For src/fol/coordinate.miz use `import .syntax, .rup, .encoding;`
and these ranges in order, with one blank line between parts. Keep
inclusive line numbers and LF endings.

```text
formal/foundation/collection_lemmas.miz   115–188
U                                        83–235
T                                        9–14, 73–78
formal/foundation/collections.miz         68–76
checker/rup_sequence.miz                  141–144, 190–194
checker/rup_transition.miz                1237–1241, 3645–3655, 4231–4235,
                                          6958–6962, 10887–11323, 11423–11457
formal/fol/coordinate.miz                 entire fragment
```

U is the [#249](https://github.com/aabaa/mizar-evo-formal/commit/7e261c868c8d7501f79feb2836524b6be96f53e4)
09-domain assembled entry. Lines 84–235 match graph_extensional.miz
5–156 at `174681a95c4a8c6a2addc5b17bf1200db8bcd3b7`. T is validation_pack.miz
at `a076136bce17c1c37d53f2cea4cd26eb7ec1eef3`. Only the grid and shape
definitions are reused from T. TvPackGraph pairs reads at a common key,
whereas X and g compose at the value of the first read. All dependencies
are checked in the package. No open theorem is included.

From the checkout the author ran
`python3 -B ../evidence/research/run.py 14-coordinate`. The saved package
command with IMPORTED set to the recorded prebuilt path was

```sh
/usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" fol.coordinate indexed </dev/null
```

Offline, one worker, 2026-12-26 17:47:25.252213–17:47:26.750554 UTC.
Exit 0, 123 items, Kernel schema 1, step traces for the ten new proofs,
zero registration views, empty stderr. The research archive retains
originals, all packages, byte maps, drivers, argv, environment, UTC,
exits, raw streams and hashes.

| Bytes | SHA-256 |
| --- | --- |
| imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| U | `56caff6ac0fe72d6a367b4289d8e008de2da52a164b8caa771d7f6e326cb99b7` |
| T | `890900ddc7503663a5d3324e230644e915e65497044661daa4d446340a89a688` |
| Fragment | `dd6d5f7590b6233c45ff1de7814de12d11dcf9e270423d44151dc4bf3b98776a` |
| Entry | `2bc3ea2b10d24f9c24f2ed83cab75ae532a817d365c5da228e1bfdcbeb800eca` |
| stdout | `60e6ee5db156bdaaea88baba30ebbda42e13a140709ba560b2ba15f79d530b8d` |

## Stops and invalid controls

Of 18 distinct comparisons, 02, 05, 06, 08, 10, 11, 13 and 14 passed.
Only 14 counts. The probe did not identify failing proof lines.

* 01 and 09 stopped at `subset.source.unsupported_or_inconsistent`.
  02 supplied an explicit insertion witness and separated the object
  quantifier. 10 named the exact quantified ID condition with SatIdsDef.
* 03 and its bounds-only cut 04 reached `kernel.theorem.unproved`.
  05 separated the graph and bit projections and named their conjunction.
  07 stopped at the same diagnostic on the slot proof. 08 separated the
  two read equivalences and the domain facts.
* 12 stopped in the Kernel on a separate listing construction. It was
  discarded. 13 used the existing [EcSequenceMeasure](../../checker/rup_transition.miz#L11423-L11457)
  and its actual dependencies instead.

All four mutations of 14 collected 123 items and exited 1 with
`kernel.theorem.unproved`. The counterexamples below are by hand.

| Trial | Invalid change and counterexample |
| --- | --- |
| 15 | Allow ID zero outside V. With V and g empty and X = [0], no bit exists at index zero. |
| 16 | Require only sat_bits of the second solution. With X = [1] and g[1] = 0, [1] differs from the actual [0]. |
| 17 | Read g at i instead of v. For V = {1}, X = [1] and g[1] = 0, there is no g[0]. |
| 18 | Require v ∈ r. The same example has v = r = 1. |

## Remaining work

The offline review used the saved #39 criteria, #37 plan and order 95
report at `c1106ae1c62ebfa61307bccba0b1123d1991b570`. No earlier input was
replayed. Overlap with unpublished order 40 work remains unverified.
This result neither constructs g from a model nor establishes a gate
equation, clause truth, block enumeration or encoding soundness.

**Next independent hypothesis, untested.** Derive the ID condition itself
from [sat_coordinates, sat_maps](encoding.miz#L113-L151) and the exact V
interval in [sat_encoding](encoding.miz#L216-L226). Split index zero from
successor indices. For a nonzero index recover its predecessor in the
child domain, use child totality and successor uniqueness, then identify
the ID by functionality of X. Both atom and auxiliary IDs must lie in V.
This would connect the construction to the original coordinate witness.

No build, solver, pilot execution, R generation, P ⇒ R validation, pin,
acceptance or qualification change. Independent audit and owner review
remain pending. HOLD remains unchanged.
