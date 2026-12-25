# #39: minimum identification and conditional strict-successor conclusion

Continuing [#196](https://github.com/aabaa/mizar-evo-formal/pull/196#issuecomment-8070062283), this change retains the original bounded-separation definition and the two accepted comparison obligations in that PR. [#190](https://github.com/aabaa/mizar-evo-formal/pull/190#issuecomment-8068887640) remains the mathematical scope. No historical candidate was rerun.

## New proof obligations

- `PlanSuccessorSubsetAtCut`: any set m in the cut, when q is natural and p is the successor of a, contains p. From the complete cut law, membership in q gives the transitivity of m, and a∈m gives a⊆m; every object in p is either in a or equal to a.
- `PlanLeastCutSubsetSuccessor`: if m is additionally least in the cut, every set x∈m lies in a or equals a. The alternative a∈x would put x in the cut; leastness and transitivity would then imply m∈m, contradicting the guarded natural-element law of q. The set-member witness of transitive m extends the inclusion from sets to arbitrary objects. This is m⊆p, with no naturalness inheritance of m assumed.
- `PlanLeastCutEqualsSuccessor`: both inclusions, converted to the same full membership equivalence over arbitrary objects, imply m=p by extensionality.
- `PlanLeastCutSuccessorIn`: with the least member m explicitly supplied, its cut membership gives m∈q. The checked identification yields m=p; equality substitution through the representative m establishes p∈q. This relies only on the stated leastness guard, not the failed minimum-existence theorem.

The leastness predicate is the exact original 228-byte predicate slice (SHA-256 `a4d898a8e5667f9fca6b0f66106c90de4befd06e468a1c1838579d88dc74419b`) from #190 R2; it is a transparent definition of the guard, not an axiom or an assumption that a least member exists.

## Independent proof of strict cut minimum remains unproved

The separate proposed minimum-existence proof is preserved as a **comparison fragment only** in [minimum.miz](../../tests/capabilities/successor-cut-minimum/minimum.miz). It specializes the existing [#193 extrema results](https://github.com/aabaa/mizar-evo-formal/pull/193) to the cut, using nonemptiness and subset facts from #196. Exact same-entry assembly was necessary: imported theorem citations are not established by this comparator. Neither #193 nor #196 is awarded new proof credit in that comparison.

The new complete entry loaded and collected 71 items; Kernel checking returned `kernel.theorem.unproved`, exit 1. The new target is structurally row 70, but the failing item and proof step are **not observed**; no Kernel-success or release-registration result was emitted. The precheck's concern about equality-before-predicate normalization is a hypothesis, not an identified cause. The branch stopped without retry, alternate prefix or historical test. No accepted minimum-existence result, unconditional strict-successor membership or full `PlanSuccessorMonotone` follows.

The exact 5,924-byte measured entry (SHA-256 `7c494696854e03640453f72e6327abad5565d8108806a8907b333fa1b0a55fc4`) is assembled from four parts separated by one LF: the complete #193 source `formal/foundation/natural_extrema.miz` at `002eee9c3eb36565c5fd97983bd76acdce6e29cb` (1,518 bytes, SHA-256 `abd236806961c4c5ce8249c3e8f022d8f16c29c1c01c8ac7f7deb2c833c22d6c`); the #196 source at `53f0e5debdc9ae5820647030130274cdbbadfb2e` minus line 3 (the duplicate import); the exact #190 R2 least-predicate slice preserved in the production source of this PR; and the complete comparison fragment (1,770 bytes, SHA-256 `aa4d5f53e42dc1d0c5445ec40f638457f2edc27e82cf3181e69482dc1e196c95`). The cut definition appears once. The dependency on #193 is for reconstruction of the failed fixture only; the accepted successor_cut source does not import #193.

## Measured comparison outcomes

All comparisons used the fixed existing probe at `6a41df21970ca98c7549e5c134069dd03f91e567` (executable SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`). Each was its new target's first and only invocation, offline CPU-only with 60s elapsed/CPU limits. The unchanged package basis is documented in [#196 evidence](successor_cut_evidence.md): original `formal/fol/syntax.miz` from `94a252c69d40df8a67623819ed0169b890e5fdd4`, exact fixed package geometry. Prior verified prefix proofs appeared only as necessary dependencies of the new entry, not separately invoked.

| New target | UTC 2026-12-25 start → end | Observed result |
|---|---|---|
| Forward inclusion | 15:37:43.558341 → 15:37:44.112674 | 64 collected; row 63; Kernel schema 1; registration views 0; exit 0; empty stderr |
| Reverse inclusion | 15:43:29.141747 → 15:43:29.777011 | 66 collected; row 65; Kernel schema 1; registration views 0; exit 0; empty stderr |
| Minimum identification | 15:47:46.564844 → 15:47:47.243857 | 67 collected; row 66; Kernel schema 1; registration views 0; exit 0; empty stderr |
| Conditional strict-successor membership | 15:51:59.712287 → 15:52:00.377494 | 68 collected; row 67; Kernel schema 1; registration views 0; exit 0; empty stderr |
| Strict cut minimum | 15:48:58.909894 → 15:48:59.384933 | 71 collected; `kernel.theorem.unproved`; exit 1; failed row/step unknown |

The accepted prefix lengths of the final source are respectively 4,180, 8,785, 10,241 and 11,207 bytes. The exact input for strict cut minimum is the distinct composition above, not a shorter prefix of this final module.

| Original evidence | Forward | Reverse | Identification | Minimum attempt |
|---|---|---|---|---|
| Input source SHA-256 | `f961d70cc73297932899c47c65618dc93ce2f44d42b6584bd362a8e37dab932d` | `b7a252c48ebbd1d876a642d8591f7e674224484e89fe8d07ded7e256768c924f` | `99b2fa691d388969a490fc3f773fa6e2265fcee211cb374e64c5a2cb1f8d9cf7` | `7c494696854e03640453f72e6327abad5565d8108806a8907b333fa1b0a55fc4` |
| Inventory SHA-256 | `bf6a020f3a33cb84d5d8b0bc2f7e4113e06882beb8802e98ce14adf13dd3ef4d` | `cae7954c88fb3906dc6d2f0b6f000b3469a00748722354d3707eb10091dfb9f9` | `b840819eef0988aef0028a012eb3c5f205141720f03f5cdd4c5a1315d409f866` | `bb72e402540fa4eae9b1f0a1314b185257d4a45f1dbf4033c538b9dfe6f6e7eb` |
| Invocation SHA-256 | `680d5a4fae45dec965db3914ceff99c78b853aafa71ebac3a4502bb0fc31c4c4` | `10ea6f9022a0442f99680a3bf0cb060b76eadd7000c18b701398d899e1e6847c` | `3521a3cee072bac734b44e4673b42ca6bf683c8d86d785da72303154e075ab15` | `05c0b02dfdfc990b8dac66cbe1c4a666a9c535a69507a3bdab1db21367364b1f` |
| Precheck SHA-256 | `32b6be4445618c7d3c1f6c746ed1d74ad78b2c4b49d102aa678e9fc6e18abd0e` | `a0a9b78e548e408931923ec928057fd422e0796590aa8b22b9665c054dfff366` | `0c0a57b4cdc3737133c1c75f2288c74a3d197c7e3699510fed59a8bcc97ccecd` | `d2b6c7958c51a86c6a874dc3893f414531d949a37d26faccdc9b4fca828888af` |
| Raw stdout SHA-256 | `d236fabe621b884f810334a3e41f6787851a97df5c349c034e26a080f3822982` | `4415aa19ca03cb9062cd5cb18ccf3a11068f64e71f462c4910e8907db54dac0a` | `411a7a6aac9816e22f5a8c782f2a4d6af464f756a86640c94bee031e0db96695` | `96f3f11ae181f133ab25031095539c8426853c5835238e6b56dd3a0dd2e3ff67` |
| Original manifest SHA-256 | `a03a571e99b4ba2fe328a497f95a0522ca2d1d4a380e6045cd801fd835f11af6` | `a9259749c45b688e4ca78f16bc859baf889d7128d18f1d2717feb45c5bae4683` | `87732a76fa184e10e0b5c91703fac1c77723d9c01ef0006401661363801ae537` | `a27a99525b02fdef1d4252166b82a14b62968ffc35f0909e9c7c25e9197ab0b9` |

The conditional strict-successor membership input is all 11,207 bytes, SHA-256 `29ef9fe88bc8978f38f3a76c090c2235eda41ba0ab2b3a08960064248687b88a`; inventory `edf5c729789d722853651d8d7b45bd509593e177766c3d1f0e2a5db5a8d0c95c`; invocation `d24d3f6cdab4f46daa2407fe3d436429ecd95c0a38888d5f6e7cb81a61344039`; precheck `b3478a0af9dacb0d66c1e46fbf4fee2807340287709f298de767576174bddcac`; raw stdout `5dc8cf2a9cee29e2fa98f40d7032210c52e14d7742a8ba26c35e1c9d31ef7ab5`; manifest `5a6c1ad2702da0228bc6d1fbfdd5e0282aee48ab102ae337b0e4429430406f55`.

Accepted results have empty stderr SHA-256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` and complete 7/7 original manifests per invocation. The unproved minimum attempt's stderr SHA-256 is `e5ec5c12ad877301a74b59797540ab53bd5af4c888885c56409fc32ac80d46d4`, with all 15/15 original files matching its manifest. The full original input and output records remain separately preserved under approved local custody; no private logs or environment paths are committed. Independent audit is pending. This is only comparison acceptance: formal pin `22d63fd0673b9b00e589ef4c363f67ca350277ec` remains unchanged and untested, #188 signature wait and all HOLD/NO-RETEST remain unchanged, no claim of runtime, qualification or Kernel/TCB expansion, #39 remains OPEN.
