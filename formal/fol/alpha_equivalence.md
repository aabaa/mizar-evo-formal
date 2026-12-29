# BindingAlphaEquivalence with an arbitrary FolSignature

The [complete theorem](alpha_equivalence.miz#L30-L113) passed a bounded
linked development comparison for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39).
The [original](binding_lemmas.miz#L7-L13) stays open. Its six independent
set quantifiers move before the signature quantifier so the proof can
fix the codes before specializing at S. All seven quantifiers are
universal. The sole premise and the three conclusions are unchanged.

The [earlier comparison](https://github.com/aabaa/mizar-evo-formal/blob/8128e4e1c3e3e36dedf0e3b8f7c095353689d275/formal/fol/binding_alpha.md)
proved a projection over four fields. The [prior collection failure](https://github.com/aabaa/mizar-evo-formal/blob/203e324161f342072eed1973c220f1063960d848/formal/fol/binding_results.md#source-and-comparison-boundary)
tested BindingSubstWellFormed. Neither input was run here.

## From the definition to the three laws

By [canonical binding identity](binding.md#scope-identity-and-free-variables),
at fixed S, G, d and s write W(t) for formation and A(t,u) for alpha
equivalence. [FolAlphaDef](binding.miz#L16-L22) gives W(t) and t = u
exactly when A(t,u) holds. W(t) therefore gives A(t,t). If A(t,u)
holds, replacing u by t makes the reverse link reflexivity and the
second link A(t,v) itself. Otherwise both implications hold vacuously.

* [AlphaInputDef and AlphaLawsDef](alpha_equivalence.miz#L11-L28) are
  private abbreviations. Each binds one signature equal to the object X.
  [Equality elimination][elim] preserves the signature guard at X.
  There is no signature reconstruction or Structure argument in a set slot.
* [Law and AtOwner](alpha_equivalence.miz#L47-L72) specialize the two
  [guarded instances][law] at (t,t) and (t,u). The only atoms needed to
  apply them are the owner guard, W(t), A(t,t), A(t,u) and t = u.
  [Refl and Cases](alpha_equivalence.miz#L73-L99) use t as witness and
  split on equality or absence of the first link. Sym and Trans preserve
  the same owner. Step packages the three laws together.
* [Typed](alpha_equivalence.miz#L101-L113) uses the [singleton join][join]
  from [#367](../source/inventory_unique.md) at S. Here the result is a
  conjunction of predicate laws. On the positive branch each whole law
  matches [one disjunct][match]. The other branch denies the guard and
  formation together, contradicting the two facts in scope. Even for
  transitivity that check needs only the guard, formation, singleton
  membership and three alpha calls, within the [six-atom limit][limit].
  The [existing LibMembersDef](../foundation/collection_lemmas.miz#L118-L122)
  reduces membership to reflexivity, removing the extra alternatives and
  premise by [whole universal matching][whole].

This explains the proof from the rules. The CLI gives no leaf trace.

## Fixed inputs and observations

ASSURE-06/v1, FOL-02/v1, FOL-01/v1 and LIB-01/v1 at Formal
`bfa555260881bd785b6f05d25c7d9847d333dfa3`. [Language pin and notation
limits](binding.md#authority-and-scope) at `22d63fd0673b9b00e589ef4c363f67ca350277ec`.
Comparison processor `b909a5faba5cb31877c17e0d6f6359db3972eb55`,
tree `44340024bf08b11641e3910adcd7c2e1be615690`. Used the existing Rust
1.99.1 [binary, lock and package template](../source/support_direct.md#sha-256)
with the [#367 environment, limits and command](../source/resolution_witness.md#fixed-comparison-evidence)
on CPU 6. No rebuild. Each fresh package used an empty src/lib.rs and
these inputs under src/, preserving paths relative to formal/.

| Input | Selection |
| --- | --- |
| fol/syntax.miz | Lines 1–351 through FolWfFormulaDef |
| foundation/integers.miz | Complete module imported by binding |
| fol/binding.miz | Lines 1–22 through FolAlphaDef |
| fol/alpha_equivalence.miz | [Entry](alpha_equivalence.miz) with each edit applied separately |

The dependencies contain 70 definition blocks and zero theorem rows.
Each case ran `cargo-mizar mizar verify --offline --locked` once on
2026-12-29 UTC. All stdout streams and the passing stderr were empty.
Every exit 1 had exactly `cargo mizar: formal: fol.alpha_equivalence: kernel.theorem.unproved`
and LF on stderr.

| Case | sed edit on entry | UTC start–end | Exit |
| --- | --- | --- | ---: |
| Original matrix | None | 02:07:05.607–07.632 | 0 |
| Omit guarded law | `71s/, Law//` | 02:07:14.457–16.434 | 1 |
| Require formation of u | `32s/s, t)/s, u)/` | 02:07:16.763–18.775 | 1 |
| Lose second endpoint | `35s/s, u, v)/s, u, u)/` | 02:07:19.102–21.086 | 1 |
| Omit singleton premise | `102s/S in lib_members(S, S) &//` | 02:07:21.411–23.407 | 1 |

The two proof edits remove the defining instance or the membership
needed to specialize Indexed. Formation of u allows malformed t. Replacing the
second link by A(u,u) leaves v arbitrary even when t = u is formed.
The refusals measure proof sensitivity. They supply no countermodels.

## Saved inputs

A separate read-only script reconstructed the original from five Git
sources and the new entry. Restoring the binder prefix and declaration
delimiters recovered the original bytes (SHA-256 `a62a275f369d8637c46acff346270b26e8170a0a2ebeaae192fa0ca81c9e1af3`).
It checked both private bodies, the copied singleton definition, four
mutations, 35 package inputs, five manifests and 25 raw capture files.
Across the five equality partitions of t,u,v with formation constant
per class, the 22 abstract assignments gave zero violations of the
original and four and two for the respective statement edits. This
only checks the local reasoning. The first audit draft included a
following comment in the singleton comparison. It is preserved with
the corrected script. No verifier rerun.

Local handoff with 71 files checked against the archived manifest

```text
576df4cff88a26e29e26d558e653c1baf47213fc6500e4ea1a656ac230189806  /tmp/alpha-typed.QNEgj2HB.tar.gz
8add622d977c871e116ae35c0dd06f58d004e6fa03eeeefb12c0970a99230d83  manifest.sha256
f72b7543ea680e3b901ed8da3efa89e41ffad866dae3f90a654411d54a16e2c8  alpha_equivalence.miz
```

The audit shares the author's binary and captures. [Independent reviewer
reproduction and signature](../../CONTRIBUTING.md#independent-audits)
remain pending. No standalone local or ordinary acceptance, pilot
execution, R generation or P ⇒ R validation. No change to pins, Kernel,
holds or stopped branches.

[elim]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6843-L6870
[law]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5970-L5997
[join]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L7113-L7155
[match]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6921-L6954
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4993-L5006
[whole]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5933-L5962
