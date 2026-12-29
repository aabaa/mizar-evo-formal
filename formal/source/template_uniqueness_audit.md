# Witness and source audit for template uniqueness

The [hand candidate](template_uniqueness.md) uses the two supplied
substitutions for each field. It does not construct histories for an
arbitrary key set ([#251](https://github.com/aabaa/mizar-evo-formal/pull/251))
or compare model traces ([#245](https://github.com/aabaa/mizar-evo-formal/pull/245)).
No result from #371, comparison proof, or open theorem is a premise.

## A pair with different histories

These are mathematical examples. Write Fᵢ and Bᵢ for Free and Bound,
and brackets for a graph indexed from zero. Take a signature with no
functions and two unary predicate symbols numbered 0 and 1. Use those
symbols as object and set respectively, with identities 0 and 1, no
attributes and empty base graph. The two-symbol set witnesses P in
[TypVocabularyDef](types.miz#L53-L70). The object type with empty
attribute set meets [TypWfTypeDef](types.miz#L104-L112) vacuously on
attributes. Give D identity 2, count 2 and a vector of two such types.

Take H = {1}, d = 1 and R = [F₁,B₀]. Both terms are formed at H,d.
Let C = Eq(F₀,F₁), U = All(Eq(F₁,B₀)). Use C for the constraint
and And(C,U) for the body. Both are formed over {0,1} at depth 0
and again at depth 1. The B₀ in U is under All. Put

* C′ = Eq(F₁,B₀),
* U′ = All(Eq(B₁,B₀)).

The following rows give one body rebuild in order. The variable rows
specify the leaf graph by (depth,input) → output. Its domain is exactly
those four keys. The constraint uses just rows 0–2 with its own two keys.

| Index | Sort | Local depth | Input | Output | Earlier indices |
| ---: | --- | ---: | --- | --- | --- |
| 0 | term | 0 | F₀ | F₁ | |
| 1 | term | 0 | F₁ | B₀ | |
| 2 | formula | 0 | C | C′ | 0,1 |
| 3 | term | 1 | F₁ | B₁ | |
| 4 | term | 1 | B₀ | B₀ | |
| 5 | formula | 1 | Eq(F₁,B₀) | Eq(B₁,B₀) | 3,4 |
| 6 | formula | 0 | U | U′ | 5 |
| 7 | formula | 0 | And(C,U) | And(C′,U′) | 2,6 |

For each inserted actual use a one-row term shift at cutoff 0 with
its single leaf key. For amount 0 the ambient addition trace is [1]
and the B₀ index trace is [0]. For amount 1 they are [1,2] and [0,1].
Row 4 is a retained bound variable. For formation, read the appropriate
input or output column in order with each depth increased by the root
ambient depth, using [FolStepDef](../fol/syntax.miz#L283-L350). In
particular output B₁ is in scope at depth 2. For the schema use the
input column at root depth 0. The displayed finite sets have listings
by their displayed elements, and the sequences use the indicated
finite ordinal lengths.

For a second body history take old rows in order **4,3,5,6,1,0,2,0,7**,
using their new indices in prior reads. The root uses 6 then 3.
Index 6 uses 5 then 4. The duplicate at 7 is unused.
Add the unused leaf (0,F₇) → F₇. The outside-domain branch
allows this entry even though 7 is outside the source context. The
entry has the required pair shape and no formation row reads it.
For the second constraint use order **1,0,2**. The endpoints still
give C′ and And(C′,U′). Neither history length nor leaf domain equality
is a valid intermediate conclusion.

## Hand controls

| Change | Expected consequence and independent reason |
| --- | --- |
| Replace row 3's output by B₀ and propagate through its parents | Still well formed, but the external index must advance by one. This would capture the actual. |
| Replace row 0's output by B₀ by looking up F₁ again | The shift of the image F₁ keeps that free ID. A second lookup violates the leaf clause. |
| Use R = [F₁,F₁] for the second instance alone | Valid in isolation. Its constraint is Eq(F₁,F₁), so losing common R invalidates the inference. |
| Keep R but set d = 0 | The actual B₀ lacks a binder at its root. Likewise C′ is not alpha-related to itself there. |
| Change the body to False and constraint to False, delete key 1 | Even with no variable occurrence, R must be total on 2. With count 0, empty vector and empty R instead, a single False row and empty leaf graph suffice. |
| Add a second, distinct image at 1 or a new key at 2 | Functionality or all-object row coverage fails respectively. Extra R keys differ from unused legal leaf keys. |
| In the second history read the root at its own index as a prior row | Strict membership fails even if the displayed endpoint agrees. |

## Reproducible source check

Run from the root with Python 3.12. The check compares both complete
declarations byte for byte and specializes the fixed text by simultaneous
identifier replacement. It checks the four calls against TplInstanceDef
and the alpha inputs against the output formation clause. Only whitespace
is ignored in the specialized displays. This is a text check, with no
language parser or semantic evaluation.

```sh
sed -n '/^```python$/,/^```$/p' formal/source/template_uniqueness_audit.md | sed '1d;$d' | python3 -
```

```python
import re
from pathlib import Path
from subprocess import check_output

rev = 'f1febaca2b4d240002b02afa307f7bff54f2faa1'
root = Path('formal')
files = {}
for name in ('fol/syntax', 'fol/binding', 'fol/binding_lemmas',
             'foundation/integers', 'source/types', 'source/specificity',
             'source/template_instances', 'source/elaboration_lemmas'):
    path = root / (name + '.miz')
    raw = check_output(['git', 'show', f'{rev}:{path}'])
    assert path.read_bytes() == raw, path
    files[name] = raw.decode()

def original(path, label):
    source = files[path]
    start = source.index('open theorem ' + label + ':')
    return source[start:source.index(';', start) + 1]

def subst(text, **args):
    return re.sub(r'\b\w+\b', lambda m: args.get(m[0], m[0]), text)

binding = original('fol/binding_lemmas', 'BindingSubstUnique')
template = original('source/elaboration_lemmas', 'TplInstanceUnique')
matrix = files['source/template_instances'].split('pred TplInstanceDef:')[1].split(';')[0]
calls = re.findall(r'fol_subst\([^)]+\)', matrix)
assert len(calls) == 2
guard = 'fol_wf_node(S, H, d, s, u)'
assert guard in files['fol/binding'].split('pred FolSubstDef:')[1].split(';')[0]
alpha = files['fol/binding'].split('pred FolAlphaDef:')[1].split(';')[0].strip()
assert alpha == 'fol_alpha(S, G, d, s, t, u) means\n    fol_wf_node(S, G, d, s, t) & t = u'

def norm(text):
    return ' '.join(text.split())

expected, consequences = [], []
for call, field, x, y in zip(calls, ('constraint_formula', 'body_formula'), 'cp', 'eq'):
    count = 'D.parameter_count'
    goal = subst(binding.split(' st\n')[1][:-1], G=count, A=count, s='fol_one',
                 t='D.' + field, u=x, v=y)
    assert norm(goal) == norm(call + ' & ' + subst(call, c='e', p='q') + f' holds {x} = {y}')
    expected.append(norm(goal))
    result = subst(alpha, G='H', s='fol_one', t=x, u=y)
    head, body = result.split(' means')
    assert norm(body) == subst(guard, s='fol_one', u=x) + f' & {x} = {y}'
    consequences.append(head)
expected.append(' & '.join(consequences))

def matches(doc):
    return (re.findall(r'^```mizar\n(.*?)\n```', doc, re.M | re.S) == [binding, template]
            and list(map(norm, re.findall(r'^```text\n(.*?)\n```', doc, re.M | re.S))) == expected)

doc = (root / 'source/template_uniqueness.md').read_bytes().decode()
assert matches(doc)
edits = [('S being FolSignature', 'S being set'), ('D being TplSchema', 'D being set'),
         ('V being TypVocabulary', 'V being set'), ('H, d, R, e, q)', 'H, d, R, q, e)'),
         ('H, d, D.parameter_count', 'H, d, H'), ('D.body_formula, q', 'D.constraint_formula, q'),
         ('R, fol_one, D', 'R, fol_zero, D'), ('e) holds c = e', 'e) holds c = q'),
         ('fol_alpha(S, H, d,', 'fol_alpha(S, H, fol_zero,'),
         ('fol_alpha(S, H, d, fol_one, p', 'fol_alpha(S, D.parameter_count, d, fol_one, p')]
for before, after in edits:
    assert before in doc and not matches(doc.replace(before, after, 1)), before
print(len(files), 'sources, 2 originals, 4 calls, 2 alpha consequences,', len(edits), 'edits detected')
```

## Observations

The command above ran under Python 3.12.3, exit 0, empty stderr.

```text
8 sources, 2 originals, 4 calls, 2 alpha consequences, 10 edits detected
```

A separate read-only reviewer derived the cases before seeing the
candidate, then compared the statements, guards and history argument
against `git show HEAD:<path>` and `git grep -n` at the revision above.
`git hash-object` matched `git ls-tree -r` for all eight inputs.
The reviewed Git blob IDs are `37b6100e069eda5b11b0af9bb72a8b8c17732a58`
for the candidate and `0610501694cb83d61d57b4f91e644886b8d896bd` for this
file through the Python fence, including its final newline.

The reviewer found no gap in the hand argument, independently traced
the two root dependencies (2,6 versus 6,3), checked the unused leaf and
all seven control rows, and inspected the text check without running it.
In the last control, proposing index 8 itself for a required prior read
at 8 invalidates that witness only. The original endpoint still has a
valid derivation. Both reviews share the draft definitions and can miss
a mismatch between those definitions and source-language intent.

**Unsigned hand review only.** No standalone checker was found on PATH.
The [comparison route](certificate_projections.md#comparison-boundary)
requires Cargo metadata and was excluded under #859. No parser, local
or linked proof check, solver, execution, R generation or P ⇒ R validation
ran. Mechanical treatment of the typed binders, finite separation and
proof steps remains open. No change to admission, pins or prior stops.
