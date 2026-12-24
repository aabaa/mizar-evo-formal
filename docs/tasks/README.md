# Formal task DAG

[`mizar-evo-formal-dag.json`](mizar-evo-formal-dag.json) is a machine-readable **planning view**, not a dispatcher input or a runtime ledger. It transcribes the explicit Dependencies sections of the linked GitHub issues, read alongside the [pinned Formal roadmap](https://github.com/aabaa/mizar-evo-formal/blob/a50011d3f627edf75c03960a98470f0e14d913d3/docs/roadmap.md) at `a50011d3`. The arrow runs from a task to its prerequisite. Optional ordering and mathematical dependencies that do not impose dispatch gates are not converted into edges. When an issue lists prerequisites without a mandatory ordering between them, no order is invented. #24 is a historical draft-contract milestone; #56 carries the actual proof obligations.

- Change dependency planning through a PR. Review the roadmap, issue links, unique IDs, edge targets and absence of cycles together.
- The issues and PRs remain the authority for acceptance, open obligations and review decisions; see [README progress](../../README.md#current-status). A closed draft milestone is not a proof-complete prerequisite.
- [Issue #60](https://github.com/aabaa/mizar-evo-formal/issues/60) authorizes preparation only and remains open. Its formalization, production-validity, source-fidelity and release gates are unchanged. The [upstream specification](../upstream-spec.md) stays pinned at `22d63fd0`.
- Dot records live status, approvals, reservations, hosts and run IDs separately. No importing this file into the runtime ledger, starting or resuming jobs, sharing custody artifacts, merging held PRs, or loosening existing controls follows from registering this plan.

## Foundation proof planning

[F39](https://github.com/aabaa/mizar-evo-formal/issues/39) depends on the closed
[F37 proof plan](https://github.com/aabaa/mizar-evo-formal/issues/37). The first
planned slice is the fixed-key reverse step in [PlanGraphExtensional](../../formal/foundation/collection_lemmas.miz#L214-L244).
Given a value of R already transferred to T at that key, use PlanGraphLookup
on T to recover the corresponding R row. The universal transfer, full graph
equality and mechanical acceptance remain open. This adds no execution gate,
allocation or proof credit. F25 and existing holds are unchanged.
