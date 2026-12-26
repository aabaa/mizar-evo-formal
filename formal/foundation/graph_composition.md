# Functional graph composition for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

**Trial 08 checked five new proof rows in a linked comparison.**
For graphs R on A and S on B with range(R) ⊆ B, the witness T is a
graph on A. For every x ∈ A and every set z,

    (x,z) ∈ T  ⇔  ∃ y. fol_value(R,x,y) ∧ fol_value(S,y,z).

No product, output graph, enumeration or codomain is required as input.
With a supplied C containing range(S), the same construction works in
A × C. No finiteness assumption is used in either construction.

| Row | Result in the [proof suffix](graph_composition.miz) |
| --- | --- |
| 104 | [PlanCompositionAt](graph_composition.miz#L4-L110) proves totality and functionality at x from a row R(x,y) and totality and functionality of S at y. |
| 105 | [PlanCompositionGraph](graph_composition.miz#L113-L194) obtains that y and checks the whole graph on A, including shape for arbitrary objects. |
| 106 | [PlanComposition](graph_composition.miz#L198-L276) gives one witness with exact object membership, value equivalence, finite map consequence and two uniqueness steps for supplied C. |
| 107 | [PlanCompositionImage](graph_composition.miz#L279-L282) identifies membership of a set in the second projection with existence of a FOL row. |
| 108 | [PlanCompositionRange](graph_composition.miz#L286-L325) constructs T with C = range(S) and spells out the pair law above. |

## Argument and limits

[The graph definition](../fol/syntax.miz#L213-L229) requires set members
of A, pair shape with keys in A, totality, and functionality. The existing
[second projection](../../checker/rup_transition.miz#L4999-L5003) uses
[an object-level Kuratowski pair](../../checker/rup_transition.miz#L3645-L3655).
Row 107 bridges it to [fol_pair](../fol/syntax.miz#L25-L28).
The range inclusions are object-wise [fol_subset](../fol/syntax.miz#L179-L183).
The graph shape excludes non-pair junk and supplies set coordinates.

Take the existing separation term_composition(A,C,R,S) in lib_grid(A,C).
The grid's two coordinates are bounded by A and C. For x in A choose
R's value y. It belongs to B, so S supplies a unique value at y. It
lies in C, and the corresponding pair survives separation. Every path
from x uses that same y by functionality of R. Functionality of S now
identifies any two outputs. The grid alone gives shape, even for objects
whose coordinates were not supplied. The path law on A needs no z ∈ C
guard because the last edge witnesses range membership.

In 106, every U containing the path outputs on A × C receives every
T row on A. If U is a graph on A, [PlanGraphEquality](https://github.com/aabaa/mizar-evo-formal/blob/1813c8f2d6a44496e953a1aa2c1809c8872811c6/formal/foundation/map_remove.miz#L531-L562)
then gives T = U. These are separate checked conjuncts. Applying them
to another exact graph, including one using a different adequate bound,
is an informal specialization. Row 108 checks existence and membership
directly. For its uniqueness use 106 at C = range(S), whose reflexive
bound is also checked in 108. Empty A forces the empty graph. Different
keys may share an output. If [A is finite](../fol/syntax.miz#L237-L244),
106 gives [lib_map(T,A)](collections.miz#L87-L91) for this same T.
There is no claim that an arbitrary Cartesian product is finite.

## Overlap and proof inputs

* [Base relations](https://github.com/aabaa/mizar-evo-base/blob/e419910f8a58f92c0c7420d4f590928d734a0b76/foundation/src/relations.miz#L20-L31)
  provide product and range. [CompositionEdge and CompositionUniqueness](https://github.com/aabaa/mizar-evo-base/blob/e419910f8a58f92c0c7420d4f590928d734a0b76/foundation/src/relation_composition.miz)
  use supplied relations satisfying the composition law. CompositionFiber
  constructs the reachable outputs for one starting object. No Base import.
* [Prefix and lookup](collection_lemmas.miz#L86-L188) and
  [restriction](graph_restriction.md) concern existing rows. The
  [Base comparison](base_graph.miz#L26-L49) uses a product cut for domain
  projection. [Substitution composition](../fol/binding.miz#L276-L290)
  transforms terms. None supplies this general graph. The open
  PlanGraphExtensional and PlanFiniteProduct are absent from the input.
* Formal #39 B case 49 already separated paths and proved the cell and
  fixed-intermediate laws. Its ModelCompositionGraph requires a graph
  of tuples and a function interpretation table. Only lines 202–260
  enter here, with both proof bodies checked again as dependencies of
  new inputs. The candidate was uncommitted on Formal
  `3f6049c38bcc1c53996f08cbd461dde7bcb62a5f` (#262).
  Its model_term_tables.miz SHA-256 is
  `b25e93146cbdd1885af0aada8de011106c640e754f739eaabc048327fe9c5873`.
  The [exact excerpt](#candidate-excerpt) is included for reproducibility.

## Trial 08 source map

ASSURE-06/v1 Q/X-DATA over FOL-01/v1 and LIB-01/v1.
Formal parent `5436a9a480696af30d543a9dfe277882ed62aaa4`.
[Language pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, §§10.3, 13.4, Chapters 14 and 16,
with the [predicate notation caveat](README.md#authority-and-reuse).
Use fixed/vocab07/package unchanged, including [syntax.miz](../fol/syntax.miz)
lines 1–351. Add the complete parent [integers](integers.miz) and
[collections](collections.miz) under src/foundation. Concatenate the
following slices without separators into src/foundation/graph_composition.miz.
Lines are inclusive. Byte offsets start at zero and exclude the end.

| Source | Lines | Source bytes | Entry bytes |
| --- | --- | --- | --- |
| [#213 map_remove](https://github.com/aabaa/mizar-evo-formal/blob/1813c8f2d6a44496e953a1aa2c1809c8872811c6/formal/foundation/map_remove.miz) | 3–4 | 138–174 | 0–36 |
| Same, pair and grid | 7–26 | 298–855 | 36–593 |
| Same, through PlanGraphEquality | 410–563 | 13559–18520 | 593–5554 |
| checker/rup_transition.miz | 3645–3656 | 113869–114160 | 5554–5845 |
| Same, ec_image | 4999–5004 | 154289–154461 | 5845–6017 |
| [#262 model_table](https://github.com/aabaa/mizar-evo-formal/blob/3f6049c38bcc1c53996f08cbd461dde7bcb62a5f/formal/fol/model_table.miz) | 324–329 | 10651–10792 | 6017–6158 |
| [#262 model_environments](https://github.com/aabaa/mizar-evo-formal/blob/3f6049c38bcc1c53996f08cbd461dde7bcb62a5f/formal/fol/model_environments.miz) | 205–210 | 6638–6781 | 6158–6301 |
| #262 model_table | 867–873 | 30618–30836 | 6301–6519 |
| #39 B model_term_tables | 202–260 | 7084–9076 | 6519–8511 |
| graph_composition.miz | 1–325 | 0–11767 | 8511–20278 |

Entry SHA-256 `562a92b198bab6574236b9fcd46a831774eb4b218aedd260aed3db7ee4d034c4`.
Rows 86–88 give the code and grid, 89–93 the transfer and equality proof,
94–96 the image, 97–99 the pointwise predicates and singleton, 100–103
the prior separation and two laws. No open theorem or proof receipt enters.

## Unsigned author observations

The fixture identifies comparison processor
`8e2656332727cea9d1db689732bab06e8b6cd202`. Prebuilt fixed/imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
Each fresh package used the fixture environment on dev-linux3, Cargo bin
prepended to PATH, offline Cargo, one build job, one thread and GPUs disabled.
With FIXED the absolute fixed directory, the command from each package was

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.graph_composition indexed </dev/null
```

| Trial | Observation |
| --- | --- |
| 01–02 | Standalone value proofs stopped at intake, first with quantified assumptions, then with an image bound. No standalone result. |
| 03–04 | Fixed intermediate proof unproved, then checked after projecting smaller premises (105 items). |
| 05 | General graph checked with model_lookup bundling totality and functionality (106). |
| 06–07 | Combined witness unproved. Keeping term_path in the value law and separating transfer from equality checked (107). |
| 08 | Range bridge and graph without supplied C checked with the preceding results (109). |
| 09–17 | Nine invalid variants collected 109 each and were unproved. |

Passes exited 0 with Kernel schema 1, zero registration views and empty
stderr. Only 08 counts. Intake means exit 1 with
`subset.source.unsupported_or_inconsistent` before a collection count.
Unproved means exit 1 with `kernel.theorem.unproved`. Neither diagnostic
locates a proof step. All 17 packages, maps, exact edits, raw streams and
invocations are retained in the outer evidence/author record.

Hand counterexamples for the invalid variants use distinct set codes 0, 1, 2.
Unless specified, take R = {0 ↦ 1}, S = {1 ↦ 2}, A = {0}, B = {1}, C = {2}.

* 09 drops coverage in B. Take B and S empty. No output exists at 0.
* 10 drops coverage in C. Empty C cuts out the required row.
* 11 allows self-transfer. The rival {0 ↦ 0} differs at 0.
* 12 takes a disjunction in the cut. Add 0 to C. The grid now includes
  the spurious pair (0,0).
* 13 reverses the path. S has no row at 0.
* 14 requires a map on B. The exact domain is A.
* 15 assumes only existence at 1. Add 1 ↦ 0 to S and 0 to C.
  Both outputs survive.
* 16 assumes S is a graph on A. Take S = {0 ↦ 2}. There is no row at 1.
* 17 uses the first projection. 2 is an output of S and is absent as a key.

No standalone local or normal package check, original target closure,
independent audit, pilot execution, R generation or P ⇒ R validation.
No change to original definitions, axioms, signatures, Kernel, TCB, pins
or qualification. Foundation consistency, MML correspondence and #39
remain open. All HOLD and previous stop decisions remain in force.

## Candidate excerpt

The following is the unchanged uncommitted dependency, including the blank
line after the final proof. Its SHA-256 is
`e066e999df9e121df75800af5ec846c3aee4671846001a391904565bada4b0f2`.

```mizar
definition
  let Q, T, x, v be set;
  private pred TermPathDef: term_path(Q, T, x, v) means
    ex r being set st fol_value(Q, x, r) & fol_value(T, r, v);
end;

definition
  let C, D, Q, T be set;
  private func TermCompositionDef: term_composition(C, D, Q, T) -> set means
    for z being object holds z in it iff z in lib_grid(C, D) &
      (ex x, v being set st z = lib_code(x, v) & term_path(Q, T, x, v));
end;

theorem ModelCompositionCell:
  for C, D, Q, T, x, v being set holds
    (fol_value(term_composition(C, D, Q, T), x, v) iff
      x in C & v in D & term_path(Q, T, x, v))
  by FolValueDef, TermCompositionDef, LibGridDef, FolPairDef, LibCodeDef, LibMembersDef;

theorem ModelCompositionPath:
  for C, Q, T, x, r, v being set st fol_graph(Q, C) & x in C & fol_value(Q, x, r)
  holds (term_path(Q, T, x, v) iff fol_value(T, r, v))
proof
  let C, Q, T, x, r, v be set;
  assume Input: fol_graph(Q, C) & x in C & fol_value(Q, x, r);
  Forward: (term_path(Q, T, x, v) implies fol_value(T, r, v))
  proof
    assume Path: term_path(Q, T, x, v);
    Found: (ex s being set st s in model_holder(s) & fol_value(Q, x, s) & fol_value(T, s, v))
    proof
      thus thesis by Path, TermPathDef, ModelHolderDef;
    end;
    Each: (for s being set st s in model_holder(s) holds
      (fol_value(Q, x, s) & fol_value(T, s, v)) implies fol_value(T, r, v))
    proof
      let s be set;
      assume Guard: s in model_holder(s);
      assume Other: fol_value(Q, x, s) & fol_value(T, s, v);
      Same: (s = r)
      proof
        thus thesis by Input, Other, FolGraphDef;
      end;
      thus thesis by Other, Same;
    end;
    thus thesis by Found, Each;
  end;
  Back: (fol_value(T, r, v) implies term_path(Q, T, x, v))
  proof
    assume Row: fol_value(T, r, v);
    Witness: (ex s being set st fol_value(Q, x, s) & fol_value(T, s, v))
    proof
      take r;
      thus thesis by Input, Row;
    end;
    thus thesis by Witness, TermPathDef;
  end;
  thus thesis by Forward, Back;
end;

```
