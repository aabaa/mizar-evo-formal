# Substitution at a mapped free occurrence · Formal #39 B

**One new auxiliary proof passed the linked comparison.** In trial 02,
[BindingInsertionAgreement](binding_substitution.miz) proves both
`r = s` and `u = v` for independent reads of the same `a in A` from
`fol_graph(R, A)` and independent term shifts of those images.
Indexed proof 432 uses graph functionality (42), takes the actual second
replacement s as the common input, and applies
[BindingShiftTermUnique](binding_results.miz#L3025) (276).
Each `binding_shifting(c, fol_zero, ..., ...)` supplies its own existential
graph with term rebuild, shift rule at every paired key and object-level
row shape. The shift amount is the local binder count c. The replacement
starts at cutoff zero and receives no recursive substitution.

## Remaining argument · informal only

The untyped projection drafted in `author/06-graph/fragment.miz` lines 1–21
retains `fol_context(A)`, `fol_graph(R,A)`, `fol_rebuild(E,s,c,t,u)`,
the rule below at **every** lookup in E, and for each object z in E a
representation `z = fol_pair(fol_pair(i,x),y)` with set coordinates.
The outer root in [FolSubstDef](binding.miz) uses c = 0. The local i in
a lookup may differ. The draft requires natural i and one of these cases.

- For natural a with x = Free(a), y = x outside A. Inside A some r
  satisfies `fol_value(R,a,r)` and `binding_shifting(i,fol_zero,r,y)`.
- For natural k with x = Bound(k), y = x.

For two supplied graphs P and Q, fix any common key (i,x).
[BindingVariableCodes](binding_results.miz#L8) in both orders excludes
a mixed pair of constructors and identifies the two payloads. Bound
inputs and free misses return x twice. At a free hit, instantiate trial
02 with the two actual replacement witnesses and amount i. Thus every
common lookup agrees, including unused keys. This gives
`binding_compatible(P,Q,i)` for each i, hence `binding_shared(P,Q)`.
Use the former at c with both term rebuilds in
[BindingTermUnique](binding_results.miz#L2291), or the latter with both
formula rebuilds in [BindingFormulaUnique](binding_formula.miz#L4613).
Its mixed trace induction needs all cutoffs for binder successors.
This reasoning requires neither equal graph domains nor existence of
any new shifts or traces.

**The comparison did not check this chain.** Payload elimination, the
graph-to-leaf step, all-key agreement and the resulting substitution
term and formula instances remain open. There is no checked link to the
signature, ambient depth or formation conditions. The typed collector
was excluded. All 19 [original statements](binding_lemmas.miz) remain
open, including uniqueness, totality and composition. In particular the
A branch of composition must transform the R image even on overlap.
The interaction of that transformation with lifting remains unresolved.

## Exact comparison

FOL-02/v1, ASSURE-06/v1. See [binding.md](binding.md#authority-and-scope)
for the language pin `22d63fd0673b9b00e589ef4c363f67ca350277ec`, §§9, 10,
12–14 and 16 and the pending predicate-parentheses extension. Formal
parent `d4af65149017e659a9cc6d176e15eabd3d23366d`, tree
`f306540552577a13cdeb59f372d8b5201052bdd1`, plus unchanged zero patch
`d7b501dc60f33ae06e27e66eab69a6cb541ebc5c0033932bbf01bf3f791e8e81`.
The fixed seven-file package ends at [zero trial 18](binding_identity.md)
line 1089, index 431. Only this cut follows #231 and #236. The historical
432 items are dependencies only. No trial 19 path rows were used.

| Trial 02 input or output | SHA-256 |
| --- | --- |
| Base package manifest | `3f547ca70373288af15cf0ff90f9e522b228e934c3a089ec62774cafffe9a5cb` |
| Base entry | `95b167fd85dc804558d5380ff87c31d4565345d74fad83d51b8f3d914a6ea5a7` |
| binding_substitution.miz | `1c49aa4ededb184e80aec8ad69fd960df5041ccd2f49325ed68dbeed782416a2` |
| Assembled entry, 491469 bytes | `58d7a48bb95e5f7e9cbd14188f6a7c9a86260ade861fb7376f8442461b613558` |
| stdout | `68538d02b01138846cb3f2b72906b993e7b68dd93f18dcf52ef51e95563cabcc` |
| Trial manifest | `532b8b98841bd148806fc42f52c171c821d196b36f5a1bd0d74edc59f821a655` |

Use the prebuilt indexed comparator at
`6a41df21970ca98c7549e5c134069dd03f91e567`, binary SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
From the checkout, append one LF and the whole fragment to a fresh
copy. The invocation uses the exact argv and stripped environment in
`../evidence/old-started.json`.

```sh
set -eu
(cd ../evidence/base-package && sha256sum -c ../base-package.sha256)
pkg=$(mktemp -d)
cp -R ../evidence/base-package/. "$pkg/"
entry="$pkg/src/fol/binding_results.miz"
chmod u+w "$entry"
{ printf '\n'; cat formal/fol/binding_substitution.miz; } >> "$entry"
sha256sum "$entry"
python3 - "$pkg" <<'PY'
import json, subprocess, sys
cfg = json.load(open('../evidence/old-started.json'))
subprocess.run(cfg['argv'], env=cfg['environment'], cwd=sys.argv[1],
               stdin=subprocess.DEVNULL, check=True)
PY
```

The recorded command used taskset CPU 6, prlimit CPU 60:60, timeout
KILL 60s, one job and arguments `fol.binding_results indexed`.
Trial 02 exited 0 in 15.833 s wall, 15.318 s CPU. Empty stderr, 433
items, Kernel schema 1 and zero registration views. No standalone checks,
builds, pin acceptance, pilot execution, R generation or P ⇒ R validation.
No original definition, statement, signature, freshness rule, axiom,
Kernel or TCB change. Independent root audit remains pending.

## Stops and control

The sibling evidence directory holds `substitution-index.tsv` and
`author/<trial>/` with each exact package, appended source, statements,
input hashes, argv, environment, timings, exit, streams and manifest.
`python3 ../evidence/audit.py` checked 17 distinct inputs. Every trial
except 02 exited 1. Failed batches receive no proof credit.

- 01, 03, 07 and 10 stopped at `load: invalid edition-bound frontend`
  before collection. The diagnostic gives no specific cause.
- 04–05, 09 and 13 stopped at `subset.source.unsupported_or_inconsistent`.
  The payload blocks in 04–05 lack the explicit witness introduction
  required by comparison `source_sequent.rs` lines 3570–3576.
- 06 and 08 collected 435 items but returned `kernel.theorem.unproved`
  on the supplied graph lookup attempts. The same diagnostic stopped
  the retained row (11), changed or unmapped leaf (12, 14) and transformed
  image (16–17). No failing line was reported.
- Control 15 changed the second supplied shift amount from c to zero
  in the statement and assumption of 02. It collected 433 items and
  returned `kernel.theorem.unproved`. Informally, take c = 1 and a
  replacement Bound(0). The intended shift gives Bound(1) while the
  mutated one gives Bound(0).
