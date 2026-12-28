# Reflecting a reference dependency at its own event

[TvReflectSupportRow](validation_reflection.miz) passed an isolated linked
development comparison for [#56](https://github.com/aabaa/mizar-evo-formal/issues/56),
TR-05/v1 and SRC-06/v1. It proves **k ∈ K** for a witnessed reference
contribution, where K is production **side support** at event i. It also
proves E = D, d ∈ U and equality of the context, dependency set and origin
between the actual reference row and the basis row. No original definition
or [open theorem](validation_lemmas.miz) changed.

## Where the witnesses come from

The following instantiation of the typed definitions is by hand.

1. [TvBasisDef](validation.miz#L176-L186) gives both bundles and alignment.
   [Bundle admission](validation.miz#L131-L140) and
   [staged reference](source/conditional_obligations.miz#L216-L218) give both
   [origin ledgers](source/staged_origins.miz#L132-L156). At a covered
   consuming event i, the two rows give reads of D and E and their side
   supports K and T. [Alignment](validation.miz#L155-L169) identifies the
   side tables S. The comparison derives E = D from both reads and
   `fol_graph(S,U)`.
2. For k ∈ T, [TrSupportDef](source/proof_obligations.miz#L65-L74) gives
   k ∈ E or a contribution. The direct case follows by E = D and the
   production equivalence, even without a contributing row. The new
   comparison treats the other case. Choose d in E and the actual
   R(d) = (J,B,q,M,u) with k ∈ M.
3. The domain clause of [PlanGraphLookup](foundation/collection_lemmas.miz#L148-L188)
   applied to **that read alone** gives d ∈ U. Hence the basis supplies
   P(d) = (G,A,p,L,o) and R(d) = (G,H,r,L,o). These are the first two
   conjuncts of the same witness at d. Extracting this tuple from the
   typed existential remains outside the comparison. The other conjuncts
   retain the local rule and W(d) for that exact pair.
4. In the checked fragment, functionality of R at d identifies the two
   reference codes. [Row decoding][row] gives J = G, B = H, q = r, M = L
   and u = o. The proof transports d ∈ E and k ∈ M and supplies
   **d,G,A,p,L,o** to the production existential. Only the definition
   [TvRowDependencyDef](validation_support.miz#L1-L10) names that arm.
   No forward inclusion, converse alignment or equality of production
   and reference premises or goals is assumed.

This discharges a structural step for the [stage transfer draft](validation_lemmas.miz#L109-L133).
Quantified inclusion, typed witness extraction, full row decomposition,
stage validity and all eleven original targets remain open. No standalone
local or full check, solver, execution, R generation or P ⇒ R validation.

## Fixed inputs and actual results

Formal base `b6ff700c1771b1a1170d814d6eadb32fb1e11332`.
Unchanged [pin](../docs/upstream-spec.md) `22d63fd0673b9b00e589ef4c363f67ca350277ec`,
[proof rules][proof]. Existing comparator `b909a5faba5cb31877c17e0d6f6359db3972eb55`,
[build and exact command](source/resolution_witness.md#fixed-comparison-evidence)
with CPU 6, 55 s CPU, 59 s wall, 2 GiB address space, offline and locked.
[Binary and lock digests](source/support_direct.md#sha-256) unchanged.
No rebuild, pin, axiom or policy change. Package exits give no per-item receipt.

Each fresh package used the [manifest, lock, empty lib.rs and two original
dependency slices](source/support_direct.md#inputs-and-prior-evidence) without
the direct-key client. Except for the stopped first input, add lines 1–10
of formal/validation_support.miz as src/validation_support.miz. Construct
src/validation_reflection.miz as follows with LF endings. The [#266 source][row]
is from commit `510c3c9df9fb26b0475097f6a3427be2a0b47b72`, blob
`0caec77c77b46ab4005656c5ce008bf2ed7d40b8`. All three earlier proofs are
checked in the same entry. The positive package contains 16 definitions
and four theorems by source count.

```sh
echo 'import .fol.syntax, .source.proof_obligations, .validation_support;'
echo
sed -n '115,188p' formal/foundation/collection_lemmas.miz
echo
sed -n '3,75p' validation_rows-266.miz
echo
cat formal/validation_reflection.miz
```

For preservation only, the first input omitted `, .validation_support` from
the import. Replace the fragment from `Recorded:` through the end of
`Reflected:` with the following block. The single repair names the
existential at the propositional step, avoiding separately bound copies.
The [checker][join] compares propositional atoms structurally. This is a
possible explanation, since the diagnostic identifies no step. No retry
of the stopped input or of the #357/#358 failures.

```mizar
  Exact: (k in K iff k in D or
    ex e, C, F, t, N, v being set st e in D &
      fol_value(P, e, tr_row(C, F, t, N, v)) & k in N)
  proof
    thus thesis by Contribution, TrSupportDef;
  end;
  Reflected: (k in K)
  proof
    thus thesis by Exact, Dependency;
  end;
```

Each control changes only the indicated read in the statement and its
matching assumption. UTC on 2026-12-28. All stdout empty. Exit 0 had
empty stderr. Every exit 1 had the same stderr line below with one LF.

| Input | Fragment change | Start–end | Exit |
| --- | --- | --- | ---: |
| reflection | Stopped first input | 21:15:28.216926444–21:15:28.778261144 | 1 |
| named | Unchanged | 21:16:08.086954879–21:16:08.802775683 | 0 |
| production | P at i instead of d, lines 10,18 | 21:16:15.004618625–21:16:15.686089330 | 1 |
| reference | Paired R at i instead of d, lines 11,19 | 21:16:15.784500177–21:16:16.465355004 | 1 |
| side | Read D at d instead of i, lines 7,15 | 21:16:16.566284240–21:16:17.248096207 | 1 |

```text
cargo mizar: formal: validation_reflection: kernel.theorem.unproved
```

Entry SHA-256 in run order

```text
2097ed40dc7334eba11254d183b885157a4d170e3435df91c7169690d2e5d587
e1438b0237313b7ce7c695b75efe9ad7800246306d92620b5c908d48bb6bff00
0a3428d623204617681dc9e91ce2d5424baad051c3587e610d01d3acb815d5c0
8c632cbec6e85270b9c1f177c21fa913c1b8fb8de438084f8fdbd7b6ff1023a5
c37eefca6f3dd7c2695d16171bdc5172ebb36ee3d751aafb49c7629a7ec6d20a
```

## Independent checks on the captures

Hand cases for the fragment use U = {0,1,2}, i = 2, d = 1, k = 0,
S(2) = E = {1}, other S values empty. Give P and R one row per key,
all coordinates zero except the dependency fields below. R(1) records
M = {0}. With P(1) recording M, D = E gives K = {0,1}.

* Move the matching production dependency to P(2), leaving P(1) empty
  of dependencies. The altered production premise holds with K = {1}.
* Keep P(1) and R(2) empty of dependencies. The altered reference premise
  holds with L empty despite M = {0}, again with K = {1}.
* Keep the matching pair at 1 and read D = S(1). Both D and K are empty.

A separate read-only author audit reconstructed the definition blocks
by name from Git, verified the #266 blob against the PR diff, checked
the typed projections, statement, witness, mutations and **64/64** input
and output manifest entries, including times, statuses and both streams.
The first audit stopped on a closing delimiter in the support arm.
Correcting that selector required no comparator rerun. Shared binary and
captures leave build and capture errors possible. Fresh independent
review and sign-off remain pending.

[row]: https://github.com/aabaa/mizar-evo-formal/blob/510c3c9df9fb26b0475097f6a3427be2a0b47b72/formal/validation_rows.miz#L3-L75
[proof]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[join]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5460-L5497
