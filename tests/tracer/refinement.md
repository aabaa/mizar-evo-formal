<a name="round-2-contract-controls-hand-reasoned-unexecuted"></a>

# Round-2 contract controls (hand-reasoned)

These controls target PR #55 owner review F1/F2 at the unchanged specification
and tool pin `22d63fd0673b9b00e589ef4c363f67ca350277ec`, Chapter 20.1/20.4/20.5.
They are mathematical substitution arguments. See [ASSURE-02 progress](../../README.md#proofs-and-evidence)
for checks and proof status. The fourteen prior controls are in
[refinement.miz](refinement.miz).

Use `F=fol_false`, `T=fol_not(F)`, `Pair=fol_pair`, and `[a,b]=src_seq2(a,b)`
(and the existing analogous one/three-slot constructors). These are local
abbreviations for existing mathematical constructors, not new source syntax.

## F1: exact occurrence and rule correspondence

**C1, intended mapping.** Choose a contract H with empty variables/mutable
sets, result ID 0, state guard/precondition/postcondition T, and the existing
unary Nat/binary less predicate signature. Let the earlier ledger be the
empty, well-formed stage-0 ledger, site 0, with independently bound source
records at the two paths. The command is `alg_while(T,T,0,alg_skip)` in partial
mode. Put J=`fol_and(T,T)`, root path 0 and body path `Pair(0,0)`.
The exact derivation is the two-slot sequence:

| Index | Allocation, command, normal, broken, continued, precondition, auxiliary |
| --- | --- |
| 0 | `{}`, `alg_skip`, J, `fol_and(J,F)`, J, J, `{}` |
| 1 | `{}`, `alg_while(T,T,0,alg_skip)`, F, F, F, J, `{q1,q2}` |

The root node has index 1, empty route/loop stack/fresh set and the one-slot
body child list; the body node has index 0, empty children/fresh set, route
`Pair(0,Pair(0,0))` and loop stack `Pair(Pair(0,0),0)`. The used set is `{0}`.
Each VC row has allocation `{}`, empty direct/support and these exact data:

| ID (path,rule) | Premises | Enumeration | Goal | Closed formula |
| --- | --- | --- | --- | --- |
| `(0,0)` | `{T}` | `[T,T]` | J | q0=`fol_imp(fol_and(fol_and(T,T),T),J)` |
| `(0,1)` | `{J,fol_not(T)}` | `[J,fol_not(T)]` | F | q1=`fol_imp(fol_and(fol_and(T,J),fol_not(T)),F)` |
| `(0,2)` | `{J,T}` | `[J,T]` | J | q2=`fol_imp(fol_and(fol_and(T,J),T),J)` |

Premise origin slot s is exactly `Pair(E[s],Pair(id,s))`, even for the two
root slots holding T. Let I.direct map exactly these three IDs to `{}`.
`alg_vc_atomic` gives row 0; `alg_vc_loop` uses that exact earlier body row,
the exit sequent and preservation sequent to give row 1; the root sequent
gives `alg_reference_vcs` with `{q0,q1,q2}`. Because allocation is empty,
`tr_close` adds no binders; the displayed folds witness the chosen E.
`trc_alg_link`, `trc_alg_loop`, `trc_alg_node` and `trc_alg_emission` all select
these same data. The node-to-index graph is a bijection onto `{0,1}`. The
remaining reference conditions hold under the stipulated empty-ledger and
source graph witnesses. This is the intended satisfying mapping.

**C2, swap with unchanged domain/range.** Exchange the full rows at `(0,1)`
and `(0,2)` in C1. The VC key set and closed-formula range are unchanged;
q1 and q2 are distinct constructor values. The revised exit clause requires
goal F, whereas the exchanged row has goal J. Its enumeration and premise
origins also fail. Exchanging just the formulas fails their exact chosen-E
sequent clauses. The old domain/range criterion alone could not detect this.

**C3, wrong direct/support.** Keep C1's formulas and IDs, but put `{0}` in
the exit row's direct field: `fol_value(I.direct,id,row.direct)` fails. Keep
direct empty and put `{0}` in support: exact `tr_support` from empty direct
and stage support requires empty support; additionally 0 is not earlier than
site 0. For a nonempty earlier ledger, omitting a direct row's recorded
transitive support likewise fails that exact relation. Merely being a
subset of earlier IDs is insufficient.

**C4, wrong occurrence association.** Keep C1's derivation and formula set,
but change the root node's derivation index to 0: its actual command/row
mismatch fails `trc_alg_node`, the root-last requirement and index bijection.
A compound node cannot select a different equal-valued prior row in place of
its path-indexed child: `trc_alg_link` checks that child's own index, command,
allocation, continuation, route and loop stack. Changing only an origin slot
to name another (path,rule) also fails `trc_alg_emission`. Duplicate source
occurrence identities at distinct paths fail the retained source graph's
injectivity. Authentication of the actual source spans/expression/context
binding remains an external premise, not a consequence of these shape checks.

**C5, equal-formula distinct occurrences.** Take `alg_if(T,L,L)` where L is
the C1 loop. Both loops have the same exit continuation F. Their exit rows
therefore both have the same q1 and `[J,fol_not(T)]`, at paths `Pair(0,0)`
and `Pair(0,1)`. Both IDs must remain in W.vcs and I.direct, and their premise
origins name different IDs. The two loop nodes (and their bodies) have
different derivation indices, routes and loop stacks. Removing either exit
row fails the rule-ID domain; sharing a derivation index fails the index
bijection. Closed formula values may coincide without merging occurrences.

**C6, measured loop.** For measure `{t}`, the recorded singleton fresh set
`{z}` selects C=`G union {z}`, the actual body normal/continue continuation
`J and (Nat(t) and less(t,free(z)))`, break continuation `J and n`, and the
pushed snapshot stack. Rule 3 is exactly `(G,{J,p},[J,p],Nat(t))`; rule 2 is
exactly `(C,{J,p,free(z)=t},[J,p,free(z)=t],body.precondition)`; rule 1 uses
G and n. Substituting a different snapshot in only the body, preservation
premises or stack fails the shared witnesses. Omitting rule 3 fails the ID
domain even if its formula equals another row's formula. Freshness against
the entire threaded allocation history is an additional required build invariant,
as described in [the refinement development](../../tracer/refinement.md).

## F2: necessary success conditions at call boundaries

**C7, wrong source request.** Let an otherwise admitted request have
`C.binding=expected` and the complete request stamp, but let
`C.reference.origins.request_identity <> expected.source_request`. Even
if `tv_reference_input` and a complete sound `tv_basis` hold, the ordinary
success consequent is false. The actual body returns `tv_blocked` at that
identity check. The same argument applies to `tv_algorithm`, using
`C.reference.input.earlier.origins.request_identity`; a complete
`trc_alg_basis` cannot replace that equality.

**C8, well-shaped S0 reference without independent authentication.** Stipulate
a C satisfying `tv_reference_shape(C)` with profile 0 and its exact S0 input
stamp, but let authenticated contain only the enclosing `tv_request_stamp(C)`.
The S0 input stamp is absent. `tv_reference_input` is false, so true from
`tv_reference` and Validated from `tv_check` would violate their contracts.
In the body, S0 generation refuses the missing stamp. Shape alone supplies
no independent input authentication.

**C9, resolved enumeration/failed mismatch.** With profile 1 and otherwise
well-shaped reference, supply only the resolved stamp for a different
I.enumerations or I.failed, while keeping the actual input fixed. The stamp
required by `tv_reference_input` contains the actual values used by the
resolved generation call, so is absent. The generation body's stamp gate
refuses it. A stamp for the four-tuple output, equal formula set, or another
ordering is insufficient. This control does not assert that the necessary
shape-plus-stamp predicate characterizes all of generation replay.

**C10, Algorithm comparison without generation authentication.** Stipulate an
otherwise admitted Algorithm comparison and include only its comparison
stamp. Omit `trc_alg_stamp(C.reference.input)`. Its Validated consequent is
false regardless of a well-shaped reference or full basis; `trc_algorithm`
refuses at its input stamp gate. This is independent of the enclosing stamp.

All stamp memberships above are mathematical premises supplied by an external
trusted association, not cryptographic checks. Consumption still requires
exact immutable association with the entire independently frozen expected
binding, C/P/R/input/output/background/maps/assignments, revisions, actual
runtime/codec and returned bytes. Actual P validity at each relevant stage
remains independent; these controls prove no source theorem or invocation
correctness. Unsupported/Blocked is a refusal, not evidence of invalidity.
