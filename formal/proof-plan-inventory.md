# Theorem and example dependency inventory

ASSURE-05/v1 at baseline `3acc2c5348dce47afe742d61682dc1a2a3c82fbb`. Each
name below refers to its existing statement, not a replacement proposition.
Of the 146 correctness targets open at that baseline, four had authored
draft bodies. These were `TrDefinitionTypeSupportBeforeDeclaration`,
`AssureStageComposition`, `AssureAlgorithmOnPath`, `AlgNormalReturnContract`.
The four STG1 targets had statements only. See [proof status](../README.md#proofs-and-evidence) for subsequent work. Every row gives direct mathematical
prerequisites and an informal argument; none records a mechanically checked proof.
Rows sharing an argument group targets without merging their obligations.
See [the plan](proof-plan.md) for scope/hypothesis audit and blocked interfaces;
[the evidence plan](proof-plan-evidence.md) adds local recursive/loop invariants.

## Existing correctness targets

| Existing statements / owning file | Direct prerequisites | Informal proof sketch |
| --- | --- | --- |
| `BindingAlphaEquivalence`, `BindingFvExistsUnique`, `BindingFreshExists` ([source](fol/binding_lemmas.miz)) | Pair/tag separation; finite derivation induction; finite natural freshness | Canonical bound codes give alpha laws; collect exact FV by finite union; choose a natural outside finite used IDs. |
| `BindingShiftExistsUnique`, `BindingShiftZero`, `BindingShiftPreservesFv` ([source](fol/binding_lemmas.miz)) | Formation inversion; natural addition; witness independence | Mutual induction at ambient depth; shift bound indices only and compare complete output tables. |
| `BindingSubstExists`, `BindingSubstUnique`, `BindingSubstWellFormed`, `BindingSubstEmpty`, `BindingSubstIrrelevant` ([source](fol/binding_lemmas.miz)) | Shift existence; exact substitution/context graphs | Construct the simultaneous image without cascading; induction gives uniqueness/identities. WellFormed projects a guard and alone gives no existence. |
| `BindingSubstFv`, `BindingRenameFv` ([source](fol/binding_lemmas.miz)) | BindingFvExistsUnique; substitution/renaming formation | Induct through each constructor and binder; only actual used images contribute FV. |
| `BindingComposeExists`, `BindingSubstComposition` ([source](fol/binding_lemmas.miz)) | BindingSubstExists/Unique; finite graph operations | Compose images at the proper contexts/depth; constructor induction equates sequential and composite results. |
| `BindingOpenExistsUnique`, `BindingCloseExistsUnique`, `BindingOpenClose`, `BindingCloseOpenFresh` ([source](fol/binding_lemmas.miz)) | Shift/substitution; freshness; natural-index arithmetic | Track nearest binder and cutoff; inverse in the reverse direction needs freshness in the original fragment. |
| `ModelPushExistsUnique` ([source](fol/semantics_lemmas.miz)) | Exact tuple graph; successor; pair injectivity | Insert at zero and shift every old stack index; exact domain gives uniqueness. |
| `ModelTraceExists`, `ModelValueExistsUnique` ([source](fol/semantics_lemmas.miz)) | FOL formation/witness independence; ModelPushExistsUnique; set/function-space formation | Construct every row table for all environments in a valid nonempty-domain interpretation; compare traces by syntax induction. |
| `ModelFreeVariableAgreement` ([source](fol/semantics_lemmas.miz)) | ModelValueExistsUnique; exact FV | Mutual semantic induction with the same stack; assignments agree on actual free occurrences. |
| `ModelAssignmentSubstExistsUnique`, `ModelTermSubstitution`, `ModelFormulaSubstitution` ([source](fol/semantics_lemmas.miz)) | BindingSubstExists/Unique; ModelValueExistsUnique; exact maps; push/lift compatibility | Construct assignment pullback once; simultaneous term/formula induction at arbitrary depth. |
| `ModelOpening`, `ModelUniversalClause`, `ModelExistentialClause` ([source](fol/semantics_lemmas.miz)) | ModelPushExistsUnique; opening formation; ModelValueExistsUnique | Relate binder removal to stack push; derive quantifier truth from complete semantic tables. |
| `ModelConsequenceLaws`, `ModelUnsatisfiableConsequence` ([source](fol/semantics_lemmas.miz)) | Exact theory/formation; classical local semantics | Quantify over one common model/assignment; empty model class is vacuous and supplies no consistency result. |
| `TypGuardCorrespondence`, `TypConjunctionCorrespondence` ([source](source/type_registration_lemmas.miz)) | ModelValueExistsUnique; Boolean/quantifier clauses; finite enumeration | Induct over exact signed guards/conjunction construction; preserve base applicability and term value. |
| `TypObligationExists` ([source](source/type_registration_lemmas.miz)) | Finite enumeration; BindingCloseExistsUnique; formation | Construct the selected existence/coherence formula; no validity or activation follows. |
| `TypObligationCorrespondence`, `TypObligationWitnessIndependence` ([source](source/type_registration_lemmas.miz)) | TypGuardCorrespondence; TypConjunctionCorrespondence; ModelUniversalClause/ExistentialClause | Evaluate each registration kind; different conjunction orders need semantic equivalence, not syntactic equality. |
| `TypInhabitationSound`, `TypInstanceSound` ([source](source/type_registration_lemmas.miz)) | TypObligationCorrespondence; valid common model/assignment; exact full-type support | Extract an actual inhabitant or apply all guarded antecedents; existential registration never propagates onto arbitrary t. |
| `TypStepSound` ([source](source/type_registration_lemmas.miz)) | TypInstanceSound; justified database; true initial facts; core set-to-object | Every exact new consequence is true at the same assignment. |
| `TypUniverseExists` ([source](source/type_registration_lemmas.miz)) | PlanFiniteProduct; finite signed-literal construction | Construct exact finite subjects by finite literals; no synthesized terms. |
| `TypStepInflationaryMonotone` ([source](source/type_registration_lemmas.miz)) | Exact TypStepDef; subset transitivity | Old facts remain; every antecedent subset of F is also a subset of larger K. |
| `TypStrictGrowthBound` ([source](source/type_registration_lemmas.miz)) | PlanTraceUniverse; TypStepInflationaryMonotone; finite choice by induction | Select a new fact per strict round; earlier inflationarity makes choices distinct and outside seed. |
| `TypClosureTerminatesOrConflicts` ([source](source/type_registration_lemmas.miz)) | TypUniverseExists; PlanStepExistsUnique; TypStrictGrowthBound; PlanFiniteInjectionBound | Iterate while strict and conflict-free; too many strict rounds contradict finiteness; include initial conflict and empty universe. |
| `TypClosureLeast`, `TypClosureUnique` ([source](source/type_registration_lemmas.miz)) | TypStepInflationaryMonotone; finite trace induction | Each round stays inside every fixed point above seed; apply leastness in both directions for uniqueness. |
| `TypClosureSound`, `TypCommonModelExcludesFatal` ([source](source/type_registration_lemmas.miz)) | TypStepSound; trace induction; opposite literals cannot both hold | Propagate seed truth; exclude fatal only under justified common-model hypotheses. |
| `TypSuccessFatalDisjoint` ([source](source/type_registration_lemmas.miz)) | PlanStepExistsUnique; fixed-point persistence; trace comparison | Two traces from the same seed agree on their shared prefix; a conflict-free fixed point cannot reach conflict. |
| `TypActivationNoRetroactivity` ([source](source/type_registration_lemmas.miz)) | Exact local/import order domains; natural strict order | An imported key has no local position; a local position outside site cannot activate. |
| `TypKnownTypeSound` ([source](source/type_registration_lemmas.miz)) | ModelValueExistsUnique; TypGuardCorrespondence; all required facts true | Evaluate existing formed t and combine every normalized type guard; no inhabitation evidence is manufactured. |
| `DefClosureCorrespondence` ([source](source/definition_lemmas.miz)) | BindingCloseExistsUnique; ModelOpening; quantifier clauses | Induct over the finite free-ID closure under one assignment, not separate premise closures. |
| `DefSignatureExists`, `DefBundleExists`, `DefAxiomExists` ([source](source/definition_lemmas.miz)) | Fresh symbol; finite graph/sequence construction; binding formation | Construct exact extended arity map, finite goal-kind domain and guarded defining formula. |
| `DefIntroductionCorrespondence`, `DefBundleWitnessIndependence`, `DefAdmissibleIntroductionSound` ([source](source/definition_lemmas.miz)) | DefClosureCorrespondence; TypGuardCorrespondence; old-model goal truth | Case split by declaration kind; equals without coherence uses separate result typing; admissibility supplies exact old goals. |
| `DefOldFormulaPreserved` ([source](source/definition_lemmas.miz)) | PlanOldTermPreserved; model quantifier clauses; formation in BOTH S and N | Mutual induction preserves old tables and equal-domain stacks; new formation premise excludes arity-change counterexample. |
| `DefModelExpansion` ([source](source/definition_lemmas.miz)) | DefAdmissibleIntroductionSound; exact total table construction; DefOldFormulaPreserved | Extend only the fresh symbol, using unique typed results or old RHS; fixed default outside declared domain; retain old model/domain. |
| `DefConservativeExtension` ([source](source/definition_lemmas.miz)) | DefModelExpansion; DefOldFormulaPreserved; formation under def_signature | Expand any old B-model, apply extended consequence, then restrict old p; no model-existence theorem is assumed. |
| `DefMissingReceiptBlocksRelease`, `DefModeNeedsExactInhabitation`, `DefLocalAvailabilityStrict`, `DefReleaseAddsOnlyDefinition`, `DefParameterReturnNeedExactInhabitation` ([source](source/definition_lemmas.miz)) | Exact release/admissibility/availability definitions; graph order | Project required receipt/full-type/order clauses; distinguish semantic introduction, authentic receipt and the exact one-axiom release. |
| `SpcReflexive`, `SpcTransitive`, `SpcGuardSound` ([source](source/elaboration_lemmas.miz)) | TypClosureLeast/Unique/Sound; conflict-free type closure | Closure inclusion yields preorder; common-model truth gives guarded semantic widening. |
| `SpcResolutionExists`, `SpcResolutionUnique`, `SpcUniqueSelection`, `SpcFiniteOutcome`, `SpcNoLostCandidate` ([source](source/elaboration_lemmas.miz)) | Finite candidate sets; exact closures; pair/graph equality | Enumerate all viable candidates before dominance; keep equivalent-root ambiguity; no order-based winner or lost candidate. |
| `CoeCannotNarrow`, `CoeIdentity` ([source](source/elaboration_lemmas.miz)) | SpcTransitive; exact widening relations | Unfold strict direction/identity-term clauses; no conversion creates new denotation. |
| `TplInstanceUnique`, `TplCompletePending`, `TplInstanceSound` ([source](source/elaboration_lemmas.miz)) | BindingSubstUnique; ModelFormulaSubstitution; complete pending guards | Instantiate values capture-safely; retain every parameter/side condition; semantic template meaning is an explicit premise. |
| `RedStepDecreases`, `RedStepDeterministic`, `RedNormalizationExists`, `RedNormalFormUnique`, `RedStepSound` ([source](source/elaboration_lemmas.miz)) | Finite term measure/well-founded induction; fixed priorities; substitution semantics; justified rule/guard truth | Use fixed innermost/pattern/guard/FQN strategy; derive decreasing size, unique selected step/trace and conditional denotation preservation; no arbitrary confluence claim. |
| `TrTranslationExists`, `TrTranslationUnique`, `TrSourceMeaningExists`, `TrTermMeaningPreserved`, `TrFormulaMeaningPreserved` ([source](source/translation_lemmas.miz)) | PlanSourceChildEarlier; PlanResolutionUnique; FOL formation/binding/semantics | Simultaneous source-node induction, exact allocated free IDs and guarded binder translation; source meaning is independently defined. |
| `TrSequentClosureCorrect` ([source](source/translation_lemmas.miz)) | DefClosureCorrespondence; semantic substitution/context agreement | Close the entire implication under one G and shared assignment, retaining every selected premise. |
| `TrLedgerNoSelfDependency`, `TrSupportTransitive` ([source](source/translation_lemmas.miz)) | Natural event order; exact ledger/support domains | Derive strict earlier keys and row-wise support closure from the existing relations. |
| `TrTheoremObligationsSuffice`, `TrSourceTheoremSufficiency` ([source](source/translation_lemmas.miz)) | TrSequentClosureCorrect; TrFormulaMeaningPreserved; complete proof-leaf induction | Use only justified core B and all Q leaves; preserve lexical hypotheses and source proof skeleton. |
| `TrRegistrationConditionalSound` ([source](source/translation_lemmas.miz)) | TypObligationCorrespondence; exact registration-use and premise truth | Use actual true old premises plus closed sequent truth; generated implication alone is insufficient. |
| `TrDefinitionRowsSuffice`, `TrConditionalDefinitionExpansion` ([source](source/translation_lemmas.miz)) | DefIntroductionCorrespondence; separate equals result goal; DefModelExpansion construction | All exact old introduction goals true before fresh extension; conditional here means pending use of UNCONDITIONAL definitions. |
| `TrComparisonSufficiency` ([source](source/translation_lemmas.miz)) | FOL consequence composition; tr_sufficient; independently valid P | Apply P⇒R at the justified common background; validation alone does not provide P validity. |
| `TrDefinitionDeclarationBoundary`, `TrDefinitionTypeSupportBeforeDeclaration` ([source](source/translation_lemmas.miz)) | Exact natural ledger/support; TrDefinitionTypesDef; TrTypeUseDef; TrRegistrationUseDef | Full type/static support precedes frozen declaration; own introduction-goal support precedes extension. The baseline included a draft body. |
| `TrStagedObligationsSuffice` ([source](source/translation_lemmas.miz)) | AssurePremisesAtEvent; old-goal truth; expansion/reduct; finite path-prefix construction | Simultaneous prefix/model/earlier-claim induction with authentic requests/static stamps, initial model and exact stage validity. |
| `TrStagedClosedClaimSuffices`, `TrStagedSourceClaimSuffices` ([source](source/translation_lemmas.miz)) | tr_path_claims; exact empty lexical context; TrFormulaMeaningPreserved | Instantiate path truth at actual claim signature and common assignment; source correspondence stays separate. |
| `AssureContextRestriction` ([source](soundness_lemmas.miz)) | Exact assignment restriction; semantic induction at changed context | Restrict allocation and agree on actual old free values; same-context FV agreement alone is insufficient. |
| `AssurePathBackground` ([source](soundness_lemmas.miz)) | Finite model-path induction; DefOldFormulaPreserved; PlanBoundaryDomain | Initial B plus only licensed e<i extension axioms stay true, including terminal boundary. |
| `AssurePremisesAtEvent` ([source](soundness_lemmas.miz)) | AssurePathBackground; context restriction/lifting; reduct preservation; earlier-claim induction | Derive background/lexical/earlier-claim/definition-origin truth at one consumer assignment; no current-goal induction premise. |
| `AssureStageComposition` ([source](soundness_lemmas.miz)) | TvBasisStageValidityTransfer; TrStagedObligationsSuffice | The baseline draft combined two theorem targets with actual P stage validity and external authentication without discharging them. |
| `AssureAlgorithmOnPath` ([source](soundness_lemmas.miz)) | AssurePathBackground; AlgReferencePartialSound/TotalSound | The baseline draft applied resolved VC soundness at actual boundary S_i,B_i, including the empty earlier ledger. The baseline recorded no body acceptance. |
| `AssureStg1FirstExtension`, `AssureStg1SecondOldGoals`, `AssureStg1SecondExtension`, `AssureStg1TerminalClaim` ([source](soundness_stg1.miz)) | DefExampleOldModel; old-goal/guard semantics; expansion/reduct and identity equality | Use exact {0,1} model and f(x)=x, then g(x)=f(x); retain U={0,1,3,5}, old result goal 3 and all transitive support. Concrete witnesses require proof beyond the table. |
| `AlgUpdateUnique`, `AlgUpdateExists` ([source](source/algorithm_lemmas.miz)) | PlanGraphExtensional; exact finite store graph update | Overwrite one in-domain variable, preserve all other entries and valid domain values. |
| `AlgAssignmentPreCorrect`, `AlgPickPreCorrect` ([source](source/algorithm_lemmas.miz)) | ModelOpening; semantic substitution; fresh IDs; store updates; model validity where required | Relate old-store RHS/candidates to successor stores; retain A37 validity guard and Pick nonempty/every-choice clauses. |
| `AlgImmutableFrame`, `AlgScopedExit` ([source](source/algorithm_lemmas.miz)) | Finite step/control-stack induction; exact writable set/body shape | Unwritten variables retain values; innermost loops consume break/continue; well-formed body cannot terminate with unresolved exits. |
| `AlgReferencePartialSound` ([source](source/algorithm_lemmas.miz)) | Assignment/Pick lemmas; continuation/exit simulation; cutpoint invariant; complete valid VCs | Structural derivation and finite trace induction establish return postcondition and assertion safety in a common valid model. |
| `AlgReferenceTotalSound` ([source](source/algorithm_lemmas.miz)) | AlgReferencePartialSound; genuine Nat; immutable rank snapshots; progress; well-founded induction | Prove finite return existence, exclusion of every given infinite trace and no-successor-return, besides safety; all Pick choices covered. |
| `AlgNormalReturnContract` ([source](source/algorithm_lemmas.miz)) | AlgReferencePartialSound; actual returned configuration; AlgPartialDef | Existing draft body projects the postcondition after an actual finite return; function equality alone is insufficient. |
| `AlgPackageCoversAll`, `AlgGenerationExists` ([source](source/algorithm_lemmas.miz)) | Exact finite derivation/VC unions; fresh-ID generation; sequent closure; ledger/support | Construct all annotated-calculus VCs and preserve every occurrence/rule/edge plus prerequisites; equal formula sets alone do not show coverage. |
| `TvGoalRuleSound`, `TvLocalRuleSound` ([source](validation_lemmas.miz)) | FOL semantics; identity/conjunction projection; TrSequentClosureCorrect | Prove supported exact fast paths then premise weakening under the same full context/assignment. |
| `TvBasisSufficient`, `TvBasisConditionalComposition` ([source](validation_lemmas.miz)) | TvLocalRuleSound; exact admitted bundles/mapping/coverage; independent production validity | All actual R rows have a successful sound basis; compose implication with separately established P validity. |
| `TvStageEmbedding`, `TvStageBackgroundWellFormed`, `TvStageSequentClosure` ([source](validation_lemmas.miz)) | Fresh arity-preserving extensions; initial closed B; finite schedule; formation induction | Embed old formulas and whole closure witnesses; B_i contains only earlier extension axioms, without asserting their truth. |
| `TvBasisStageLocalRules`, `TvBasisStageValidityTransfer` ([source](validation_lemmas.miz)) | TvStageEmbedding/BackgroundWellFormed/SequentClosure; TvLocalRuleSound | Recover rule at exact common row S_i,B_i then transfer actual stage validity; terminal validity cannot be pulled backward. |
| `EvidenceSequentSubstitution`, `EvidenceUniversalEigenvariable`, `EvidenceExistentialEigenvariable`, `EvidenceEqualityReplacement` ([source](fol/evidence_lemmas.miz)) | ModelFormulaSubstitution; ModelOpening; FV/freshness; identity equality | Whole-sequent pullback, arbitrary eigenvalue extension and identical term values justify rules, with no schema trust. |
| `EvidenceReplaySound`, `EvidenceRefutationSound` ([source](fol/evidence_lemmas.miz)) | Preceding four evidence targets; exact earlier-row/parent induction; classical negation | Every replay row is locally entailed under its actual premises; refute premises plus NEGATED exact goal. |
| `RupOrderedSound`, `RupTransitionPreservesModels`, `RupRefutationSound` ([source](fol/evidence_lemmas.miz)) | Exact maps/prefixes; residual unit/conflict invariant; finite trace induction | Preserve one countervaluation through ordered unit steps and add/delete transitions, contradict final empty clause of exact C0. |
| `SatEncodingDeterministic` ([source](fol/sat_evidence_lemmas.miz)) | PlanSatAdditionCorrespondence; PlanSatAppendCorrespondence; PlanSatChildBeforeParent; occurrence/postorder/bijection and clause-boundary uniqueness | For fixed atom IDs, exact occurrence order and truth-row/block concatenation determine aux,V,C0; no semantic argument needed. |
| `SatInstancesPreserveTruth` ([source](fol/sat_evidence_lemmas.miz)) | EvidenceReplaySound; sat_instances exact D domain | Apply each instance derivation at the SAME M,g satisfying Delta, including all equality instances. |
| `SatEncodingModelExtension` ([source](fol/sat_evidence_lemmas.miz)) | PlanSatTruthValuation; PlanSatExclusionTruth; exact block/root concatenation and initial clause IDs | Extend atom truth in occurrence postorder; each exclusion and true-root unit is satisfied, yielding model of exact C0. |
| `SatCountermodelToCnf`, `SatEvidenceSound` ([source](fol/sat_evidence_lemmas.miz)) | SatInstancesPreserveTruth; SatEncodingModelExtension; RupRefutationSound | A,p countermodel satisfies Delta and hence exact C0; RUP refutation contradicts it. No converse or production encoding equivalence. |
| `EcLogicalSound` ([source](../checker/lemmas.miz)) | EvidenceReplaySound; EvidenceRefutationSound; SatEvidenceSound | Split exact ec_logical route; Algorithm/result-shape and external admission/authentication are separate. |

<a name="added-open-helpers"></a>

## Helpers added by #37

#37 added 28 statements without proof bodies, importing definitions only.
They supply missing construction/local facts, never axioms for semantic gates.

| File / exact targets | Prerequisite and argument |
| --- | --- |
| `PlanPairInjective`, `PlanGraphLookup`, `PlanGraphExtensional`, `PlanBoundaryDomain` ([source](foundation/collection_lemmas.miz)) | Kuratowski pair injectivity, extensional sets and exact graph/successor definitions; derive lookup admission/functionality and pointwise equality. |
| `PlanSequencePrefix`, `PlanAppendExistsUnique` ([source](foundation/collection_lemmas.miz)) | Finite graph restriction/insertion and successor; form exact prefix/append graph then use extensionality. |
| `PlanNaturalAddition`, `PlanConcatExistsUnique` ([source](foundation/collection_lemmas.miz)) | Natural induction constructs successor table; addition/index partition gives concatenation existence/uniqueness. |
| `PlanLookupExistsUnique`, `PlanPutExistsUnique`, `PlanRemoveExistsUnique` ([source](foundation/collection_lemmas.miz)) | Exact finite domain, pair/tag separation, finite insertion/removal; absence differs from stored empty payload. |
| `PlanFiniteSetOperations`, `PlanFiniteProduct` ([source](foundation/collection_lemmas.miz)) | Finite enumeration induction plus set formation; construct extensional union/intersection/difference/product, including empty sets. |
| `PlanEnumerationExists`, `PlanEnumerationLengthUnique`, `PlanFiniteInjectionBound` ([source](foundation/collection_lemmas.miz)) | Remove duplicate witness values, prove finite pigeonhole by natural induction, then invariant enumeration length and injection bound. |
| `PlanSourceChildEarlier`, `PlanResolutionUnique`, `PlanSelectionExcludesErrors` ([source](source/proof_plan_lemmas.miz)) | Source row/link ordering; selected candidate uniqueness and exact graph domains; definitions exclude both missing and ambiguous. |
| `PlanStateInUniverse`, `PlanStepExistsUnique`, `PlanTraceUniverse` ([source](source/proof_plan_lemmas.miz)) | Finite consequence-set construction and exact step; finite trace induction gives initial containment and universe bound. |
| `PlanOldTermPreserved` ([source](source/proof_plan_lemmas.miz)) | Mutual semantic induction with the existing strengthened DefOldFormulaPreserved, equal domain/old tables and formation in BOTH signatures. |
| `PlanSatAdditionCorrespondence`, `PlanSatAppendCorrespondence`, `PlanSatChildBeforeParent` ([source](fol/encoding_lemmas.miz)) | Unfold existing witness relations; finite sequence extensionality and child-path proper extension prove postorder edge. |
| `PlanSatExclusionTruth` ([source](fol/encoding_lemmas.miz)) | Boolean valuation functionality and exact set membership: a complement literal is true iff the corresponding coordinate differs; repetitions allowed. |
| `PlanSatTruthValuation` ([source](fol/encoding_lemmas.miz)) | Valid same M,g, finite occurrence map and ID bijections; atomic semantic truth then fresh auxiliary postorder extension. No root-truth premise is needed for this valuation alone. |

## TR-03 Algorithm contract inventory

The #37 baseline covers 25 Algorithm bodies in the five corrected #16 modules.
Where an explicit ensures is absent, the table gives a **planned** local
refinement conclusion, not an existing contract or established fact. All
require callable finite library/predicate bindings, actual direct-import/type
acceptance and normal-return refinement. See [TR-03 progress](../README.md#reference-generation-and-comparison)
for execution and the [later contracts](../README.md#proofs-and-evidence) for proof status.

| Owning module / routines | Actual contract boundary and planned proof |
| --- | --- |
| [values](../tracer/values.miz): `trc_subset`, `trc_reachable` | Subset has finite-input requires and exact 0/1 iff ensures. Reachable has finite-carrier/roots requires, no ensures: prove exact least root/edge closure by strict finite growth, independent of traversal order. |
| [resolution](../tracer/resolution.miz): `trc_slice`, `trc_validate` | Explicit ensures give exact Boolean slice decision and Ok(0) implies S0 structure. Prove natural endpoints, empty-slice bounds, every token/row/parent check; malformed/recovered/unsupported input cannot gain the corresponding success conclusion. |
| [resolution](../tracer/resolution.miz): `trc_ancestry`, `trc_later_region`, `trc_scopes`, `trc_environment`, `trc_resolve` | Ancestry requires a sequence; scopes requires S0. Resolver's Ok tag implies env_resolution. Other local conclusions are planned: exact reflexive descendant, later sibling region, declaration/lexical region maps and dependency/public visibility closure. Combine complete role-specific candidates and unique selection; finite enumeration and exact scope graphs establish existence/uniqueness and termination on valid finite inputs. |
| [typing](../tracer/typing.miz): `trc_s0_types`, `trc_requirements`, `trc_instances`, `trc_step`, `trc_conflict` | S0 typing requires env_resolution; the remaining routines have no explicit ensures. Plan exact S0 term/guard maps, full normalized requirements, every single-consequent existing-term instance, exact typ_step and opposed-literal decision under formed finite inputs. Formula/guard generation does not assert their truth. |
| [typing](../tracer/typing.miz): `trc_closure`, `trc_active`, `trc_inhabitation`, `trc_check_type` | Closure/active Ok-tag ensures refine typ_closure/activation. Inhabitation requires database validity and ensures exact Boolean decision. Type query has no ensures: plan full guard and introduction inhabitation result, relative to actual completed closure and justified completeness. Reuse #40; true seed/model and authentic J remain separate soundness premises. |
| [prerequisites](../tracer/prerequisites.miz): `trc_support`, `trc_registration_table`, `trc_choices` | No explicit ensures. Plan exact relevant row-wise transitivity, each registration's own earlier origin/use support, and all antecedent support combinations. Prove finite construction/uniqueness of extensional successful results; no arbitrary fixed-point or aggregate-support substitute. |
| [prerequisites](../tracer/prerequisites.miz): `trc_conditional_closure`, `trc_conditional_type` | Closure requires formed database/support table/seed and ensures Ok implies trc_completed. Query requires that exact completed derivation; no ensures. Plan exact returned alternatives/full guard and inhabitation union, eligible only under the complete identical context/site/assignment/seed tuple. Finite U×P(K) proves bounded saturation; reuse and semantic seed truth are separate. |
| [definitions](../tracer/definitions.miz): `trc_definition_candidate`, `trc_definition_use` | Candidate ensures its exact Ok((a,K)) implies tr_definition_introduction; use has no ensures. Plan exact success-shape and later-use refinement to tr_definition_use, authentic frozen snapshot/static receipt, declaration/extension ordering and full support. No semantic proof search or accepted release is supplied. |

Loop measures are remaining finite scans or strict growth inside the fixed
carrier/support universe; finite computable equality, map access and all
mathematical predicate tests still need executable bindings. A relational
well-formedness guard is neither a decider nor its termination proof. Unordered
iteration may choose different error details; uniqueness claims here concern
extensional successful results, not arbitrary diagnostic selection.

## Existing examples and prose obligations

The 542 baseline `open theorem` items are case expectations, including malformed/invalid
cases. Their full names and propositions remain in the linked files; the first
and last names identify each complete source-order range. No example is executed
or proved by this inventory. Example counts are not counts of general lemmas.

| Complete example file | Baseline items | Source-order endpoints | Proof-plan use |
| --- | --- | --- |
| [fol/examples.miz](fol/examples.miz) | 57 | `SignatureValid` through `VariableHeadInvalid` | FOL formation, malformed tags/arity/scope and constructor distinctions |
| [fol/binding_examples.miz](fol/binding_examples.miz) | 47 | `BindingNestedScope` through `BindingCloseOpenWithoutFreshInvalid` | Nested binders, capture, simultaneous substitution and freshness |
| [fol/semantics_examples.miz](fol/semantics_examples.miz) | 54 | `ModelTwoElementInterpretation` through `ModelNoSelfSupportingTrace` | Invalid models, table/assignment totality, quantifiers, substitution and vacuity |
| [foundation/examples.miz](foundation/examples.miz) | 52 | `EmptySequence` through `TreeSelfSupportInvalid` | Containers, absence vs empty, exact integers/division, bytes/trees |
| [source/examples.miz](source/examples.miz) | 70 | `SrcEmptyFixtureStructural` through `SrcAlternativesCannotEnterS0` | AST/link/span structure and unsupported forms; no source-fidelity proof |
| [source/environment_examples.miz](source/environment_examples.miz) | 50 | `EnvEmptyEnvironment` through `EnvMalformedRoleEntryInvalid` | Shadowing, role separation, visibility, missing/ambiguous candidates |
| [source/type_registration_examples.miz](source/type_registration_examples.miz) | 55 | `TypExampleVocabulary` through `TypExampleUnknownRefinedType` | Closure, all antecedents, fatal conflict, inhabitation and strict activation |
| [source/definition_examples.miz](source/definition_examples.miz) | 49 | `DefExampleVocabulary` through `DefExampleAttributedReturnWithEvidence` | Exact goals, receipts/order, successful release/model expansion |
| [source/elaboration_examples.miz](source/elaboration_examples.miz) | 44 | `ElbSpecificity` through `ElbReductionMissingTypeFact` | Complete alternatives, widening, template capture and reduction priorities |
| [source/translation_examples.miz](source/translation_examples.miz) | 47 | `TrFalseTheoremEndToEnd` through `TrEarlierRegistrationSupportsDeclaration` | Whole sequents, staged supports, false-premise and late-registration controls |
| [source/algorithm_examples.miz](source/algorithm_examples.miz) | 17 | `AlgExampleReturnHasNoFallthrough` through `AlgExampleMalformedAssignmentModel` | Resolved VC cases and A37 invalid-model guard; retain all 37 prose groups |

FOL-04 hand groups and ASSURE-03 regression Algorithms are separately inventoried
in [evidence examples](fol/evidence-examples.md), [evidence tests](../tests/evidence/README.md)
and [corrected contracts](../checker/contracts.md); they are not added to the
542 theorem-item count. Source and Tracer hand cases likewise remain in their
own fixture indexes. In particular retain Algorithm A01–A37, all existing
TR-03 support/closure negatives and STG1 prefix/terminal controls.

AC and AS in [SRC-07](source/algorithms.md), finite model-prefix construction,
conditional-definition guards/unfolding and recursive encoding subtree refinement
remain prose targets with precise missing relations in the plan. TR-03–06
Algorithm `requires`/`ensures` clauses specify refinement targets. The
[proof handoff](../README.md#proofs-and-evidence) assigns the proofs from
#24 to #56. Evidence Algorithms stay with #25. No operational returns
relation or extra proved facts are assumed.
