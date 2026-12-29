# Binding payloads and required facts

For [#375](https://github.com/aabaa/mizar-evo-formal/issues/375), the
[linked comparison](refinement_inputs.miz) checked two original
[ASSURE-02/v1 controls](../tests/tracer/refinement.miz#L26-L38) and two
general implications. Both originals have closed set expressions with
no hypotheses. The open file is unchanged. This is the related TR-05/v1
and TR-04/v1 branch. It adds no SRC-02 result.

## Argument

* [RefineExtraPayloadControl](refinement_inputs.miz#L74-L89) rejects
  Pair(Validated, 0) at binding 0. For arbitrary sets t, P and B,
  [RefineTvPayload](refinement_inputs.miz#L19-L72) starts from the entire
  [outcome](../tracer/validation.miz#L12-L36) of Pair(t, P) at B. Its
  tag u and detail d give the same outer pair. Injectivity gives t = u
  and P = Pair(B, d). Thus t is allowed and {B} belongs to P, even if
  B = d. The empty payload lacks this member. Membership alone would
  not establish [result shape or association](../tracer/refinement.md#result-contracts-at-actual-callers).
* [RefineMissingFactControl](refinement_inputs.miz#L160-L174) excludes
  a choice for {0} from no annotations with empty union. For arbitrary
  sets A, F, K and a, [RefineRequiredFact](refinement_inputs.miz#L105-L158)
  requires the [complete choice](../tracer/prerequisites.miz#L131-L139)
  and a ∈ A. Its graph H still has the exact union K.
  [Totality](fol/syntax.miz#L219-L229) supplies L at a. The annotation
  clause on **that H and L** places [tr_fact(a, L)](source/conditional_obligations.miz#L27-L30)
  in F. This is impossible for F = 0, regardless of K.

The private definitions name the annotation condition and existence of a
recorded fact, and reuse [two set constructors](foundation/collection_lemmas.miz#L118-L128).
Self-membership in the auxiliary singleton follows by reflexivity. It
selects the local witness for the [membership rule][join]. The payload
proof checks outer coordinates directly using the [original pair](fol/syntax.miz#L24-L27).
The proof uses no previous theorem, assumed projection, converted owner or
tag chain. The [six-atom bound][limit] is unchanged. At the last payload
step the two memberships, code equality and two consequences fit in five
atoms. The support proof keeps the annotation condition together when
specializing H and opens it separately for the read.

History across Git refs, the #39 discussion and issue searches located
[earlier result proofs](https://github.com/aabaa/mizar-evo-formal/blob/200d9767fcceea828c8ac313dd9a11d9a8b8aa6a/formal/refinement_results.md)
for malformed outer zero and wrong binding. Neither was run. The empty
requirement, stopped error and support arguments were excluded. The SRC-02
declaration-conflict examples need explicit scope and spelling witnesses
under a typed input. The [block collector][block] requires a trivial guard
on a proof `let`. No such input or prior HOLD, STOP or NO-RETEST case was run.

## Reproduction and audit

Formal `5625fe4d7c001fe8e855a6d20c26f356d5384023`, FOL-01/v1 and SRC-06/v1.
Specification `22d63fd0673b9b00e589ef4c363f67ca350277ec`,
[predicate guards][pred] and [proof scope][proof], with the existing
[notation caveat](source/environments.md#authority-and-supported-constructs).
Development comparator `b909a5faba5cb31877c17e0d6f6359db3972eb55`, tree
`44340024bf08b11641e3910adcd7c2e1be615690`. The existing Rust 1.99.1
[binary and lock](source/support_direct.md#sha-256) matched before and after.

Use [the manifest, lock and empty library](source/support_direct.md#inputs-and-prior-evidence)
per isolated package. The table gives inclusive LF-terminated ranges in
order. Prepend the indicated import as one line. Paths are relative to src/.

| Destination | Fixed source | Import |
| --- | --- | --- |
| fol/syntax.miz | formal/fol/syntax.miz 8–27, 172–204, 213–244 | None |
| source/conditional_obligations.miz | formal/source/conditional_obligations.miz 27–30 | `import ..fol.syntax;` |
| tracer/prerequisites.miz | tracer/prerequisites.miz 8–13, 131–139 | `import ..fol.syntax, ..source.conditional_obligations;` |
| tracer/validation.miz | tracer/validation.miz 12–36 | `import ..fol.syntax;` |
| refinement_inputs.miz | [Entry](refinement_inputs.miz) as below | Already present |

The 22 dependency definitions contain no theorem. The successful entry
has SHA-256 `c0c873290f252dc869e8d9d94ad79999c4382e94aef7e97ec29acaa59a2852d2`.
Ran [the isolated command](source/coe_identity.md#reproduction-and-audit)
with CPU 5, 55 s CPU, 59 s wall, 2 GiB address space and the same cached
compiler metadata. Invocation was
`cargo-mizar mizar verify --locked --offline --message-format json`.

| Input or independent sed selection | Start UTC on 2026-12-29 | Exit |
| --- | --- | ---: |
| First proof with a second existential for the payload | 15:08:51.470 | 1 |
| Entire entry with singleton membership | 15:11:00.171 | 0 |
| `1,72{22s/{B}/{t}/;p;}` | 15:11:18.460 | 1 |
| `1,89{75s/tv_validated, fol_zero/tv_validated, fol_pair(fol_zero, fol_zero)/;p;}` | 15:11:18.977 | 1 |
| `1,9p;90,158{107s/(F, a)/(F, K)/;p;}` | 15:11:26.030 | 1 |
| `1,9p;90,174{161s/}, fol_zero,/}, {tr_fact(fol_zero, fol_zero)},/;p;}` | 15:11:26.546 | 1 |

The four controls use `sed -n`. For the first, take t = Validated = 0
and B = d = 1. P contains only {1}. The second restores the complete
constructor for B = d = 0. The third asks for an annotation at K instead
of a. Take A = {1}, H = {Pair(1, 0)}, F = {tr_fact(1, 0)} and K = 0.
The fourth restores the annotation allowing H = {Pair(0, 0)}.
These are hand cases. The CLI identifies no failing leaf or countermodel.
Stderr was empty. Exact stdout with final LF follows.

```jsonl
{"command":"verify","error":null,"kind":"command_finished","schema_version":1,"success":true}
{"command":"verify","error":"formal: refinement_inputs: kernel.theorem.unproved","kind":"command_finished","schema_version":1,"success":false}
```

Separate read-only reconstruction matched six Git blobs, both originals,
48 inputs, six manifests, six unchanged compiler metadata files, 48 raw
records and all four edits. Before invocation the key control's preparation
check was narrowed to the one constructor in its slice. Monitoring observed
Cargo and cargo-mizar opens and no rustc open. Local archive
`/tmp/validation-payload.GVTfuMO0.tar.gz` contains 160 manifest entries,
including the first input and correction diff. SHA-256
`76b8bd22baf1f9d881d06ef75b70d9167d186807108eca867498c6e17c24d677`.

The audit shares the executable and captures. Fresh independent review
and signature remain pending. No standalone local check, build, solver,
full run, formal admission, pilot execution, R generation or P ⇒ R
validation. Pins and holds remain unchanged.

[pred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L442
[proof]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L244-L321
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4993-L5006
[join]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L7113-L7155
[block]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3564-L3580
