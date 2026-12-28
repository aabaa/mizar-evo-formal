# Support inclusion at a shared direct set

[TvAlignedSupportInclusion](validation_inclusion.miz) passed an isolated
linked comparison for [#56](https://github.com/aabaa/mizar-evo-formal/issues/56),
TR-05/v1 and SRC-06/v1. For a set key k the result is **k ∈ K implies k ∈ T**.
P and R are row tables. The caller supplies both supports over the same D
and two conditional witnesses.

* If a production row at a direct key contributes k, the supplied d is
  in D, P stores (G,A,p,L,origin) there and k belongs to L.
* If P stores that row at d, R stores (G,H,r,L,origin) at d. The premises
  and goal can differ.

Both membership equivalences come from [TrSupportDef](source/proof_obligations.miz#L65-L74).
Direct keys pass unchanged. For the other arm the proof supplies
**d,G,H,r,L,origin** to the reference existential. The original production
read triggers the reference read, and d ∈ D and k ∈ L survive unchanged.
The comparison imports only [the definition](validation_support.miz#L1-L10)
of that existential from #663. It includes no earlier theorem.

**Typed connection by hand.** For any k with a production contribution,
choose one tuple from that existential, then choose H,r by
[the alignment clause](validation.miz#L166-L168). Without a contribution
the first implication is vacuous. For any proposed tuple, use alignment
if the production read holds, otherwise any H,r suffice. Choices are local
to k. [Staged rows](source/staged_origins.miz#L142-L156) supply side reads
and side supports. [Table equality](validation.miz#L162) still needs
same-event reads and functionality to identify their D. No typed witness
extraction, whole-row support decomposition, converse, stage validity or
[original validation theorem](validation_lemmas.miz) is discharged.

The new step transports a dependency between tables. #266 decodes rows,
#281 pairs reads, #338 covers premises, #339 enumerates goals and #354
retains direct keys. #663 characterizes differences. Its local source and
report at the base below were available, its remote PR was unavailable.
No equivalent comparison was found in the reviewed PRs, local Git history
or available saved inputs. No original example or singleton stop was rerun.

## Fixed evidence

Formal base `65ce2a78fd5eeb6e705d331b5f1439a9b369ca69`. Unchanged
[specification pin](../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, [proof syntax](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md).
Used the existing development comparator `b909a5faba5cb31877c17e0d6f6359db3972eb55`,
[build and exact command](source/resolution_witness.md#fixed-comparison-evidence),
[lock and binary digests](source/support_direct.md#sha-256).
Each distinct package ran once with CPU 6, CPU limit 55 s, wall 59 s,
2 GiB address space, offline and locked. No rebuild or pin, axiom,
admission or proof policy change. No standalone local or full-import check,
execution, R generation or P ⇒ R validation.

Use [the manifest, lock, empty lib.rs and two dependency slices](source/support_direct.md#inputs-and-prior-evidence)
through TrSupportDef, omitting the direct-key client. For all except
`inclusion`, add lines 1–10 of formal/validation_support.miz as
src/validation_support.miz. The sole theorem is in src/validation_inclusion.miz.
Input construction relative to [the final file](validation_inclusion.miz)
is given below for preservation only. Keep both failures stopped.

* `inclusion` used the LF-terminated block below with 12 definitions.
  The [collector](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3600-L3624)
  compares the repeated assumption structurally. Its bound IDs depend on
  source positions. The diagnostic gives no failing line.
* `witness` used 13 definitions and the supplied witnesses, with a single
  assumption. The witness step cited seven propositional atoms against
  [a six-atom limit](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4963-L5002).
  This is a source-based diagnosis. The CLI gave no step trace.
* `split` used the final file unchanged. It separates the support facts
  from the two row conditions so the witness step cites only the latter
  and the production contribution. The last two inputs independently
  mutate the reference read in both the statement and assumption.

```sh
# witness
sed -e '6s/$/ \&/' -e '7d' -e '12c\  holds k in K implies k in T' \
    -e '15s/Supports:/Data:/' -e '15s/;$/ \&/' -e '16d' \
    -e 's/by Supports,/by Data,/' -e 's/by Rows,/by Data,/' formal/validation_inclusion.miz
# changedL, changedKey
sed '11s/r, L,/r, A,/;20s/r, L,/r, A,/' formal/validation_inclusion.miz
sed '11s/R, d,/R, origin,/;20s/R, d,/R, origin,/' formal/validation_inclusion.miz
```

**Hand controls.** Take D = {1}, d = 1, k = 0, L = {0} and all other
row coordinates zero. P has just the row at 1, so K = {0,1}. The matching
row alone gives T = K. For `changedL` store A = ∅ as the reference
dependency field instead. For `changedKey` retain that empty-dependency
row at 1 and put the matching row at origin = 0. Since 0 is outside D,
both mutations allow T = {1} and refute inclusion. Empty D gives no
production support keys.

| Input | UTC on 2026-12-28 | Exit | stderr |
| --- | --- | ---: | --- |
| inclusion | 20:07:20.959716004–20:07:21.391174500 | 1 | S |
| witness | 20:09:13.983395396–20:09:14.512206730 | 1 | U |
| split | 20:09:40.149154177–20:09:40.704837375 | 0 | empty |
| changedL | 20:09:49.196234716–20:09:49.724434000 | 1 | U |
| changedKey | 20:09:52.071335671–20:09:52.602422171 | 1 | U |

All stdout empty. S and U each have one trailing LF. The CLI gives package
status without individual receipts. Entry SHA-256 values follow in run order.

```text
cargo mizar: formal: validation_inclusion: subset.source.unsupported_or_inconsistent
cargo mizar: formal: validation_inclusion: kernel.theorem.unproved

eaebe4b00a84b13cdc739af56e9718c326e8b7c0651262174dda16cdf2f44df1
6cf9ca880b170d25af8528370810acc17ec725c359e5f10946961302a8e53609
e20bf3143deb4c21ce7b67bf59eeb0c620e6338b7afe892824ad8fd0751d9997
a30786891f5b0059cf68d29e29b7e0fb4de68c02610485cfd752471f16e09f7d
cfbf48fc6f85f499d38b497464da129270ee71708afba4284383af88d369ff59
```

A separate read-only author audit checked 59/59 manifested files against
the raw captures, selected definition blocks by name from Git, matched
the original dependency arm, projected the row clause, checked the
conditions and mutations, and read exits and both streams independently.
The first extraction stopped at a closing parenthesis. Correcting the
delimiter required no comparator rerun. Shared binary and captures leave
build and capture errors possible. Independent reviewer sign-off is pending.

## Stopped quantified input

```mizar
:: TR-05/v1, #56. The row clause of TvAlignmentDef with a shared direct set.
import .fol.syntax, .source.proof_obligations;

theorem TvAlignedSupportInclusion:
  for P, R, D, K, T being set st tr_support(P, D, K) & tr_support(R, D, T) &
    (for i, G, A, p, L, origin being set st
      fol_value(P, i, tr_row(G, A, p, L, origin)) holds
      ex H, r being set st fol_value(R, i, tr_row(G, H, r, L, origin)))
  holds for k being set st k in K holds k in T
proof
  let P, R, D, K, T be set;
  assume Both: tr_support(P, D, K) & tr_support(R, D, T) &
    (for i, G, A, p, L, origin being set st
      fol_value(P, i, tr_row(G, A, p, L, origin)) holds
      ex H, r being set st fol_value(R, i, tr_row(G, H, r, L, origin)));
  let k be set;
  assume Key: k in K;
  Production: (k in K iff k in D or
    ex d, G, A, p, L, origin being set st d in D &
      fol_value(P, d, tr_row(G, A, p, L, origin)) & k in L)
  proof
    thus thesis by Both, TrSupportDef;
  end;
  Reference: (k in T iff k in D or
    ex d, G, H, r, L, origin being set st d in D &
      fol_value(R, d, tr_row(G, H, r, L, origin)) & k in L)
  proof
    thus thesis by Both, TrSupportDef;
  end;
  Transfer: (for d, G, A, p, L, origin being set st d in D &
    fol_value(P, d, tr_row(G, A, p, L, origin)) & k in L holds k in T)
  proof
    let d, G, A, p, L, origin be set;
    assume Row: d in D & fol_value(P, d, tr_row(G, A, p, L, origin)) & k in L;
    Aligned: (ex H, r being set st fol_value(R, d, tr_row(G, H, r, L, origin)))
    proof
      thus thesis by Both, Row;
    end;
    UseRow: (for H, r being set st fol_value(R, d, tr_row(G, H, r, L, origin))
      holds k in T)
    proof
      let H, r be set;
      assume Read: fol_value(R, d, tr_row(G, H, r, L, origin));
      Dependency: (ex i, C, B, q, M, o being set st i in D &
        fol_value(R, i, tr_row(C, B, q, M, o)) & k in M)
      proof
        take d, G, H, r, L, origin;
        thus thesis by Row, Read;
      end;
      thus thesis by Dependency, Reference;
    end;
    thus thesis by Aligned, UseRow;
  end;
  thus thesis by Key, Production, Transfer, Reference;
end;
```
