# Independent evidence regression drafts

ASSURE-03/v1 adds five **unexecuted** test entry Algorithms for the
[independent checker](../../checker/README.md). They return an empty failure
set on the intended normal path. No runtime/codec is selected, so these are
neither recorded accepted/rejected evidence nor mechanically checked proofs.
Five authored fixture/test files are syntax-clean with unchecked imports;
that observation does not execute imported Algorithms or validate their logic.

The independent expected outcomes come from the unchanged
[FOL-04 examples](../../formal/fol/evidence-examples.md), rule table and
[six-gate SAT contract](../../formal/fol/sat-evidence.md), not production
behavior or a solver verdict. The original **52 hand-reasoned groups and nine
open targets remain byte-identical**. These draft regressions expand particular
members of those groups; they do not count as execution or complete wire/A/I
coverage of all 52 groups.

| Entry / files | Independent expectations exercised |
| --- | --- |
| `ec_test_rup`, [rup.miz](rup.miz) | R01–R15/R17 decoded-data portions: complete add/delete/empty trace, initial empty, empty CNF, valid and wrong hint order, final unit, satisfied hint, early conflict, unavailable IDs, ID reuse, deletion formation, complementary/new-variable clauses, unknown tag, missing final step, suffix, resource limit and valid/invalid C0 permutations. A missing sequence key also refuses. |
| `ec_test_replay`, [replay.miz](replay.miz) | Complete F01/F02/F03 discharge/equality/universal proofs; wrong final goal, future parent, length mismatch and unused invalid row. F08–F22 controls include exact discharge, reverse weakening, whole-sequent simultaneous substitution, bad unused images, nested opening, eigenvariable leakage, wrong template/term/constructor and explicit False premise. F23 unknown tag refuses. |
| `ec_test_rule_table`, [replay.miz](replay.miz) | Every one of the 24 local rule branches, including ExE freshness/context. Parent judgments are stipulated **local side-condition inputs**, not complete derived proofs or truth receipts. Complete proof tests use `ec_replay` separately. |
| `ec_test_composition`, [composition.miz](composition.miz) | Exact C01 universal instance, Not polarity, complete D, encoding and RUP witnesses; C02–C07 missing/wrong instances, premise, atom/aux map, profile, root unit and ordered CNF. R16 forged U/Z refuses. Full request mismatch and absent evidence exercise the pure portion of C11/C12. All three request routes are included. Equality reflexivity also requires its ordinary replay D entry (N1). |
| `ec_test_encoding`, [composition.miz](composition.miz) | Exact False, repeated-child And/Or/Imp/Iff tables; distinct-operand implication and reversal negative; empty F/V/C0; distinct auxiliary IDs for repeated equal subtrees, with exact occurrence paths and postorder (N3). Not is covered by C01. |
| [fixtures.miz](fixtures.miz), [mutations.miz](mutations.miz) | Hand-authored finite signature, c/d, unary P, exact C01 F/D/C0/E/Z, and explicit field-by-field payload mutations. No solver-produced fixture or production export. |

The R17 controls reuse R01's compact records with two concrete permutations.
For `C0=[{-a},{a,b},{-b}]`, adding `{b}` assumes `-b`: hint 2 units `a`,
then hint 1 conflicts. Delete 2; adding empty uses hint 4 to unit `b` and
hint 3 to conflict. This is eligible because `ec_rup` reconstructs U/Z for
the supplied C0. For `C0=[{a,b},{-b},{-a}]`, the first hint 2 is already
satisfied under `-b`, so the strict ordered-hint profile refuses. These are
hand calculations against [the independent rules](../../formal/fol/sat-evidence.md#ordered-propagation),
not observed evidence execution. R17's immutable association requirement is
separate: a locally valid refutation cannot supply credit for a different
frozen problem. Existing C07/C11 composition controls exercise exact CNF and
request binding; their external invocation/authentication gates remain blocked.

Wire-only parts of F06/F13/R11/R13/R14/R15 (duplicate serialized entries,
negative RAT groups, token/overflow/truncation/newline/suffix checks) remain
blocked on the lossless decoder/runtime. Removing a decoded sequence key and
omitting a final record test mathematical incompleteness only; they are not
claimed byte-truncation tests. C08–C10 and the actual-return/invocation portion
of C11 require independent admission, complete coverage and authentic producer/
codec/runtime association. No A/I receipt, #19 integration or end-to-end check
is supplied. Changing a whole expected request is a pure binding test, not an
execution of those external gates.

To activate, bind the documented foundation/formation/substitution operations
to reviewed executable library artifacts and select the #18 lossless runtime/
codec. Invoke the five named Algorithms and record actual normal-return bytes,
full inputs, revisions, limits and results. Also exercise genuine supported SAT
proofs from their actual original CNF when available, treating generation and
conversion/trimming as untrusted. Do not mark these drafts executed or proved
from a text check, parser AST, ATP result or differential agreement.
