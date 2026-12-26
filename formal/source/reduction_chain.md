# Which occurrence and rule can a reduction step use?

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · SRC-05/v1 ·
[fixed unary strategy](elaboration.md#fixed-reduction-strategy) · unsigned author comparison

**Mechanical work stopped at unary inversion.** The comparison Kernel checked
[RedAppFields](reduction_chain.miz), recovering both the head and the entire
argument graph from equality of two FOL applications. The rest of this
argument is by hand. All five [typed reduction targets](elaboration_lemmas.miz#L88-L121)
remain open.

## Structural uniqueness, by hand

Fix S, V, R, G, A, J, E and t. Take **any two witnesses** of
[RedStepDef](reductions.miz#L212-L227) with these inputs. Write primes
for the second witness, including its independently chosen chain, output
and rule. Then

* D = D′, n = n′, i = i′, a = a′ and r = r′.
* The final outputs satisfy u = u′ **iff** the replacements at the
  chosen occurrence satisfy b = b′.

This isolates precisely the output comparison that survives rebuilding.
No equality of lengths, positions, substitutions or instantiated right sides
is an input. The argument uses the draft's set representation of rules and
the original typed predicates throughout. The comparator checked no typed
import or correspondence.

### Why the root determines every occurrence

By [FolGraphDef and FolSequenceDef](../fol/syntax.miz#L213-L235), a
sequence has exactly one value at every key of its length. Every stored
object is a pair with such a key. Injectivity of the Kuratowski pair
([PlanPairInjective](../foundation/collection_lemmas.miz#L130-L146))
therefore excludes reads outside that length. It also follows that the
same graph cannot have two lengths, since its set of keys is both.

In [RedChildDef](reductions.miz#L11-L32), equal unary applications have
the same head and the same argument graph by RedAppFields. Equality of
the two singletons gives equality of the pairs (0,x) and (0,y), hence
x = y. A nullary application has empty argument graph, impossible for
that singleton. A free leaf has outer tag ∅, whereas the application tag
is a singleton by [the tag definitions](../fol/syntax.miz#L29-L39).
Pair injectivity again excludes equality. Thus a child is unique and
a leaf has none. All function membership, arity, variable and formation
tests in the original chains are retained.

Consider two [RedChainDef](reductions.miz#L34-L52) witnesses for t,
even independently of any step. Let n = S(k) and n′ = S(k′), writing
S(h) here for h ∪ {h}. The two graphs read t at zero. Suppose some key
of D lacks an identical read in D′. The set of such keys is a nonempty
subset of n, so take its least member j by
[FolNaturalDef](../fol/syntax.miz#L186-L211). It is nonzero. Its greatest
member h exists since j is a nonempty subset of n. Transitivity gives
h ⊆ j, and maximality gives j ⊆ S(h), so j = S(h).
Since j ∈ k or j = k, we have h ∈ k. At h the two reads agree by
minimality. D has a child there. The common term cannot be the leaf
of D′, so h ∈ k′ as well. Both successor witnesses must name j, and
child uniqueness makes the two reads at j equal, a contradiction.

Interchange D and D′ to obtain the reverse inclusion of reads. Pair
shape and extensionality give D = D′, hence n = n′. In particular
the unary node count in RedSizeDef is unique whenever it exists.

### Why two steps choose the same position and rule

At a selected position, [RedLeastDef and RedPrioritiesDef](reductions.miz#L177-L207)
put the selected rule in Q, then P, then M. The exact membership test
in [RedMatchesDef](reductions.miz#L166-L175) therefore precludes empty
matches there. The two indices lie in the same natural n. If one were
strictly deeper, the other step would require empty matches at that
very read. This excludes both strict orders. The indices agree and graph
functionality gives the same redex a. The same reasoning excludes any
step from a [normal term](reductions.miz#L229-L236), even if normality
uses an independently supplied chain.

For this redex the two M sets agree by their membership biconditionals,
including the existential over *all* applicable outputs. Apply the same
argument first to P using equal M and then to Q using equal P. All three
sets have set members by [FolFiniteDef](../fol/syntax.miz#L237-L244).
No existence of a maximum or totality of guard comparison is needed.

Distinct selected rules in the common Q would require
[RedNameLessDef](reductions.miz#L108-L119) in both directions. Sequence
lengths are fixed as above. Two proper prefixes would require opposite
strict length inequalities. A proper prefix and a differing byte would
force equal bytes at the differing index. For two byte comparisons, the
indices are comparable in the same length. At the earlier index the
later comparison requires agreement. Equal indices require opposite
strict inequalities on the same two bytes. Each contradiction uses
functionality and the fact that [bytes are naturals](../foundation/data.miz#L4-L17)
via [SrcBytesDef](syntax.miz#L299-L303). Membership on these naturals is
irreflexive and asymmetric by transitivity and the no-self-membership
clause of FolNaturalDef. Hence r = r′.

Finally both rebuilt graphs have domain S(i). At every j below i the
original read D[j] fixes the unary head by RedAppFields. The two rebuilt
reads at j are equal iff their children at S(j) are equal, by the common
head and unary inversion. Iterating over this finite segment equates
agreement at zero with agreement at i, including i = 0. These endpoints
are exactly u and b in each witness. Proving that the same selected rule
and redex force the same b still needs inversion of the actual
[matching and substitution witnesses](reductions.miz#L129-L146).

## Comparison record

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`. The
[official pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, §§16.2–5, 17.6.4 and
17.9.4. The offline comparison used processor
`6a41df21970ca98c7549e5c134069dd03f91e567` and the supplied imported
executable SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.

The accepted entry used the earlier 10-factor-shape package's Cargo.toml,
Cargo.lock, src/lib.rs and complete src/fol/syntax.miz (identical to
[Formal syntax](../fol/syntax.miz)). Its only other file was
`src/source/reduction_chain.miz`. Join the following LF-terminated
slices in order with one additional LF between slices.

| Input, inclusive lines | Entry lines |
| --- | --- |
| [reductions.miz](reductions.miz) 4 | 1 |
| reductions.miz 11–15 | 3–7 |
| [syntax.miz](syntax.miz) 263–267 | 9–13 |
| [singleton.miz](../../tests/parsing/subsettrans/singleton.miz) 11–21 | 15–25 |
| [reduction_chain.miz](reduction_chain.miz) 1–47 | 27–73 |

The new file is a proof suffix. No existing definition changed.
RedAppFields at index 64 cites rows 4, 24, 62 and 63 in its proof steps.
The unary and singleton definitions at 60 and 61 were present but unused
in that proof. The accepted entry SHA-256 is
`b47dbab54aaf7c7f46d9d1f67c23252d75c1119596f0d76aab98825f77573d2c`.

Each package used the following invocation from its own directory, with
offline Cargo, one worker and GPU visibility disabled.

```sh
taskset --cpu-list 6 prlimit --cpu=60:60 -- timeout --signal=KILL 60s "$binary" source.reduction_chain indexed </dev/null
```

| Case, 2026-12-26 UTC | Collected | Exit | Observation |
| --- | ---: | ---: | --- |
| 01-fields | 81 | 1 | Nested pair theorem citations with a larger provider prefix failed. |
| 02-members | 65 | 0 | Explicit membership transport with a shorter prefix passed, Kernel schema 1, zero registration views. |
| 03-unary | 67 | 1 | Added RedUnaryFields and RedUnaryChild together. |
| 04-args | 67 | 1 | Separated the two functor equations and singleton membership descriptions. Stopped. |

All three failures reported `kernel.theorem.unproved` without identifying
a failing step. No individual credit for either added unary claim. The
first correction also changed the prefix, so it cannot isolate a cause.
The stop rule precluded further comparisons, including negative controls.
No standalone, whole-module or official-pin check, executable pilot,
R generation or P ⇒ R validation. Independent audit remains pending.
