# Bounding strict updates in a constructed registration history

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · job 210 · ASSURE-06/v1 · SRC-03/v1 · LIB-01/v1 · FOL-01/v1 · unsigned author comparison

**[RegHistoryLength](registration_upper_bound.miz) proves k ∈ n or k = n**
for every bounded history of depth k from [#316](https://github.com/aabaa/mizar-evo-formal/pull/316)
and every supplied duplicate-free enumeration E of B = U ∖ F of length n.
The conclusion also gives an injection N selecting a new fact at every
update of that history, with every stored value in B. The proof requires
neither a separately supplied strict chain nor a supplied injection.
The further proof eliminating the existential in `reg_reach` stopped at
intake. **No checked early-halt or typed termination result follows here.**

## The checked connection

Run 02, linked row 439, directly cites 438, 426, 410 and 412.
Rows are zero-based. All variables denote sets. W, p, q and J stay fixed.
F is the initial state, G the endpoint. In this fragment G has a different
role from the free-ID context in the typed sources.

* Entry lines 3198–3204 (426) keep U finite, F ⊆ U, s the successor
  of k, D a sequence of length s, D[0] = F, D[k] = G and G ⊆ U.
  Each i ∈ k has a move. Its successor reads X,Y satisfy X ⊆ U,
  no conflict or bounded equality at X, and Y = O(X), where O(X)
  separates retained or inferred facts inside U (414–416, 423–425).
  There is no halt requirement on G.
* [Lines 14–30](registration_upper_bound.miz#L14-L30) use the **same D,k,s**
  in RegHistorySelection (438, formerly #316 row 238). RegHistoryStrict
  (437) makes every recorded update strict. The proof projects this chain
  and the actual two reads and inclusion from 426.
* [Lines 31–40](registration_upper_bound.miz#L31-L40) apply
  RegStrictGrowthBound (410) at H = G. RegStrictSelection (406)
  opens the list supplied by RegFiniteSelection (392) for D,k and F,
  applies RegSelectedInjection (401) to that N and takes N itself.
  RegStrictGrowth (408) retains N for [TypGrowthDef](registrations.miz#L261-L269)
  (327). Row 410 proves naturalness of k and takes the growth graph
  itself for RegGrowthBoundDef (409). RegReadKey (371) handles arbitrary
  stored keys. RegFreshRange (393) puts each such value in G outside F,
  and G ⊆ U puts it in U. G need not be a subset of B.
* [Lines 41–56](registration_upper_bound.miz#L41-L56) apply RegGrowthLength
  (412). It opens 409 and uses the one witness for the graph, range
  and injectivity. RegFitsDef (411) groups exactly the following inputs
  of PlanInjectionComparison (296, injection_bound lines 2804–2875).

| Input to 296 | Provider |
| --- | --- |
| A = B, lib_enumerates(E,n,B) | Supplied [enumeration](../foundation/collections.miz#L68-L76), with difference defined at 403 |
| fol_natural(k) | 410 |
| R = N, fol_graph(N,k) | 409, 327 |
| lib_values_in(N,B) | All-row clause of 409, separation at 403 and range definition 242 |
| lib_injective(N) | Unrestricted two-row clause of 327 and definition 244 |

Row 438 also concludes `reg_listed(D,k)`. This is existential. Row 406
uses the same selection theorem and predicate, choosing a witness within
its proof. No equality between independently chosen lists is required
or proved. The comparison never mixes one graph's range with another's
injectivity. No claim of surjectivity or equality of E and N.
[#261](https://github.com/aabaa/mizar-evo-formal/pull/261) row 413
RegStrictLength is outside the cut. The proof uses its two providers
410 and 412 directly. In #220 row 297 of this assembly the full expanded
bound is only the first conjunct of PlanFiniteInjectionBoundForms.
Row 412 cites 296. No old standalone or combined attempt was rerun.

## Independent endpoint result

Run 07, linked row 239 of the separate #316 entry,
[RegHaltInference](registration_halt_at.miz#L6-L51), assumes a history,
halt at its G, no conflict there and inference of the particular b from G.
It proves inference of b from U **and** (b ∈ G iff b ∈ U). G ⊆ U comes
from 226. Halt (223) gives G = O(G) after excluding conflict.
RegInferTransfer (190) preserves the rule and requirement. Inclusion (37)
gives the forward direction. If b ∈ U, take b itself in the separation
(215) and transport membership along G = O(G).

**Hand consequences and open work.** At a queried b, closure of U under
inference at b would now put that inferred b in G. The full pointwise
fixed-step biconditional stopped at intake. The set-member guards,
universal step and original [typed step](registrations.miz#L189-L215)
were not combined here. J would have to represent precisely the typed
instances with all requirements. Universe construction, seed coverage,
typed state preservation, typed trace and terminal correspondence remain
open. See [the plan](proof_plan_lemmas.miz#L18-L33) and
[original targets](type_registration_lemmas.miz#L58-L94), including
TypStrictGrowthBound and TypClosureTerminatesOrConflicts. The #252
step-existence and typed attempts remain stopped.

For a natural k with n ∈ k, the order in 439 would force n ∈ n by
transitivity of n or equality, contradicting [FolNaturalDef](../fol/syntax.miz#L191-L203).
By hand, open reach (427) at D,s,G to apply 439. Under the additional
horizon premises (436), this would leave the early branch (432) with
its own endpoint. Runs 03–04 did not check this elimination. A cutoff
is no terminal state. Even an actual halt may be a conflict.

Two hand checks illustrate the controls. Take W empty and U = {a,b}
with distinct facts, F empty, no rules and the zero-update history.
Then k = 0 and n = 2, refuting equality alone. For a conflict-free
singleton F = G = U = {a}, W empty and J containing just the pair
({a},b) with b distinct from a, O(G) = G but b is inferred and absent.
This refutes unconditional membership in G. Neither rejected proof
by itself establishes a counterexample.

## Exact linked inputs

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [language pin](../../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See
[SRC-03 §§3.4 and 17.7](types-registration.md#authority-and-selected-fragment)
and the [notation limits](../foundation/README.md#authority-and-reuse)
for Chapters 9, 10, 13, 14 and 16. Processor revisions below are supplied
provenance for prebuilt comparison binaries.

Use fresh copies of the supplied packages under `../fixed/acceptedNNN/package`.
H and P denote `src/foundation/registration_closure.miz` from #316 and
#254 respectively. L denotes `src/foundation/registration_length.miz`
from #261. Preserve all supporting files. Concatenate inclusive line
ranges with LF intact and no separators, reading providers from the
originals. Replace only the copied entry.

| Run | Source lines | Entry lines | Byte interval |
| --- | --- | --- | --- |
| 02 L | L 1–2918 | 1–2918 | [0,88711) |
| | H 948–954 | 2919–2925 | [88711,88886) |
| | H 2899–2916 | 2926–2943 | [88886,89594) |
| | H 4014–4021 | 2944–2951 | [89594,89913) |
| | H 4065–4919 | 2952–3806 | [89913,119221) |
| | registration_upper_bound.miz 1–57 | 3807–3863 | [119221,121268) |
| 07 H | H 1–4919 | 1–4919 | [0,153501) |
| | registration_halt_at.miz 1–51 | 4920–4970 | [153501,155161) |

### Provider identity checks

H and P share lines 1–4088. L through 2566 consists of H 1–3, L's
three import lines 4–6, then H 4–278, 492–505, 512–933, 965–2720
and 2735–2827. L 2567–2671 equals P 7244–7276 and 7310–7381.
L 2672–2918 equals the #261 fragment 1–247. H 4287–4919 equals the
complete #316 fragment. Neither package imports the other entry.

* The shared Cargo files, empty lib.rs and complete fol/syntax,
  foundation/integers and collections match across all three packages.
  The three Mizar files match Formal. The #261 masked sources retain
  types 1–5, 10–157 and registrations 1–4, 6–66, 154–170, 189–215,
  249–269. Other bytes through the last retained line are spaces except LF.
  H 934–947 equals types 16–25 and 31–34. H 956–964 equals registrations
  261–269. Use those public providers once in 02. The mask omits conflict,
  so include H 949–953, equal to registrations 172–176.
* In #261's injection_bound, lines 1488–1520, 1733–1912 and 1921–1926
  supply H 279–311, 312–491 and 506–511. H 2721–2734 equals 787–794
  and 853–858. Public values and injection move from H 180–181 to
  242 and 244. The entry retains its own private maxima (340).
* The #261 enumeration file equals P 1–4, 862–873, 3602–3961 and
  4089–7243. PlanFiniteSubset moves from H 213 to 103. Its private
  pair helpers are enumeration 91–92. The entry's pair helpers are
  351–352, separate from injection_bound 224–225. No private declaration
  is imported by spelling. H 215 and 217–238 map to 416 and 417–438.
* The saved indexed rows match L through 412 in 02 and H through 238
  in 07. The author check also compared proof steps after renumbering
  variable IDs by first occurrence within each proof. Across H and 02
  it mapped 221 rows, remapping application and citation IDs explicitly.
  The external `verification.txt` records the map. These comparisons
  check assembly and references. Proof credit comes from the new checks.

| SHA-256 input | Digest |
| --- | --- |
| H | `eb0230caf1f89b740d6d29c4d52a211c47e66dad825e1ae595c96276105931db` |
| P | `6407e9886cf2b8127618a7d1b1feaebae079c5c22db81749c6ea48b04681f540` |
| L | `002f3ce436e0d410087566b7030169d2653c7dd18472c3f697836b0bac72f52f` |
| imported261 at 8e2656332727cea9d1db689732bab06e8b6cd202 | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| imported316 at 6a41df21970ca98c7549e5c134069dd03f91e567 | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |
| 02 entry | `ffd53b08ed3feed93f049cbeec3d08f5be20c322a94867fe2bbab6198a2d0b60` |
| 02 fragment | `5d5cc64dbde43fcbafd5bf982e18da1e45707f6342222514abd460fd2a72d4eb` |
| 07 entry | `73d9917a359dd21eaf783f694e506e2442ab7e7e52f15fff77997ee747838bcc` |
| 07 fragment | `37c8580e3e9c7d48741b4e466d5e9e678acab9fe3cf9bffd462062e42a02964c` |

## Capture and stops

From the Formal root the passing captures used
`python3 -B ../evidence/run.py 02-history` and
`python3 -B ../evidence/halt.py 07-escape`. Use fresh directories for
reproduction. From the respective copied package with assembled entry,
set PROBE to the absolute imported261 or imported316 path and MODULE to
`foundation.registration_length` or `foundation.registration_closure`.
With OUT an absolute capture directory the equivalent invocation is

```bash
: > "$OUT/stdin"
env -i HOME="$HOME" PATH="$HOME/.cargo/bin:/usr/bin:/bin" LC_ALL=C TZ=UTC \
  CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RUSTUP_AUTO_INSTALL=0 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 7 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$PROBE" "$MODULE" indexed \
  < "$OUT/stdin" > "$OUT/stdout" 2> "$OUT/stderr"
```

2026-12-26 UTC. Both passes gave exit 0, Kernel schema 1 on the comparison
TG basis, all indexed rows, zero registration views and empty stderr.
S denotes exit 1 with `subset.source.unsupported_or_inconsistent` before
collection completed. K denotes exit 1 with `kernel.theorem.unproved`
after collection. Neither identifies a failing leaf or returns indexed
rows. Counts overlap.

| Input | Start | Wall / CPU s | Rows collected | Result |
| --- | --- | --- | ---: | --- |
| 01 Direct selected list with E listing U | 20:51:11 | 4.972 / 4.917 | — | S |
| 02 History with E listing U ∖ F | 20:52:41 | 5.870 / 5.867 | 440 | pass |
| 03 Lift to existential reach | 20:53:10 | 5.157 / 5.103 | — | S |
| 04 Exclude reach when n ∈ k | 20:53:59 | 5.122 / 5.134 | — | S |
| 05 Require equality at 02 line 9 | 20:54:13 | 5.211 / 5.199 | 440 | K |
| 06 Endpoint inference and closed-at-b clause | 20:54:59 | 2.763 / 2.761 | — | S |
| 07 Endpoint inference alone | 20:55:06 | 3.145 / 3.130 | 240 | pass |
| 08 Additional closed-at-b clause via RegOutputAt | 20:55:22 | 2.739 / 2.736 | — | S |
| 09 Require b ∈ G at 07 line 10 | 20:55:31 | 2.796 / 2.794 | 240 | K |

The reach extension stopped at 04 and the fixed-step extension at 08.
Only the two passing fragments are delivered. External evidence retains
all nine package snapshots, assembly spans, environments, commands,
UTC intervals, streams, exits and hashes. From the evidence directory
`python3 -B verify.py` checks saved data without replay. Common input,
probe and capture errors remain possible. Independent [#63 audit](https://github.com/aabaa/mizar-evo-formal/issues/63)
and owner disposition remain pending.

No changed definitions, new assumptions in the proof basis, build,
network, local-only or official-pin check, Algorithm or pilot execution,
R generation, P ⇒ R validation or reusable receipt. Kernel, TCB, pin,
Stage2, HOLD, qualification and normal returns are unchanged. Keep #39 open.
