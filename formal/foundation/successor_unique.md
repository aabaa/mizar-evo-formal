# Successor uniqueness for #39 P0

**[PlanSuccessorUnique](successor_unique.miz) passed its only linked source
check** on comparison processor `6a41df21970ca98c7549e5c134069dd03f91e567`.
This is unsigned author evidence for [#39][issue] under [#190, comment
8068887640, item 3][scope] as supplied by the coordinator. Formal base
`94a252c69d40df8a67623819ed0169b890e5fdd4` retains the [#37 plan and #38
representation boundary](../assure06.md). No definition changed.

## Proof and scope

For sets a, p and q, assume only `fol_successor(a, p) & fol_successor(a, q)`.
By [FolSuccessorDef](../fol/syntax.miz#L206-L211), membership of any object
x in either successor is equivalent to `x in a or x = a`. The two complete
equivalences give the same members for p and q. Thus p witnesses a set r
equal to p with precisely the members of q. Substituting p for r in this
fact gives p = q by [set extensionality][ext]. The proof uses no open
theorem. Unlike the [earlier parsing helper](../source/parsing.miz#L8-L29),
this standalone Foundation statement concludes equality directly.

The [pre-run review][pre] checks the proof against the collector and Kernel,
including the nested witness and all five conclusions. See [§§16.3–5][proof]
for proof rules. The official pin remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`.
The [predicate syntax limitation](README.md#authority-and-reuse) and
[previous refusal](../assure06.md) for the same FOL input stand. This new
entry had no official-pin or flattened local run.

## One linked comparison

The existing binary had SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
The command ran from the temporary package root with both CPU limits
set to 60 seconds via `RLIMIT_CPU`.

```sh
timeout --signal=KILL 60s /data/project/worktrees/mizar/dot-f39-imported-6a41df21.FsNuKcm9/target/debug/imported foundation.successor_unique indexed
```

[Start][start] and [result][run] record 2026-12-25 14:51:52.286045 to
14:51:52.791360 UTC, 0.505 s elapsed, 0.507 s child CPU, exit 0 and
[empty stderr][err]. [Raw stdout][raw] shows 60 `fol.syntax` rows and
the new theorem at index 60. The Kernel returned schema 1 and the built-in
TG basis digest. The release registration check returned zero views.
The proof steps show `Take(Var(420))` for p, two uses of definition 40
with assumption 0, then scoped fact lists `[1, 2]`, `[1]` and `[1]`.
The last list cites the existential. The empty top-level citation list
belongs to a block proof.

This proves uniqueness on that comparison basis only. Successor existence,
MML correspondence and #39 remain open. No reusable proof receipt, source
fidelity result, pilot or semantic Algorithm execution, R generation or
P ⇒ R validation follows. No other candidate, control or prior test ran.

## Independent audit handoff

The accepted 925 bytes remain in `successor_unique.miz`, SHA-256
`fbbc31826df189a7bc493e9fcc600e16c02d80acecf744934619115d78a7ac42`.
To reconstruct the package, put that file and the full Git blob for
`formal/fol/syntax.miz` under `src/` in place of `formal/`. Write the three
UTF-8 literals in [inputs.json][inputs] at their listed paths. Author
checks matched all five lengths and hashes, the precheck and invocation
hashes, indexed rows and proof references. Check the [manifest][sums] from
the repository root with `sha256sum -c tests/capabilities/successor-unique/SHA256SUMS`.

For [#63][audit], review the coordinator's eventual head independently.
Derive the law and its boundaries before reading the verdict. In particular,
without the second guard, a = q = ∅ and p = {∅} would refute equality.
This is a paper control only. The [historical probe, manifest and lock][prior]
match byte for byte. The [recipe][recipe] documents the build. The processor
tree was extracted and the probe uses a fixture snapshot. A shared build
or resolver error could survive this check. Independent reproduction needs
a fresh build and review of the exact inputs and raw steps. Audit and owner
disposition are pending.

[issue]: https://github.com/aabaa/mizar-evo-formal/issues/39
[scope]: https://github.com/aabaa/mizar-evo-formal/pull/190#issuecomment-8068887640
[audit]: https://github.com/aabaa/mizar-evo-formal/issues/63
[ext]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L472-L474
[proof]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[prior]: https://github.com/aabaa/mizar-evo-formal/tree/716ada15531e53087dec2e5a79ed1c0a2407c659/tests/capabilities/enumeration-drop-one/carrier
[recipe]: ../../tests/parsing/subsettrans/comparison/imports.sh#L38-L82
[pre]: ../../tests/capabilities/successor-unique/precheck.md
[inputs]: ../../tests/capabilities/successor-unique/inputs.json
[start]: ../../tests/capabilities/successor-unique/started.json
[run]: ../../tests/capabilities/successor-unique/invocation.json
[raw]: ../../tests/capabilities/successor-unique/stdout.txt
[err]: ../../tests/capabilities/successor-unique/stderr.txt
[sums]: ../../tests/capabilities/successor-unique/SHA256SUMS
