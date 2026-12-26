# Extending a finite S0 translation graph by equality

Draft for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39), ASSURE-06/v1.
The linked comparison checked **13 new auxiliary theorems** in
[equality_graph.miz](equality_graph.miz). Independent root audit is pending.
All 19 [original typed targets](translation_lemmas.miz) remain open.

## The checked step

[TrEquationExistsUnique](equality_graph.miz#L626-L729) takes a node graph
N on X, a row at u decoding to an equality node, its child sequence C of
length n with C[0] = a and C[1] = b, and a finite map T on D with
a and b in D and u outside D. Here and below a read denotes
[fol_value](../fol/syntax.miz#L213-L244). There exists exactly one H
satisfying [tr_eq_extension](equality_graph.miz#L3-L8). Expanding the
definition gives a code p such that

* [lib_put](../foundation/collections.miz#L92-L111) makes H a graph on
  exactly the finite domain D ∪ {u}, stores p at u and preserves all
  old reads in both directions.
* The equality arm of [TrFormulaClauseDef](translation.miz#L66-L82)
  holds at u, p **in H**. The two slot witnesses and the two operand
  codes in this existential are free to differ between proposed extensions.

The premises supply no translated operand values, parent value or output
map. T can contain unrelated rows. The proof uses finiteness of the
domain as in [TrTranslationDef](translation.miz#L85-L104).

| Case 10 indices | Argument |
| --- | --- |
| [237, 241, 243](equality_graph.miz#L11-L206) | Obtain the two values t, v by totality. Write fol_eq(t,v) with PlanPutWrite. Freshness and PlanPutRetained preserve both reads, so the ordered witnesses work in H itself. |
| [245, 247, 248](equality_graph.miz#L208-L360) | TrChildAt fixes each source slot using the node graph and child sequence. Graph functionality fixes its operand. The guard i ∈ {i} ranges over all sets. |
| [249, 251](equality_graph.miz#L362-L506) | Open the four witnesses in two groups. Align each coordinate separately to force p = fol_eq(t,v), including when the two values coincide. |
| [252–254](equality_graph.miz#L508-L729) | Read the old values in each proposed extension, force the same write and use PlanPutUnique for equality of the entire graphs. |
| [256](equality_graph.miz#L731-L848) | From a graph R on U and R[a], R[b] equal to env_local_id(id,x), env_local_id(id,y), start at the empty map and construct T on exactly {a,b} storing fol_free(x), fol_free(y). If a = b, TrLocalCoordinates gives x = y. |
| [259](equality_graph.miz#L850-L996) | Given such a seed, an equality kind and ordered slots at u, and u distinct from both keys, construct H on exactly {a,b,u}. It retains the free codes, stores their ordered equality and satisfies the equality arm there. |

Rows 256 and 259 are separate checked results. Their intermediate predicate
[tr_seed](equality_graph.miz#L733-L738) is identical. They allow repeated
keys at the map level. This gives no permission for repeated children in
[src_links](syntax.miz#L511-L528). The eleven private predicates abbreviate
conditions and witnesses over the existing sets. No representation changed.

## Typed boundary and overlap

[Formal #278](https://github.com/aabaa/mizar-evo-formal/pull/278) constructed
a singleton and an equality code from supplied reads. Its choice comparison
fixed both keys and one table. Here the table grows and the comparison
quantifies over both output graphs. [#249](https://github.com/aabaa/mizar-evo-formal/pull/249)
supplies the map machinery. [#265](https://github.com/aabaa/mizar-evo-formal/pull/265)
concerns interpretation tables and [#276](https://github.com/aabaa/mizar-evo-formal/pull/276)
formation histories. No prior result is counted again. General term
application is outside [old S0](translation.md#input-binding-and-source-meaning).

The [typed existence and uniqueness statements](translation_lemmas.miz#L6-L15)
are unchanged. The equality step has local induction data. We have not
derived these data for all occurrences from alignment and context, proved
prefix coverage and preservation of every earlier clause, separated all
constructor alternatives, or proved the FOL formation, parentheses, binder
and remaining formula cases. The seed result assumes two resolution reads.
It does not establish variable kinds, selection or typing. In particular
there is no accepted single proof combining both projected term clauses
with the constructed equality graph. No semantic preservation, source
acceptance, pilot execution, R generation or P ⇒ R validation follows.

## Linked reproduction

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. SRC-06/v1, SRC-01/v1.1,
SRC-02/v2 E1, LIB-01 and FOL-01 use the unchanged
[specification pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, especially
[§§4.6, 13.10, 14.5.2, 14.7 and A.13–14](translation.md#authority-and-fragment)
and Chapter 16. The predicate-parentheses caveat remains.

Use the archived #249 case 09-domain package with its Cargo files, empty
src/lib.rs and complete fol/{syntax,binding} and foundation/{integers,collections}
sources. Replace only src/fol/binding_finite_leaves.miz. Concatenate these
one-based inclusive line ranges in order, retaining line endings and adding
one LF between ranges.

| Input | Lines |
| --- | --- |
| U, original assembled entry of [#249](https://github.com/aabaa/mizar-evo-formal/commit/7e261c868c8d7501f79feb2836524b6be96f53e4) | 1–706, 1280–1302, 2356–2408, 2932–3477, 3680–4117 |
| [model_table.miz](https://github.com/aabaa/mizar-evo-formal/blob/ab92be1843b1e26cf0fcf2c10fa7c33c9e3ff923/formal/fol/model_table.miz) | 324–328 |
| [syntax.miz](syntax.miz) | 8–261, 293–297 |
| [environments.miz](environments.miz) | 7–21, 27–31, 39–51 |
| [#278 translation_local.miz](https://github.com/aabaa/mizar-evo-formal/blob/857553a7615df4a6061bf87d0c3141aefcef4c6b/formal/source/translation_local.miz) | 4–140, 245–378, 381–385, 474–478, 492–497, 560–598, 600–675 |
| [Candidate](equality_graph.miz) | 1–996 |

The suffix begins at byte 77041. No open theorem is included. Only the
assembled linked entry was checked. The typed source modules were not
imported. The prebuilt [processor #254](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
probe uses a fixture snapshot and its built-in basis. Shared tool and
fixture errors remain possible. No standalone or official-pin verdict,
reusable receipt, build, external solver, pin, Kernel, TCB, axiom, HOLD
or eligibility change.

The author ran `python3 -B ../evidence/science/run.py 10-complete`.
From the saved package with IMPORTED set to the probe in result.json,
the command under the recorded stripped environment was

```sh
/usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" fol.binding_finite_leaves indexed </dev/null
```

Offline, one worker, 2026-12-26 18:04:27.795867–18:04:31.673504 UTC.
Exit 0, 260 items, Kernel schema 1, zero registration views, empty stderr.
All thirteen new theorem names have indexed proof steps. The unsigned
equality-graph-science archive holds original bytes, prior package, probe
sources and historical build metadata, per-input candidates, packages,
assembly spans, argv, environments, timing, exits, raw streams and hashes.

| Asset | SHA-256 |
| --- | --- |
| Probe | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| U | `56caff6ac0fe72d6a367b4289d8e008de2da52a164b8caa771d7f6e326cb99b7` |
| Candidate | `723708105da63ad7e5828e979f26b9c03e83a0c540277bdd3c68b489f39cb787` |
| Entry 10 | `869b3d06f462176536f721fb731337e450268b239d40038151302ef61c365313` |
| Stdout 10 | `56f006efc225239e9e6668f3d08f867aab6e880f833e9d810e2207a62901fb94` |

## Stops and controls

Sixteen distinct inputs. Cases 03–10 passed with overlapping prefixes.
Only 10 counts. No historical failed entry was replayed.

* 01 stopped at `subset.source.unsupported_or_inconsistent`. TrKeepChild
  lacked an explicit [take](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L4021-L4026).
  02 supplied the witness, collected 239 and returned `kernel.theorem.unproved`.
  03 constructed the equality existential directly from the kind and slots.
* 11 attempted TrResolvedEquation with the projected variable clauses.
  12 named the existential seed when specializing the pair theorem.
  Both returned `kernel.theorem.unproved` after collecting 262 and 263
  respectively. No failing line was reported. That route stopped.
* Controls 13–16 each collected 260 and exited 1 with
  `kernel.theorem.unproved`. The following counterexamples are by hand.

| Control | Reason |
| --- | --- |
| 13, omit b ∈ D | Choose distinct a, b, u with D = {a}. Adjoining u leaves no row for b. |
| 14, demand fol_eq(t,t) | For t and v distinct, the write of fol_eq(t,v) cannot also store the diagonal code at u. |
| 15, replace graph functionality by finiteness of U | Set a = b and put two different local IDs at that key in R. A graph cannot store both free codes there. |
| 16, allow u = b | A right self-link would require the right key to store both a free code and an equality code. |
