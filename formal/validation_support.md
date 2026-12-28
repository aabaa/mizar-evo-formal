# When two row tables disagree on support

[TvSupportDifference](validation_support.miz) passed an isolated linked
comparison for [#56](https://github.com/aabaa/mizar-evo-formal/issues/56).
For two tables O and P with the same direct keys D and supports K and T,
a set k belongs to K but not T **exactly when** all three conditions hold.

* k is outside D.
* Some row of O at a key in D records k in its dependency field L.
* No row of P at a key in D records k in L.

[TrSupportDef](source/proof_obligations.miz#L65-L74) supplies both coverage
equivalences. The new comparison predicate `tv_row_dependency` names its
second disjunct verbatim up to whitespace. It binds all six witnesses,
including origin. It does not assert a unique source or authenticate it.
The proof specializes both equivalences at the same k and uses propositional
reasoning. It needs neither a ledger nor previously proved theorems.

**Connection by hand.** Take O as production and P as reference. In
[TvAlignmentDef](validation.miz#L155-L169) each production row has a
reference row at the same key with the same G, L and origin. That row
would contradict the last condition. Thus, for a shared direct set,
production support cannot exceed reference support. In particular the
[side-direct reads](source/staged_origins.miz#L142-L155) use a shared
table under alignment. Instantiating those typed calls, proving the reverse
direction and establishing stage validity are outside this check.

[Row decoding](https://github.com/aabaa/mizar-evo-formal/pull/266),
[paired reads](https://github.com/aabaa/mizar-evo-formal/pull/281),
[premise cover](https://github.com/aabaa/mizar-evo-formal/pull/338),
[goal choices](https://github.com/aabaa/mizar-evo-formal/pull/339) and
[direct key inclusion](source/support_direct.md) do not compare the two
dependency contributions. [#267](https://github.com/aabaa/mizar-evo-formal/pull/267)
concerns SRC-01 child order. No result from those checks was replayed.

## Fixed comparison and controls

Formal `298569dfad8bab33b068f0ebcd1e348c48676bd5`, TR-05/v1 and SRC-06/v1.
The [pin](../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`.
See pinned [predicate definitions](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md)
and [proofs](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md).
Used the existing development comparator
`b909a5faba5cb31877c17e0d6f6359db3972eb55` with the
[recorded build, environment and command](source/resolution_witness.md#fixed-comparison-evidence)
verbatim in each fresh package, CPU 6, CPU limit 55 s, wall limit 59 s,
2 GiB address space. Binary SHA-256
`d4f752059d3ae98b2dff32e336921e0898db7e2ed8a49cb0fcd8860c8b4df03d`.
No rebuild, change of axiom, pin or admission. No standalone local check,
full imports, execution, R generation or P ⇒ R validation. All
[eleven targets](validation_lemmas.miz) remain open.

Each package used [these manifest, lock and lib.rs bytes](source/support_direct.md#inputs-and-prior-evidence)
and three Mizar sources. Commands below specify input construction only.
Each distinct entry ran once. Preserve the stopped case without retry.

```sh
# All three, under src/source/proof_obligations.miz
{ echo 'import ..fol.syntax;'; sed -n '13,17p;65,74p' formal/source/proof_obligations.miz; }

# original, under src/fol/syntax.miz
sed -n '8,18p;24,27p;29,51p;161,163p;172,204p;213,244p' formal/fol/syntax.miz
# original, under src/source/translation_examples.miz, body below
{ echo 'import ..fol.syntax, .proof_obligations;'
  sed -n '39,44p' formal/source/translation_examples.miz
  sed -n '64,65p' formal/source/translation_examples.miz | sed 's/^open //;s/;$//'
  cat body
}

# gap and missing, under src/fol/syntax.miz
sed -n '8,10p;24,27p;172,204p;213,244p' formal/fol/syntax.miz
# gap, under src/validation_support.miz
cat formal/validation_support.miz
# missing, same path, one deletion in the conclusion
sed '15s/not k in D \& //' formal/validation_support.miz
```

With D = {1}, let both tables store a row at 0 with empty dependencies.
At 1 let O record {0} and P record ∅. Use G = A = p = 0 and the key
as origin throughout. Then K = {0,1}, T = {1} and the difference is
witnessed by 0. For the negative control change D to {0,1}. Both
supports now equal D, though only O contributes 0 via a row. This refutes
the variant omitting the outside-D condition. These are hand cases.

| Entry | UTC on 2026-12-28 | Definitions + theorem in source | Exit | stderr |
| --- | --- | --- | --- | --- |
| original | 19:58:23.479442343–19:58:23.965729081 | 22 + 1 | 1 | first line below |
| gap | 20:00:57.286799088–20:00:57.735051794 | 13 + 1 | 0 | empty |
| missing | 20:01:02.130612109–20:01:02.543086165 | 13 + 1 | 1 | second line below |

All stdout empty. Each nonempty stderr ends with one LF. The CLI reports
package status without per-item receipts.

```text
cargo mizar: formal: source.translation_examples: kernel.theorem.unproved
cargo mizar: formal: validation_support: kernel.theorem.unproved
```

Entry SHA-256 in run order

```text
5a67d2f0e16eb36df6f044eb679aafe8d1cd49bcd42d675f82f917db097056bb
2a75c5684e669e39e0129b7d2d886ee4915d786db22885b919d72ca312b6da7c
fe11c4e2e03f4f8a9fc72072897299a80351c2dea298c43113bcd91dfa728675
```

A separate read-only author check matched 33/33 manifested files
(six inputs, start, end, exit, stdout and stderr per package). It selected
definition blocks by name from Git, compared the predicate arm and the
original statement, checked the sole mutation and read the raw streams.
The first audit script stopped on an unnamed block before checking the
files. The corrected selector skips blocks without a named predicate or
functor. No comparator rerun. Shared binary and captures cannot exclude
build or capture errors. Independent reviewer sign-off remains pending.

## Stopped original proof body

[TrNoInventedSupport](source/translation_examples.miz#L39-L65) remains
open. The second row forces 0 into support, while {1} omits it. The
diagnostic does not localize a failing step. The proposed exclusion of
0 from {1} overlaps the stopped AL singleton route. No repair or control
on this branch. The following LF-terminated body preserves the failed input.

```mizar
proof
  Dependency: (ex d, G, A, p, L, origin being set st d in {fol_one} &
    fol_value(tr_demo_two(fol_false), d, tr_row(G, A, p, L, origin)) & fol_zero in L)
  proof
    Stored: (fol_pair(fol_one, tr_row(fol_zero, {fol_false}, fol_false, {fol_zero}, fol_one)) in
      {fol_pair(fol_zero, tr_row(fol_zero, fol_zero, fol_false, fol_zero, fol_zero)),
       fol_pair(fol_one, tr_row(fol_zero, {fol_false}, fol_false, {fol_zero}, fol_one))})
    proof
      thus thesis;
    end;
    take fol_one, fol_zero, {fol_false}, fol_false, {fol_zero}, fol_one;
    thus thesis by Stored, TrDemoTwoDef, FolValueDef;
  end;
  Required: (for K being set st tr_support(tr_demo_two(fol_false), {fol_one}, K)
    holds fol_zero in K)
  proof
    let K be set;
    assume Support: tr_support(tr_demo_two(fol_false), {fol_one}, K);
    Exact: (fol_zero in K iff fol_zero in {fol_one} or
      ex d, G, A, p, L, origin being set st d in {fol_one} &
        fol_value(tr_demo_two(fol_false), d, tr_row(G, A, p, L, origin)) & fol_zero in L)
    proof
      thus thesis by Support, TrSupportDef;
    end;
    thus thesis by Dependency, Exact;
  end;
  Absent: (not fol_zero in {fol_one})
  proof
    Member: (ex s being set st s = fol_one & fol_zero in s)
    proof
      take {fol_zero};
      thus thesis by FolOneDef;
    end;
    Empty: (fol_zero in {fol_one} implies ex s being set st s = fol_zero & fol_zero in s)
    proof
      assume In: fol_zero in {fol_one};
      take fol_one;
      thus thesis by In, Member;
    end;
    thus thesis by Empty, FolZeroDef;
  end;
  thus thesis by Required, Absent;
end;
```
