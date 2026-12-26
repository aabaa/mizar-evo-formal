# Constructing the two registration conjunction sequences

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-03/v1 · FOL-01/v1 · LIB-01/v1 · unsigned author comparison

**Run 08 checked the empty seed, simultaneous append and existence at every
prefix of a signed listing.** The [comparison fragment](registration_conjunction.miz)
adds 12 proofs and seven private definitions. It ends at RegAllPrefixes,
row 172 of 173 (zero-based). The separate deduction for arbitrary finite F
stopped at source collection. **No original registration theorem closed.**

## What is constructed

[TypConjunctionDef](types.miz#L135-L148) has two typed tests. Keep
`fol_wf_formula(S,G,d,c)` at line 139 and `fol_wf_formula(S,G,d,p)` at
line 146 as open obligations. The [private predicate reg_trace](registration_conjunction.miz#L5-L26)
exposes E, H, n and m as arguments and retains all the other conjuncts
for those same witnesses.

| Original lines | Checked structural content |
| --- | --- |
| 139–141 | F is finite, E is a sequence of length n, m is a successor of n and H is a sequence of length m. |
| 142 | [inc_image and inc_listed](../foundation/finite_adjoin_full.miz#L821-L832) give both directions for every set a. Membership in F is equivalent to a value at some E key in n. |
| 143 | H stores `fol_not(fol_false)` at zero and c at n. |
| 144–147 | reg_steps and reg_transition keep one j, a, p, q for each i in n. The step has successor j, E[i] = a, `typ_fact_formula(a,p)`, H[i] = q and H[j] = `fol_and(q,p)`. |

The fact-to-formula predicate is the [original definition](types.miz#L125-L131).
The [#223 result](https://github.com/aabaa/mizar-evo-formal/blob/8c8b890c51c34b94b6bdd42c958534eca1d0c81d/formal/source/registration_literals.miz#L252-L462) identifies
its unique image for each sign. Here the proof introduces its witnesses
directly. Neither sign uniqueness nor an assumed formula assignment is needed.

### Seed and extension

* [157, RegTraceSeed](registration_conjunction.miz#L28-L85) takes F = E = n = ∅.
  EcZeroNatural and the empty graph give the empty sequence. Coverage and
  the transition condition are vacuous. Set m = pilot_succ(∅) and push
  `fol_not(fol_false)` onto the empty graph at zero for H. PilotPushDef
  gives just the singleton pair. Its only key supplies both required reads.
* [159–160](registration_conjunction.miz#L87-L207) preserve each old
  transition through both pushes, including the read at j. RegKeepTransition
  uses four distinct reflexive membership guards to carry the same witnesses.
  RegExtendSteps splits i ∈ m into i ∈ n or i = n. At n it takes
  **j = m, fact a, formula p and previous value c**.
* [161–162](registration_conjunction.miz#L209-L354) use the
  [#212 construction and #215 image proof](../foundation/finite_adjoin_full.md).
  With only the old trace and `typ_fact_formula(a,p)`, RegTraceAppend proves
  the new trace for

      F' = prod_adjoin(F,a)              c' = fol_and(c,p)
      E' = pilot_push(E,n,a)            n' = m
      H' = pilot_push(H,m,fol_and(c,p)) m' = pilot_succ(m)

  RegPushAtSuccessor proves the actual append relation at a supplied
  successor. At an old key i, strictness excludes i = n, so the new pair
  cannot supply a spurious old value. PlanFiniteAdjoinStep (116) gives
  exact coverage and finiteness for this very E′. PilotMakeSuccessor
  (106) supplies the domain of H′. The old initial read survives, and the push
  at m supplies the new endpoint. There is no freshness premise on a.

### From a signed listing to all prefix lengths

[164 and 166](registration_conjunction.miz#L356-L516) package the trace as
`reg_built(F,n)`, existentially binding c, E, H and m. Successor uniqueness
aligns m with the next prefix length. [reg_signed(B)](registration_conjunction.miz#L418-L423)
requires each set member to be a positive or negative fact for some t and s.
The positive branch takes `typ_atom(s,t)`, the negative branch its negation.

For a sequence R listing B exactly at length m with set members of B
([inc_source](../foundation/finite_adjoin_full.miz#L1025-L1030)), write
U(k) = `union_prefix(fol_zero,B,R,k)`. This is the subset of B listed
before k. [167–168](registration_conjunction.miz#L518-L641) start at the empty
prefix. At k ∈ m totality supplies a. Coverage places a in B. For successor
h, PlanUnionPrefixAdjoin gives U(h) = U(k) adjoining a. The proof constructs
a trace at length h even if U(h) = U(k).

[170–172](registration_conjunction.miz#L643-L862) separate failing lengths
inside pilot_succ(m). Zero cannot fail. A failing k has a predecessor j
in m, even when k = m. Success at j would imply success at k. Hence every
failure has a smaller failure. The checked extrema argument in
PlanUnionNoDescent (147) rules out a nonempty such subset. The conclusion is

```text
reg_signed(B) & inc_source(R,m,B)
  implies for every k in pilot_succ(m), reg_built(U(k),k).
```

No induction premise is supplied. Each prefix has its own witnesses.
The theorem does not identify E with R or assert one simultaneous family
of histories or a canonical conjunction order.

**Informal final deduction.** Given finite signed B, FolFiniteDef supplies
R and m for inc_source. Take k = m, which belongs to pilot_succ(m).
PlanUnionPrefixEnd (136) gives x ∈ U(m) iff x ∈ ∅ or x ∈ B for every
object x. Extensionality then gives U(m) = B. This would yield a trace for
B. The two wrappers RegBuildAtLength and RegFiniteConjunctionTrace have
**no mechanical verdict** beyond the collection failure below.

For example, a listing [a,a] must still have two transitions and three
history positions. F has one member. Dropping a distinct older fact
violates coverage. Keeping the old H domain loses key m. Swapping the
operands of the last conjunction changes the required code when c and p
differ. These are hand controls. The custody check expands the private
clauses textually, renames the image binder and compares with lines
139–147 after removing the two typed tests and exposing the witnesses.
It detects changed operand order, image length, endpoint key and a missing
formula test in memory. These are text checks only.

## Reproduction

Formal parent `5e2f0c6353645a4f20504cfc69c5f256a5348996`. The
[language pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. See the
[SRC-03 authority table](types-registration.md#authority-and-selected-fragment)
and [L2 predicate notation caveat](../foundation/README.md#authority-and-reuse).

R08 denotes the retained requirements run 08 entry from the audit at
`96216faa620ff854759e80736446755c27166cfa`,
`src/foundation/finite_product_full.miz`, SHA-256
`8760f7fa3954f393da734d7c98eeccf3d9badfb8249e11c5d36fd1870291bddb`.
Only foundation excerpts are included. No universe, requirements or
conclusions proofs occur in this input. The descent proof adapts R08
lines 1838–1845, 1852–1914, 1927–2023 and 2154–2215 to the trace property.

Concatenate complete lines with their LF, in order, without separators.
Lines are inclusive and bytes are zero-based half-open intervals.

| Source | Lines | Source bytes | Run 08 entry bytes |
| --- | ---: | ---: | ---: |
| [finite_adjoin_full.miz](../foundation/finite_adjoin_full.miz) | 1–1141 | [0,37753) | [0,37753) |
| R08 | 1142–1680 | [37753,54076) | [37753,54076) |
| R08 | 1744–1837 | [56310,58623) | [54076,56389) |
| R08 | 1846–1851 | [58925,59074) | [56389,56538) |
| R08 | 1915–1926 | [60966,61246) | [56538,56818) |
| R08 | 2024–2153 | [64219,68308) | [56818,60907) |
| R08 | 4159–4205 | [134563,135936) | [60907,62280) |
| types.miz | 10–24 | [368,710) | [62280,62622) |
| types.miz | 31–34 | [811,910) | [62622,62721) |
| types.miz | 125–131 | [3886,4138) | [62721,62973) |
| registration_conjunction.miz | 1–862 | [0,30614) | [62973,93587) |

The [comparison processor](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
used prebuilt imported SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
Use the R08 formal fixture (Mizar 2026, Cargo 2021, v4 lock, empty
src/lib.rs), complete parent fol/syntax and foundation/{integers,collections}
under src and the combined entry under src/foundation. From each fresh
package root with stdin /dev/null and inherited HOME and PATH only, set
CARGO_NET_OFFLINE to true, CARGO_BUILD_JOBS, RAYON_NUM_THREADS and OMP_NUM_THREADS
to 1, CUDA_VISIBLE_DEVICES, HIP_VISIBLE_DEVICES, ROCR_VISIBLE_DEVICES and
GPU_DEVICE_ORDINAL empty, NVIDIA_VISIBLE_DEVICES to none. The command was

```sh
/usr/bin/taskset -c 2 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$imported" foundation.registration_conjunction indexed
```

| Input | UTC start on 2026-12-26 | Wall s | Collected | Exit |
| --- | --- | ---: | ---: | ---: |
| 01-seed | 03:04:41.057 | 1.992 | 158 | 0 |
| 02-retain | 03:05:18.735 | 1.996 | 160 | 0 |
| 03-steps | 03:05:49.681 | 2.074 | 162 | 0 |
| 04-append | 03:06:21.382 | 2.217 | 163 | 0 |
| 05-signed | 03:07:07.791 | 2.070 | 167 | 1 |
| 06-formula | 03:07:39.570 | 2.384 | 167 | 0 |
| 07-prefix | 03:08:13.429 | 2.469 | 169 | 0 |
| **08-descent** | **03:08:33.185** | **2.680** | **173** | **0** |
| 09-finite | 03:09:04.899 | 2.328 | — | 1 |
| 10-finite-signed | 03:09:54.478 | 2.361 | — | 1 |

All loaded. Exit 0 gave Kernel schema 1, release registration views 0 and
empty stderr. 05 returned `kernel.theorem.unproved` without a leaf.
06 held the candidate formula variable until the sign witnesses were
introduced. Statements match byte for byte. The exact failing step is unknown.

09 and 10 returned `subset.source.unsupported_or_inconsistent` before
collection completed. 10 grouped the prefix law and used reg_signed in
place of its literal expansion in the final premise and assumption.
Both inputs lack a `take` within RegBuildAtLength, a sufficient reason
for rejection under the [block proof intake rule](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3567-L3578).
The diagnostic gives no location. Both inputs have this blocker regardless
of any earlier rejection. The series stopped there. The exact refused
blocks begin at suffix lines 865 and 871 respectively. No standalone replay.

## Custody and open obligations

The sibling evidence directory contains sources, exact original slices,
and `author/<input>/` with the package, suffix, statement bytes and ranges,
assembly hashes, matching before/after manifests, argv, environment,
UTC times, resource use, exits and raw streams. From the repository
`python3 -B ../evidence/verify.py` checked all ten distinct inputs and
the indexed citations without replay. In the evidence directory use
`sha256sum -c RAW_SHA256SUMS`.

| Run 08 record | SHA-256 |
| --- | --- |
| Combined entry | `1749252e7fed223609dcb9b74d62b70e68752cf054782e6b38ad61d768dfcb1d` |
| Delivered suffix | `df26d0d0b78c8d0d76631cd9c6e9b50b89802054d48c6ad4e24b52faf80b24b7` |
| Statements | `3d3d1988018d9c006fb089bb43a4f482a065eccd230d0ddf1f1a322800d56aa9` |
| inputs.json and after.json | `7f7f4d4c6163988865f28175f56ddd9793a77b16daf02076e077f5587f947f73` |
| stdout.txt | `071af6015eba91861974bcd70aeb84e21d37972423937bd74c950f3aa17283c4` |

This is linked source checking in a scratch namespace against the comparison
Kernel and its TG basis. The fixture snapshot is unauthenticated. Independent
audit is pending. Zero views confer no registration admission. The original
typed import remains blocked by the previously recorded alias and collection
failures. No typed retry, local-only check, official-pin check or build ran.

Beyond the wrapper, deriving signedness from typed inputs and proving
formation of each p and endpoint c in the same S, G, d remain open.
[TypConjunctionCorrespondence](type_registration_lemmas.miz#L13-L18) concerns
satisfaction for an arbitrary supplied typed conjunction under state,
interpretation and assignment hypotheses. That requires a separate semantic
argument. All 19 originals remain open here, including Guard, Instance and
Obligation. No model or soundness assumption, pilot execution, R generation,
P ⇒ R validation or reusable receipt. No public definition, original
contract, pin, Kernel, TCB, axiom, #188 signature or HOLD changed.
