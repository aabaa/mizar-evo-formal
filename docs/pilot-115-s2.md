# S2 · First stops at 115 SubsetTrans assertions on #183 and #194

[Processor #30 assignment](https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7859081218) · [Formal #60 assignment](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7859085790) · [115 selections](pilot-115-s2.tsv) · [26 type stops](pilot-115-s2-types.tsv)

**Only [34488..34659](../tests/parsing/subsettrans/terms.miz#L564-L565) changed stage.**
Its five citations passed collection on #194, its 270 prerequisites passed,
and the selected assertion remained unproved. The same 11 sites passed
both versions. D5 already reads all 27 quantified citation lists that
stopped on #183. Of those, 22 now stop on a type restriction and four on
citation role.

**25 of the 26 type stops involve a direct use of the Structure argument
`I` in the selected formula.** The other selection, 15728, encounters a use
inside 12599. The two selections share one source expression. Preserve
the distinction between the record and its set-valued fields. Investigate
the prefix at 15728 separately from support for typed applications.

## Recorded outcomes

The [existing paired run][cross] used the 388-item parsing module in both
versions. S2 reclassified that record without running either processor
again. The final integration candidate remains unmeasured here. Each
selection is independent.

| Processor | Selected | Collected | Prerequisites passed | Selected proof passed | Selected proof rejected | Proof unreached |
|---|---:|---:|---:|---:|---:|---:|
| #183 · 53d49bb5 | 115 | 21 | 21 | 11 | 10 | 94 |
| #194 · cc91e16f | 115 | 22 | 22 | 11 | 11 | 93 |

The three success columns are successive stages. The last three columns
partition each row. All unreached sites stopped during collection, including
all three in `pilot_reference_terms`. The other 112 selections are in
`pilot_terms`. No collected site stopped in the preceding declarations.

* A pass requires exit 0, empty stderr and terminal `release accepted`.
  The [Kernel checks preceding declarations first][kernel-order].
  For each refusal the record also contains a passing control with the
  same declaration and proof sequence followed by a reflexive theorem.
  This locates `kernel.theorem.unproved` at the selected assertion.
* In the [site table](pilot-115-s2.tsv), `prereq_183` and `prereq_194`
  give the evidence and item count. `prefix/N` means a separate matched
  control (13 on #183, 14 on #194, including accepted 12247, 31118 and
  31790 on each). `release/N` means success of the enclosing release
  check alone (eight more on each). A dash means no candidate.
* In source order both versions first reject [11204..11303](../tests/parsing/subsettrans/terms.miz#L242-L243)
  by PilotCoordinates, accept 11308..11373, and first stop collecting at
  [11378..11584](../tests/parsing/subsettrans/terms.miz#L245-L247).
  That last site moves from the eight-reference list to its seventh entry,
  PcLeftDef. The four tracked starts retain one pass (31790) and three
  assertion refusals (11838, 18210 and 32207).

### First collection stops

| Processor | List | Outer formula | Type | Citation role | Uncited quantifier | Prior statement | Left binding | Import | Algorithm signature |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| #183 | 50 | 32 | 4 | 1 | 2 | 2 | 1 | 1 | 1 |
| #194 | 23 | 32 | 26 | 5 | 2 | 2 | 1 | 1 | 1 |

`stage_*` gives accepted, rejected or unreached. `first_*` uses
[#128's categories](pilot-115-stops.md#first-stops-on-183), including
`pass` and `assertion` for collected sites. `diagnostic_*` retains the exact
reason or `pass`. `at_*` locates the first collection obstacle, with a
dash for a collected site. Byte intervals are zero-based, half-open in
[terms.miz](../tests/parsing/subsettrans/terms.miz). The two file-and-line
entries point to [pilot_head](../tests/parsing/subsettrans/head.miz#L22-L27).
The selected text alone determines `by_count`.

**88 identical pairs of output streams, 27 changed first diagnostics.**
All changes coincide with the [#183 single-child test][old-list] giving way
to [D5's quantified list reader][list] (24 universal and three existential).
Only 23 nonquantified list failures remain. Of the 32 outer-formula
failures, 19 also have lists but stop before the reader.

| Change in the site table | Count | First stop on #194 |
|---|---:|---|
| `list-to-type` | 22 | `checker.operand-type` (19 universal, three existential). See the D5 rows in the [type table](pilot-115-s2-types.tsv). |
| `list-to-role` | 4 | `checker.definition.citation`. In source order, 11378 at [PcLeftDef](../formal/source/parsing.miz#L2554) (7th), 11589 at [PcTagDef](../formal/source/parsing.miz#L4711) (4th), 15360 at [PilotKeysDef](../tests/parsing/subsettrans/readings.miz#L14) (2nd), 30403 at PcTagDef (2nd). |
| `list-to-assertion` | 1 | 34488 reaches the Kernel with LibNatAddDef, PilotTraceDef, PilotRecurrenceDef, PilotUnitStep and PilotUnitTrace. The target is `fol_successor u, m` under the quantified addition hypothesis. Both exits are 1. |

The recorded diagnostics give the stages. The precise #194 collection
locations are a **source reconstruction**, using [#128's observations][original],
the unchanged input and the control flow below. The raw errors alone
do not identify the failing child. For example, the [citation loop][roles]
checks each entry in order. All four new role stops first encounter a
functor definition where the quantified route takes a public imported
predicate or [explicit theorem][theorem]. The existing named site 19886
requires a theorem and cites [PilotTokenWordsDef](../tests/parsing/subsettrans/projections.miz#L271).

## What the type check sees

All 26 affected #194 outputs include `references Ok(1245)` followed by
`collection checker.operand-type`. The [probe][probe] calls two different
checks. The [module check][module] has no selected range. The
[assertion check][window] supplies one plus terms to check as sets.
Neither a successful reference count nor a source signature proves a goal.

1. The resolver [orders occurrences by source position][order]. For a
   non-builtin application, the checker recovers [the declared result and
   parameters][signature]. A plain Structure yields the [original symbol][domain].
2. After arity, [lines 803–812][gate] reject a head in the selected range
   if **any formal domain** or **a recorded term result** differs from
   `BuiltinSet`. Both versions have this test. A predicate has a formula
   as its result and no entry in the term-result map. A citation label
   [skips this test][skip]. Built-in membership has its own domains.
3. The checker compares [actual operands][operands] only after all heads pass.
   That loop follows initializers, recovers the owner of a selector and
   checks its field and type. The isolated check never reached that loop
   for these 26. The actual types below come from the source, corroborated
   by the separate module check. No mismatch of actual and formal, absent
   field or non-set return explains a first stop here.

### Partition by the first offending expression

| Location and declaration | Existing | D5 | Total | Heads in the selected text, except the last row |
|---|---:|---:|---:|---|
| Local predicate | 2 | 16 | 18 | [pilot_nodes](../tests/parsing/subsettrans/terms.miz#L60-L66) ×4, [pilot_layout](../tests/parsing/subsettrans/terms.miz#L122-L130) ×5, [pilot_candidate_at](../tests/parsing/subsettrans/terms.miz#L134-L140) ×2, [pilot_target](../tests/parsing/subsettrans/terms.miz#L183-L191) ×5, [pilot_term_table](../tests/parsing/subsettrans/terms.miz#L218-L223) ×2 |
| Imported predicate | 0 | 5 | 5 | [pilot_provider_match](../tests/parsing/subsettrans/whole.miz#L35-L40), [pilot_client_match](../tests/parsing/subsettrans/whole.miz#L111-L116), [pilot_single](../tests/parsing/subsettrans/cursor.miz#L73-L78) ×2, [pilot_group_match](../tests/parsing/subsettrans/group.miz#L88-L99) |
| Imported functor | 1 | 1 | 2 | [pilot_child and pilot_children](../tests/parsing/subsettrans/cursor.miz#L61-L70), both returning `set` |
| Earlier assertion | 1 | 0 | 1 | 15728 reaches pilot_nodes in 12599 |
| Total | **4** | **22** | **26** | 25 distinct triggering spans |

In the [type table](pilot-115-s2-types.tsv), join `start` to the site table.
`first_span` encloses the predicate segment without its grouping parentheses
or the entire functor application. `expression`, `actuals`, `formals`,
`result` and `declaration` describe that occurrence, even for 15728.
Declaration paths are relative to [subsettrans](../tests/parsing/subsettrans/).
`window` is the range subject to the head restriction. `prior_excess`
identifies the earlier selection responsible for a first stop, if any.
For all 25 direct stops the window equals the selected interval.
The four pre-existing spans agree with the [#183 trace](pilot-115-stops.md#overlap-and-dependencies)
at 13460, 15728, 21853 and 25574.

* At every first occurrence the actual `I` and first formal are both
  `source.syntax.SrcInput`. All remaining arguments and formals are
  `set`. The [Algorithm header](../tests/parsing/subsettrans/terms.miz#L227-L240)
  supplies I, C, L, o and s. Quantifiers introduce set variables.
  In 14238 and 14965, u is quantified and [src_term](../formal/source/syntax.miz#L9)
  and [src_var](../formal/source/syntax.miz#L64) return sets.
* In the loops [u starts at fol_zero](../tests/parsing/subsettrans/terms.miz#L341-L343)
  and [advances by pc_add](../tests/parsing/subsettrans/terms.miz#L576-L577).
  At 20843, g and a are quantified. At 28569 they are the local
  [group](../tests/parsing/subsettrans/terms.miz#L419-L420) and
  [anchor](../tests/parsing/subsettrans/terms.miz#L467) reads. The same g
  occurs at 28990 and 29765. [fol_zero](../formal/fol/syntax.miz#L9),
  [pc_add](../formal/source/parsing.miz#L2017) and [pc_get](../formal/source/parsing.miz#L3128)
  all return sets. Type agreement supplies no equality across iterations.
* `argument_fields`, `goal_fields` and `declaration_fields` list the
  distinct direct selectors on I inside the triggering expression, the
  selected formula and the triggering declaration body respectively.
  They exclude transitive calls. A dash means none. Ten selected formulas
  mention fields. Only [28990](../tests/parsing/subsettrans/terms.miz#L486-L489)
  has a field inside the first offending expression. Argument 2,
  `I.source_bytes`, matches B of type set. Argument 1 is the record.
* Seven goals contain ten more applications taking I after the first.
  `later_in_goal` gives their names and byte starts. For example,
  [25574](../tests/parsing/subsettrans/terms.miz#L439-L444) stops at
  `pilot_child(I, parent, fol_zero)` before pilot_prefix_match or
  pilot_group_match. At [29765](../tests/parsing/subsettrans/terms.miz#L496-L499)
  pilot_group_data takes a set projection. The first offending application
  is the nested `pilot_children(I, g)` at 29888..29908.

### Why 12599 and 15728 meet at 12626

| Selection | Dependencies and first stop |
|---|---|
| [12599..13067](../tests/parsing/subsettrans/terms.miz#L262-L267) | On #183 the 18 citations stop at 12719..13066. On #194 the quantified window starts at 12599. The antecedent `pilot_nodes I, C, K` at 12626..12645 takes the input, C and the bound K. The consequent uses last, K, I.nodes and count. Both ghost constants come from I.nodes. No preceding assertion supplies this head. |
| [15728..15799](../tests/parsing/subsettrans/terms.miz#L300) | Both versions take the named route. [pilot_unambiguous](../tests/parsing/subsettrans/readings.miz#L45-L49) expects three sets and yields a formula. V comes from [pilot_keys](../tests/parsing/subsettrans/readings.miz#L12-L17) on I.nodes and count. I.nodes and I.tokens are the other two sets. The 11204..15799 window also contains 19 earlier assertions. Its first offending head is the same occurrence at 12626. |

The [suffix walk][suffix] is empty for quantified goals. The collector
still [checks possible writes][window], including loop writes. A named goal
can include preceding siblings. At 15728 the head scan includes 14
applications with a Structure argument in eight earlier assertions. No write connects
12599 to 15728. The later [claim replay][claim] can use only a resolved
single citation from such an assertion. The 18-citation 12599 cannot
supply one. The scan therefore reaches beyond the dependencies this
route can replay. It fails before [import dependency collection][deps].
Sharing I does not itself establish an earlier proof dependency.

The [#183 controls](pilot-115-controls.tsv) isolate this effect. U5
substitutes the passing N1 goal at 15728 and still hits type. P5 blanks
only 12599..13067 and still hits type (the next source occurrence is
13102). P6 blanks 12599..15728, P4 blanks 11204..15728, and U7 moves
the goal to 11308. All three expose a citation stop. PilotUnambiguousDef
names a predicate on a route that requires a theorem. These edits have
no #194 measurement in S2.

## Guard and owner checks to retain

At the [specification pin](upstream-spec.md), [§3.4][types] separates
Structures from sets. [§5.8][guards] requires a Structure predicate and
guards the result of a selector by the receiver's type. Here
`is_SrcInput(I)` in `required_guard` denotes that type premise. The
[semantic predicate src_input](../formal/source/syntax.miz#L561-L577)
imposes further conditions. The type premise alone cannot supply them.

The [nine fields](../formal/source/syntax.miz#L547-L559) belong to
`source.syntax.SrcInput`, all with result `set`. In declaration order
source_bytes, tokens and nodes have zero-based indices 2, 5 and 6.
A later [checkpoint read][read] can bind the original owner to the current
value, add its domain as an implication premise and select a field by
that owner's layout. The [Kernel][kernel-guard] checks the receiver,
member and instantiated application guards. These are requirements for
the 26 stopped selections. None produced a candidate to inspect.

**Recorded positive and negative controls, outside the type-stop count**

| Evidence | Observation and boundary |
|---|---|
| [#183 at 11308](pilot-115-controls.tsv#L2-L17) | Q1 passes. T1, `assert for S being set holds (pilot_nodes I, C, S) by PilotExactDomain;`, has only one citation and stops at type. T2, `assert for S being set holds (pilot_exact I.nodes) by PilotExactDomain;`, collects and returns `kernel.theorem.unproved`. These isolate the head restriction. T2 has no separate prefix control. |
| [12247..12424](../tests/parsing/subsettrans/terms.miz#L257-L258) on both processors | The recorded candidate starts with `Implies(App(183, [Var(2929)]), …)`. Both `Select(183, [], 6, Var(2929))` and the index-5 selection use the same receiver. Slot 183 here denotes SrcInput. [PilotChildList](../tests/parsing/subsettrans/reach.miz#L36-L39) takes sets. Release passes. |
| [Paired miniature at 148][cross] | The same assertion passes in the reduced graph. Substituting p for C0 in the conclusion or dropping the src_links hypothesis gives a selected refusal. Even `ctrl-no-guard` retains the SrcInput type premise. Dropping the citation stops collection. Damaging the producing proof stops an earlier theorem. |

## Candidate changes for separate review

Counts measure exposure to a first check. They give no estimate of
additional proofs.

1. **Keep set checks where the representation assumes sets.** Preserve
   [set binders][binders], [the extra set operands][extra], and the
   [actual-versus-expected check][operands]. Require a set for a set slot,
   including results used there, and keep write validation and [old-state
   reads][state]. A Structure in a set slot, a set in a Structure slot,
   an unrelated same-named type or a missing field must still fail.
   The [reference controls][negatives] and [same-spelling field and stale
   value controls][versions] are existing regression designs, unrun here.
   In particular, [primitive guards][primitive] both lower to `True`
   while the static types `object` and `set` remain distinct. Keep the
   non-set result restriction until the result domain can be carried
   and checked. Neither of the two functor sites needs that restriction lifted.
2. **Separate matching typed arguments from set-only abstraction.** For
   the 23 direct predicates investigate an exact Structure parameter
   match with a checked domain guard on the same binder and version.
   Keep the 18 local heads separate from the five imports. [Dependency
   selection][deps] excludes the entry module and [slot lookup][slot]
   requires a replayed declaration. Local uses need their own checked
   earlier declarations. For the two functors, also require the declared
   set result and an admissible definition. The [definition reader][def]
   separately restricts Structure parameters on non-predicates.
   Removing the signature test globally would leave these obligations open.
   For a future negative pair, change only T1's first argument to
   `I.nodes`, or only T2's argument to `I`. The first loses the required
   owner, the second loses the required set. Both must fail even if the
   original T1 progresses. These two mutations are proposals only.
3. **Limit the assertion-specific restriction to contributing expressions.**
   For 15728 test a narrower scan of eligible claims and necessary state
   changes. Preserve module reference checking, visibility, scope, write
   history and prerequisite closure. Vary an irrelevant multi-citation
   predecessor separately from a required write or a damaged producer.
   Keep 12599 as a direct-use control.
4. **Keep citation eligibility independent.** `citation_risk` records the
   first syntactic concern as one-based position, reason and label. The
   [role rules][roles] flag a local label first in 13 selections, an imported
   functor first in three and an imported predicate on the named route
   once. A dash in nine means none of these patterns. These are static
   risks within the 26. They add zero observations to the five recorded
   role failures. Preserve [every occurrence][kernel-cite] and the
   [whole formula at its program point][assert]. No second implementation
   of quantified lists is needed.

## Inputs and reproducibility

| Role | Commit | Tree |
|---|---|---|
| Formal base after [#128](https://github.com/aabaa/mizar-evo-formal/pull/128) | `38eacaa5c5b0d0e5cd90549d68f90f17acc6055d` | `878486b7010a9621962c23407bd82a89c144c450` |
| Formal in the [paired run][cross] | `e9c91ba79614befdf6c6377a54612ccd5848b903` | `66b007b30d77c607e6ec24947b65343a3bed2ec1` |
| B · [processor #183](https://github.com/aabaa/mizar-evo/pull/183) | `53d49bb51143d03f3f692177904b2c00d81f3b2e` | `9fcdbb89005f3d79fee5376e82c4e9dc618cc8da` |
| A · [processor #194](https://github.com/aabaa/mizar-evo/pull/194) | `cc91e16f3d1763c7cc6a31c94e0a48940d32efcd` | `1930ccd4c6728783d5913162a040ebbd4e8ee4c1` |

The [#125 integrated input][input] uses edition 2026. S2 compared all
31 archived Mizar sources with the Formal base and rebuilt the file
manifest hash in memory. The 417-item variant, historical 176 trials
and altered inputs are excluded. The 36 shared unmodified #108 sites
occur once in each 115-site column.

| Input | SHA-256 |
|---|---|
| integrated.files | `7febb48779a34832314bc9a8ca9c877ac878717d3ddfeb4fa2b4557bccffb7f9` |
| [parsing.miz](../formal/source/parsing.miz) | `52e3411d5ee5ca74653477a9a099469b2637a6c62a126fdcdf843ff7f8464076` |
| [terms.miz](../tests/parsing/subsettrans/terms.miz) | `5cbaadff028c8eefe2a8c667df1032a2945d99e54a314b83a8ff2c783cafc384` |
| [Preserved #183 expectations][inventory] | `12847e85e49f3e86290e9a7895a31a7a4cd69aee1447873489c621e37f4093f1` |
| [Archived current.tsv][cross] | `d0d88928923dfbc0d555acc9a23011053579b01fe1bcd63fdc3803b0a6b886d6` |

S2 used Python 3.12.3 to match the [#128 table](pilot-115-stops.tsv)
by span to the [#183 inventory][inventory], the source bytes and the
paired record. Each `cross_id` selects the original command and streams.
For both sides all 115 stdout and stderr hashes and exits matched.
The 27 matched prefix controls across the two versions were checked
against `prefix.tsv` and `prefix-extra.tsv`, including identical bytes
through the last preceding proof. Controls use [#128's edit rules](pilot-115-stops.md#reading-and-replaying-the-controls)
and the separate [12 paired cases][cross]. The raw files are local,
unsigned records. The published position lists and the following check
allow a reader to recover the paired summary digest from Git alone.

<details>
<summary>Reconstruct the archived current.tsv digest from the Formal root</summary>

The [historical probe][probe] printed the same header on each side.
Unchanged rows share stdout hashes. For a changed collection stop the
only remaining line is the collection reason. For 34488 the recorded
#194 stdout hash is supplied below. This checks the join and recorded
outcomes. Localization requires the separate source analysis above.

```sh
python3 -B - <<'PY'
from pathlib import Path
import csv, hashlib

def rows(path):
    with open(path, encoding="utf-8") as f:
        return list(csv.DictReader(f, delimiter="\t"))

def digest(data):
    return hashlib.sha256(data).hexdigest()

p = Path("tests/parsing/subsettrans")
src = (p / "terms.miz").read_bytes()
graph = "7febb48779a34832314bc9a8ca9c877ac878717d3ddfeb4fa2b4557bccffb7f9"
old = rows(p / "comparison/pilot-115.tsv")
new = rows("docs/pilot-115-s2.tsv")
assert len(new) == len(old) == 115
stage = dict(accepted="accepted", rejected="assertion", unreached="collection")
buf = bytearray()
for r, base in zip(new, old, strict=True):
    b, e = r["start"], r["end"]
    text = src[int(b):int(e)]
    assert (b, e, digest(text)) == (base["start"], base["end"], base["assertion_sha256"])
    assert r["assertion_sha256"] == digest(text)
    assert (r["stage_183"], r["diagnostic_183"]) == (base["stage"], base["result"])
    line = [r["cross_id"], b, e, digest(text), digest(src), graph]
    for v in ("183", "194"):
        why = r["diagnostic_" + v]
        err = b"" if why == "pass" else f'Error: "{why}"\n'.encode()
        out = base["stdout_sha256"]
        if v == "194" and r["change"] != "same":
            if b == "34488":
                out = "b9f92284c95a112200675aaa9ae806754ff6f644fc0c9c2d16823345b739722b"
            else:
                header = f"tests.parsing.subsettrans.terms {b}..{e} ".encode()
                out = digest(header + text + f"\nreferences Ok(1245)\ncollection {why}\n".encode())
        line.extend([stage[r["stage_" + v]], why, "1" if err else "0", out, digest(err)])
    buf.extend(("\t".join(line) + "\n").encode())
assert digest(buf) == "d0d88928923dfbc0d555acc9a23011053579b01fe1bcd63fdc3803b0a6b886d6"
print(len(new), digest(buf))
PY
```

</details>

S2 is an unsigned investigation. No change to definitions, code, the
[signed baseline][input], [#127 regression evidence][signed],
pin `22d63fd0673b9b00e589ef4c363f67ca350277ec`,
TCB, axioms, inference rules or acceptance policy. No additional local
or linked theorem credit. Loop 0/3 and normal return 0/2 are carried
forward without measurement. No strict execution, independent R generation,
integrated P ⇒ R validation, M1c/G3 decision or independent audit.

[original]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7858938080
[cross]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7857933628
[input]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7850566142
[signed]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7858242083
[inventory]: ../tests/parsing/subsettrans/comparison/pilot-115.tsv
[probe]: https://github.com/aabaa/mizar-evo-formal/blob/e9c91ba79614befdf6c6377a54612ccd5848b903/tests/parsing/subsettrans/comparison/application.sh#L13-L80
[types]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md#L130-L151
[guards]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md#L341-L360
[state]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L257-L269
[assert]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L643-L649
[old-list]: https://github.com/aabaa/mizar-evo/blob/53d49bb51143d03f3f692177904b2c00d81f3b2e/crates/mizar-checker/src/source_sequent.rs#L4313-L4319
[order]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-resolve/src/imports/interface.rs#L1052-L1069
[module]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L476-L490
[domain]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L520-L532
[extra]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L582-L587
[skip]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L639-L654
[signature]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L655-L802
[gate]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L803-L813
[operands]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L815-L913
[binders]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L2518-L2546
[primitive]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L2984-L3017
[def]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L3631-L3648
[suffix]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L4237-L4264
[list]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L4323-L4337
[window]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L4338-L4386
[roles]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L4400-L4420
[deps]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L4443-L4455
[slot]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L4470-L4481
[read]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L4491-L4532
[claim]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L4533-L4551
[theorem]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-checker/src/source_sequent.rs#L4674-L4687
[kernel-order]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-kernel/src/checker.rs#L5332-L5357
[kernel-guard]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-kernel/src/checker.rs#L5509-L5607
[kernel-cite]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-kernel/src/checker.rs#L5705-L5764
[negatives]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-test/tests/module_imports.rs#L3184-L3254
[versions]: https://github.com/aabaa/mizar-evo/blob/cc91e16f3d1763c7cc6a31c94e0a48940d32efcd/crates/mizar-test/tests/module_imports.rs#L1477-L1504
