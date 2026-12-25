# Signed facts before registration soundness

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-03/v1 · FOL-01/v1 · unsigned author comparison, 2026-12-25 UTC

**The comparison Kernel checked seven new theorems in the [closed scratch entry](registration_literals.miz).** For arbitrary sets a, p and q, if both `typ_fact_formula(a,p)` and `typ_fact_formula(a,q)` hold then p = q. This gives a unique formula at each chosen fact in the conjunction step (types.miz L145). It does not require a common enumeration or assert that every set encodes a fact.

| Indexed rows | Result | Argument |
| --- | --- | --- |
| 68–70 | [Fact and signed coordinates](registration_literals.miz#L70) | Equality of facts fixes the subject and literal. For either fixed sign the inner pair then fixes the symbol. |
| 71 | [Opposite signs cannot collide](registration_literals.miz#L185) | Even with arbitrary different subjects and symbols, equality would give 1 = 0. Zero belongs to one and has no members. Thus one row cannot serve as both witnesses to conflict (registrations.miz L174–175). |
| 72–73 | [Exact images](registration_literals.miz#L252) | For every t, s and p the positive relation holds iff p = `typ_atom(s,t)`. The negative relation holds iff p = `fol_not(typ_atom(s,t))`. Take t and s for existence. Invert the given witnesses, exclude the other sign and recover both coordinates. |
| 74 | [TypFactFormulaUnique](registration_literals.miz#L423) | Split the first witness by sign and apply the corresponding equivalence to the second formula on that same fact. |

## Source identity

Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`. The [pinned language](https://github.com/aabaa/mizar-evo/tree/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en) and [SRC-03 scope](https://github.com/aabaa/mizar-evo-formal/blob/94a252c69d40df8a67623819ed0169b890e5fdd4/formal/source/types-registration.md#authority-and-selected-fragment) remain unchanged. See §§6.2–6.3, 14.7.2 and 17.7 for sign, formula and conflict context. Parenthesized predicate syntax remains under L2.

Only the complete fol.syntax was imported (rows 0–59, 11,087 bytes, SHA-256 `1996bf06b367143de011eb81c755a9cf00e5f291ecf8d10bb52b6aeaf2884f2c`). The five definitions are verbatim in the isolated comparison namespace, with no added visibility modifiers. No replacement source.types module exists. The input record gives Git blobs, full hashes and both byte ranges. Lines are inclusive and byte offsets are zero-based, end exclusive, including the last LF.

| Original | Lines | Byte range | Bytes | Entry lines |
| --- | --- | --- | ---: | --- |
| types.miz TypAtomDef | 10–14 | 368,493) | 125 | 6–10 |
| TypPositiveDef | 16–19 | [494,601) | 107 | 12–15 |
| TypNegativeDef | 21–24 | [602,710) | 108 | 17–20 |
| TypFactDef | 31–34 | [811,910) | 99 | 22–25 |
| TypFactFormulaDef | 125–131 | [3886,4138) | 252 | 27–33 |
| [collection_lemmas.miz private helpers and PlanPairInjective | 115–146 | 5202,6305) | 1,103 | 36–67 |
| [examples.miz Distinct | 241–258 | [8100,8551) | 451 | 190–207 |

The pair block was preserved from the fixed comparison source at `c772eda64cf76ccc9a9c72d4f1f8fb08d4777d69` and matched Formal exactly. Rows 65–67 replay the two private helpers and the proof locally. Imported theorem citations are unavailable at [source_sequent.rs L3135](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3135-L3138).

## Two linked runs

Fixed prebuilt comparator at `6a41df21970ca98c7549e5c134069dd03f91e567`, SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`. Shared Cargo files, full FOL dependency and environment from the fixed #212 author evidence. Each package ran offline on CPU 3 with one thread and GPUs hidden.

```sh
/usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s <fixed-comparator> comparison.registration_literals indexed
```

| Invocation | UTC start–end | Wall s | Exit | Observed |
| --- | --- | ---: | ---: | --- |
| Original | 23:33:16.041045–23:33:16.668054 | 0.627 | 1 | Loaded, collected 75, kernel.theorem.unproved, release unreached |
| Repair | 23:34:12.125397–23:34:12.897445 | 0.772 | 0 | Loaded, collected 75, Kernel schema 1, release registration views 0 |

The repair distinguishes universally true guards u ∈ {u} and r ∈ {r,0} and carries only the fact equation into the witness step. This reduces redundant instantiations under the [six-atom limit](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L4993-L5002). The first failure gave no location, so its precise cause is unconfirmed. All statements and definitions stayed identical. No further comparator runs.

The probe uses a fixture snapshot, checks the sequence against the built-in TG basis and separately checks registration views under release policy. Zero views gives no registration admission. Both packages, hashes before and after, argv, environment, UTC, raw streams and exits are in `author/`. The final entry SHA-256 is `ef18d75b3c06dbae99ff5271a1cbd179ae039fa176b6e72f5344efc8e0550cc4`. `python3 verify.py` checked the saved records without replay. For a future independent rebuild, place that processor revision at `processor/` next to the archived `probe/`, use the recorded Rust 1.99.1 toolchain and cached dependencies, and run `cargo build --offline --locked --manifest-path probe/Cargo.toml --bin imported` in a fresh workspace. The author used the supplied executable only. Shared build and collector errors remain possible.

**Open scope.** Parent audit pending. No check at the language pin or through the original typed import graph. The duplicate alias and subsequent collection blocker remain untested here. No Guard, Conjunction, Obligation, InstanceSound, StepSound or closure proof follows. No source acceptance, semantic execution, R generation, P ⇒ R validation or reusable receipt. No Formal definitions, pin, Kernel, TCB, axioms, holds or qualification changed.


Repository placement is a record of the exact scratch comparison entry, not a verification of the source.registration_literals module identity. Original raw capture remains in private custody; independent parent raw manifest 41/41 plus seven outer records checked.
