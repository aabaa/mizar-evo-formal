# Contributing

Select an authorized issue whose hard prerequisites are complete; coordinate ownership before editing shared files. Use a topic branch and a PR referencing the issue. Separate independent mathematical work from upstream-dependent execution. Use hand-authored unresolved AST fixtures for semantic work; the initial external parser is a separately documented trust boundary. The syntax-only adapter may not resolve names or types. Do not create duplicate task queues.

PRs should state scope, pinned upstream specification/toolchain, actual checks and results, proof status, and blockers. For an upstream defect, include a small reproducer, expected behavior with specification reference, actual behavior, and revision. Submit upstream changes only with separate authorization.

Original contributions are under the repository MIT license. Preserve attribution and license notices for any third-party material; avoid copying MML or production compiler code into the reference implementation.

## Independent audits

Keep [audit evidence](https://github.com/aabaa/mizar-evo-formal/issues/63)
in Git or link immutable, retrievable artifacts. Identify the exact Formal
head, fragment and upstream specification and tool revisions. Preserve the
[probe source and rebuild instructions](tests/README.md#reproducing-audit-inputs),
toolchain version, dependency lock, exact inputs or deterministic construction,
and the cited rule and reasoning behind each expected result. A temporary
path or digest alone cannot supply missing bytes. Keep new observations
separate from historical evidence.

**Shared infrastructure.** The auditor may reuse pinned sources, dependency
archives, build recipes, launchers, fixtures and capture tools. Identify
what was shared and which errors it could mask. For reproduction, rebuild
in a fresh workspace without the author's binaries or temporary files.

**Independent judgment.** For each important contract, the auditor must
independently derive positive and boundary cases, counterexamples and the
reason for each verdict from the applicable specification and independent
mathematical definitions. Record these before comparing with the author's
expectations or processor output. Check input identity and raw results
independently of any shared script's verdict. Retain commands, stages reached,
case counts, exit statuses, diagnostics, stdout, stderr and blockers. Give
no credit for zero cases or a failure before the intended check.

Author checks cannot replace the fresh read-only audit of the exact head,
the signed receipt after a pass or owner approval. Only the owner merges.

### Examples of contract reasoning

Under [§20.4.1 at the Formal pin](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L615-L618),
the caller establishes `requires` and `ensures` constrains the actual normal
return. The following hand examples assume the draft pair and sequence
laws. They illustrate the method and give no execution or proof credit.

- **Vacuous success.** In a fixed well-formed signature and context, choose
  a well-formed formula `p`. [Hyp](formal/fol/evidence.md#replay-rules)
  permits a one-row replay of `{p} ⊢ p`. Let `t` be its
  [input tuple](formal/fol/evidence.md#request-and-evidence-family).
  Append another identical Hyp row and advance the last index to get a
  different valid tuple `u`. The weak condition “if the result is `Ok(t)`,
  then `t` derives the requested sequent” holds vacuously for `Ok(u)` and
  even `Ok(∅)`. The [replay contract](checker/contracts.md#all-eight-routines-and-consumed-facts)
  must require **every** `Ok(w)` to establish both `w = t` and the derivation
  for the given inputs. Only `Ok(t)` meets both here.
- **Confusing a requirement with a result.** Freeze the [expected request](formal/fol/evidence.md#reference-interface-and-consumption)
  independently. Change only the origin in candidate `Q`. The derivation
  stays valid, but [`ec_check`](checker/README.md#requests-payloads-and-result-consumption)
  requires `Q = expected` for success. Even an exact echo needs the actual
  result bound to that invocation. Likewise, in a
  [probe diagnostic](docs/semantic-checking-reproduction.md#what-the-assertions-establish)
  count only the returned payload. Counting the requested key as well would
  turn 36 observed functors into 37.
