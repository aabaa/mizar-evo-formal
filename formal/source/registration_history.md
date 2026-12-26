# Registration histories up to a requested depth

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-03/v1 · LIB-01/v1 · FOL-01/v1 · job 200 · unsigned author comparison

**Run 16 checked nine proofs and seven private definitions** in the
[history fragment](registration_history.miz). Given a finite carrier U,
a seed F ⊆ U, `fol_successor(k,s)` and `fol_zero in k`, there exists
either a history of k strict bounded updates or a history ending at
some i ∈ k in conflict or equality with its bounded output. The
zero-update history needs just the first two premises. Each such history
admits a sequence selecting a fresh fact at every update.

The long branch makes **no** endpoint claim. The proof constructs the
history without a supplied run, step-existence theorem, enumeration,
model or termination assumption. It leaves [TypClosureTerminatesOrConflicts](type_registration_lemmas.miz#L76-L79)
and all original typed statements open.

## What the comparator checked

Fix W, p, q, J, U throughout. Write O(B) for
`reg_output(W,p,q,J,B,U)` from #252, entry lines 4014–4020.
It separates objects of U represented by sets b with b ∈ B or
`reg_infer(W,p,q,J,B,b)`. The latter uses **one** A ⊆ B and
either the singleton widening requirement or the pair (A,b) in J
(lines 2903–2915). Only B supplies premises. F always denotes the
original seed. G denotes the read at the last index of the current graph,
distinct in role from the free-ID context G in the typed sources.

[Rows 223–227](registration_history.miz#L4-L37) define halt, update, move,
history and reach. Halt means `typ_conflict(G)` or G = O(G). An update
uses successor keys and both actual reads B,C with B ⊆ U, no halt at B
and C = O(B). A history has a sequence D of length s = succ(k), reads
D[0] = F and D[k] = G, finite U, F ⊆ U and G ⊆ U, and an update at
each i ∈ k. Reach quantifies D,s,G together. [Early](registration_history.miz#L264-L269)
(row 232) requires a history and halt at its own last read strictly before
k. [Depths](registration_history.miz#L333-L340) (234) separates reachable
indices inside s. It requires no power set or set of all graphs.

| Linked row and fragment lines | Argument and direct theorem citations |
| --- | --- |
| [228 · Start, 39–94](registration_history.miz#L39-L94) | Every subset of zero is empty. Construct the empty sequence and use PilotMakeSuccessor (222) and RegPushAtSuccessor (125) to take D = pilot_push(0,0,F), s = pilot_succ(0), G = F. No conflict test is required at the endpoint. |
| [229 · Copy, 97–130](registration_history.miz#L97-L130) | Retain j,B,C verbatim via pair membership in the enlarged graph. The singleton, pair and successor membership guards used for existential elimination hold for each set itself. Copy alone makes no functionality claim. |
| [230 · Append, 134–240](registration_history.miz#L134-L240) | Given a history, no halt at G and H = O(G), row 217 bounds H in the same U. Rows 222 and 125 give the new length and graph with the last read. For i ∈ k use 229. At k take s,G,H. These cases exhaust s. The result is the history on pilot_push(D,s,H) at depth s and length pilot_succ(s). |
| [231 · Advance, 242–262](registration_history.miz#L242-L262) | Instantiates 230 with O(G) itself. The witness is that pushed graph, its successor length and O(G). The output equality is discharged by reflexivity. |
| [233 · Gap, 272–331](registration_history.miz#L272-L331) | For i ∈ k, reach at i and failure at its successor h, identify the length of the witnessed history with h by PlanSuccessorUnique (92). Advance (231) contradicts failure unless the last state halts. Retain i,D,s,G as the early witness. |
| [235 · Crossing, 342–394](registration_history.miz#L342-L394) | An exit from depths gives i ∈ k and h ∈ s. Membership gives reach at i. Reach at h would put h in depths by taking h itself. Apply 233. |
| [236 · Horizon, 396–468](registration_history.miz#L396-L468) | Row 228 puts zero in depths. If k is missing, RegMissingEdge (143) uses the minimum missing index after zero to find an exit. Apply 235. Otherwise read off reach at k. The supplied s bounds the search. Reach itself quantifies the length. |
| [237 · Strict, 471–545](registration_history.miz#L471-L545) | For each stored update and finite U, nonhalt excludes equality, and 217 gives finite C. Each b ∈ B lies in U and witnesses its own retention. The set-member guard inherited from U lifts retention to object inclusion. This gives reg_strict with the original reads. |
| [238 · Selection, 549–633](registration_history.miz#L549-L633) | Apply 237 to the same j,B,C at each i. This gives reg_strict_chain. RegIncreaseData (165) gives reg_chain, and RegFiniteSelection (172) uses the seed read to give reg_listed(D,k). Its witness N is a sequence of length k with reg_new(D,i,a) for each stored a at i ∈ k. |

## Exactness and remaining steps

The following compositions are **by hand**. They delimit the result.

* For the **same** U require, for every set b,
  `reg_infer(W,p,q,J,U,b) implies b in U`. At a recorded B,C,
  B ⊆ U is in the update. Specialize RegOutputAt (216, lines 4023–4063)
  at B,U,b and replace O(B) by C. This gives membership in C iff
  retention or inference from B, including every parallel consequence.
  PlanFiniteSubset (213) on B ⊆ U and RegOutputFinite (217) on O(B)
  supply both finite guards and hence set members. This would yield
  RegStepDef (188, lines 2917–2922). The same argument at G with
  G = O(G) would give a fixed step. A conflicting G takes the fatal
  branch even if equality also holds. The comparison did not combine
  these into a checked step or exact run.
* For example, take distinct sets a,b,c, empty W, J containing exactly
  ({a},b) and ({b},c), and F = {a}. With U = {a,b,c}, the successive
  outputs are {a,b} and {a,b,c}. With U = {a}, O(F) = F despite a
  missing immediate consequence b. Thus bounded equality alone cannot
  certify success. A seed containing opposite signs already halts at
  zero, regardless of further potential consequences.
* For the N in 238, row 183 (RegSelectedInjection, lines 2774–2820)
  takes that chain and list. Row 185 (RegSelectedRange, 2829–2898)
  takes those same witnesses, the seed and endpoint reads and G ⊆ U
  with A = U. Together they would give an injection from k into U
  avoiding F. The combined long-branch theorem stopped at intake.
  Ruling out a sufficiently large k still needs a checked enumeration
  and finite injection bound with the same witnesses. A repeating
  listing in FolFiniteDef alone supplies no duplicate-free enumeration.
  No #220 integration or claim that a cutoff is a terminal result.
* For [the typed step](registrations.miz#L189-L215), freeze S,V, the
  original context, R and W. Take p = V.set_symbol, q = V.object_symbol,
  and require (A,b) ∈ J iff some r ∈ R and t realize exactly
  `typ_instance(S,V,context,W,r,t,A,b)`. This J differs from activation
  evidence. Carry the full [requirements](types.miz#L150-L157), including
  the radix, through both directions. Widening uses row 189's singleton
  law. Prove database validity, vocabulary, term and literal typing,
  universe existence, F ⊆ U, rule closure of U and preservation of
  [typed states](registrations.miz#L154-L176). The exact instance relation
  and this bridge remain open. See [the helper targets](proof_plan_lemmas.miz#L18-L33),
  [trace and endpoint definitions](registrations.miz#L217-L269) and
  [original goals](type_registration_lemmas.miz#L58-L88).
  No arbitrary interpretation is assumed finite.

## Reproduction and scope

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The [specification pin](../../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See the
[SRC-03 authorities](types-registration.md#authority-and-selected-fragment)
including §§3.4 and 17.7 and the [foundation notation boundary](../foundation/README.md#authority-and-reuse)
for Chapters 9, 10, 13, 14 and 16. The prebuilt [imported probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
is comparison revision `6a41df21970ca98c7549e5c134069dd03f91e567` by
supplied provenance. Its SHA-256 was checked before each invocation.

Use a fresh copy of the supplied #252 05-bound package. Keep its entry
path `src/foundation/registration_closure.miz`, Cargo.toml, Cargo.lock,
empty src/lib.rs and complete fol/syntax, foundation/integers and
foundation/collections sources. Those three modules match this parent.
Append in the order shown, with LF preserved and no inserted bytes.

| Input, inclusive lines | Entry lines | Bytes, end exclusive | SHA-256 |
| --- | --- | --- | --- |
| fixed/accepted252 entry 1–4088 | 1–4088 | [0,125069) | `074fcc154f7a1a087528fa3a30ef8ef0bde7eb09b8b2d68719e6fbaf9c59430b` |
| [singleton.miz 298–303](../../tests/parsing/subsettrans/singleton.miz#L298-L303) | 4089–4094 | [125069,125224) | `d51d4dd35833e85b27c54e04bc66ac74db0c12bfc8a138abdeb4f1501cca3c77` |
| [singleton.miz 310–501](../../tests/parsing/subsettrans/singleton.miz#L310-L501) | 4095–4286 | [125224,131968) | `f45ba1eaad0254596594fc80e78ea9831cde7c09cf7ecfc31244316a5583a219` |
| registration_history.miz 1–633 | 4287–4919 | [131968,153501) | `8c8a4181732e5e5297502cc7f16986160474cb239bd5ff6189a689baa22f9c7d` |

Rows 218–222 reuse four private helpers and PilotMakeSuccessor.
Entry lines 52–56 already supply singleton lines 292–296 with private
visibility, and 58–62 equal 304–308. The positive, negative and fact
codes at 934–947 match types.miz 16–24 and 31–35 with the trailing
blank. Conflict and growth at 949–953 and 956–964 match registrations.miz
172–176 and 261–269. In the read-only reference checkout
`e634042d8028f0077c1df040f950f1b73be4bed9` the full registration_growth,
registration_bound, registration_closure and registration_step fragments
match entry lines 965–2720, 2735–2898, 2899–3601 and 3962–4088 respectively.
That checkout supplied no run inputs. The accepted package supplies the
finite-subset block at 3602–3961. No earlier entry ran alone.

From the Formal root the capture command was
`python3 -B ../evidence/compare.py 16-listing` with a fresh destination.
The script rejects duplicate entries. Equivalent assembly and invocation
for a fresh external directory E (absolute path) follow.

```bash
P="$E/package"
imported="$(realpath ../fixed/imported)"
cp -R ../fixed/accepted252/package "$P"
entry="$P/src/foundation/registration_closure.miz"
sed -n '298,303p;310,501p' tests/parsing/subsettrans/singleton.miz >> "$entry"
cat formal/source/registration_history.miz >> "$entry"
cd "$P" || exit 1
: > "$E/stdin.txt"
env -i HOME="$HOME" PATH="$PATH" CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= \
  ROCR_VISIBLE_DEVICES= GPU_DEVICE_ORDINAL= NVIDIA_VISIBLE_DEVICES=none \
  taskset -c 7 prlimit --cpu=60:60 -- timeout --signal=KILL 60s \
  "$imported" foundation.registration_closure indexed \
  < "$E/stdin.txt" > "$E/stdout.txt" 2> "$E/stderr.txt"
```

| Identity | SHA-256 |
| --- | --- |
| Processor | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |
| 05-bound before and after | `4fc36a37a6d498526a84e0ee405ff3c7be261fa063bf573a3c976ee4bda58ead` |
| 16 entry | `eb0230caf1f89b740d6d29c4d52a211c47e66dad825e1ae595c96276105931db` |
| 16 before and after | `f898ebf5257ed71af3616cba3a148d57127a84ca7cf3f380af67146525205f35` |
| 16 stdout | `cdb6d9870035c34c0b4fad752d170b5e90110b90c53db1e945d18851afc6c63d` |
| 18 negative entry | `d6bf5969d06c14b1e8ac71e8982e787d6e6f664c5579cabc7880cbdf4db0bce4` |
| Raw evidence manifest | `78cf0912c6857a0227c11d637aa9ec3ef5eb97f89f81439680809cd1fa2a9e15` |

## Observations and stop

UTC 2026-12-26. Each pass returned exit 0, Kernel schema 1 on the
comparison TG basis, all collected rows indexed, zero release registration
views and empty stderr. The first 218 indexed rows match the supplied
capture. Counts overlap. K means exit 1 with `kernel.theorem.unproved`.
S means exit 1 with `subset.source.unsupported_or_inconsistent` before a
collection count. Neither failure gives indexed rows or identifies a leaf.

| Input | Start | Wall s | Collected | Result |
| --- | --- | ---: | ---: | --- |
| 01 seed and copy | 20:36:11.703 | 2.731 | 230 | pass |
| 02 append and advance | 20:36:49.125 | 2.487 | 232 | K |
| 03 append | 20:36:54.679 | 2.465 | 231 | K |
| 04 separated reads, bound and graph witness | 20:37:11.124 | 2.798 | 231 | pass |
| 05 advance and gap | 20:37:35.309 | 2.877 | 234 | pass |
| 06 missing-index descent | 20:38:23.569 | 2.637 | 236 | K |
| 07 predecessor and index helpers | 20:38:45.633 | 2.560 | — | S |
| 08 separated descent premises | 20:39:08.791 | 2.598 | 236 | K |
| 09 reachable depths with constructed successor | 20:39:48.277 | 2.626 | 236 | K |
| 10 explicit successor | 20:40:03.166 | 2.633 | 236 | K |
| 11 crossing | 20:40:21.935 | 2.934 | 236 | pass |
| 12 horizon with explicit seed and positive index | 20:40:30.729 | 3.001 | 237 | pass |
| 13 pointwise update with finite guards and strict proof | 20:41:12.608 | 2.701 | — | S |
| 14 strict update | 20:41:23.557 | 3.022 | 238 | pass |
| 15 selection and pointwise update | 20:41:59.745 | 2.748 | — | S |
| 16 selection | 20:42:06.916 | 3.097 | 239 | pass |
| 17 counted history or early halt | 20:42:56.958 | 2.817 | — | S |
| 18 swapped witness | 20:43:03.095 | 2.782 | 239 | K |

18 changes only [line 200](registration_history.miz#L200) from
`take s, G, H;` to `take s, H, G;`. At k the preserved read is G and
at s the new read is H. Nonhalt forces G ≠ H, so functionality rules
out those reversed reads. This tests the proof witness. The statement
itself is unchanged. Work stopped after the control.

The external evidence retains each package and exact suffix, assembly
map, argv, cwd, environment, empty stdin, raw stdout and stderr, UTC
intervals, CPU and wall times, exits and hashes. Each suffix is the
snapshot of the working source for that run. Only 16 matches the delivered
file. From the evidence directory `python3 -B verify.py` checked the
captures and theorem citations and `sha256sum --quiet -c RAW_SHA256SUMS`
checked 295 files. Common inputs and tooling limit independence. Owner
review and independent audit remain pending.

No original definition changed. No build, network, official-pin or
local-only check, Algorithm or pilot execution, R generation, P ⇒ R
validation, reusable receipt or change to axioms, Kernel, TCB, Stage2,
HOLD or qualification. #39 remains open.
