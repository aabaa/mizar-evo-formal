#!/usr/bin/env bash
# #25, ASSURE-03/v1. Run from the repository root with cargo-mizar
# from aabaa/mizar-evo 09c54809c52571c1300f9ac5ce12dcfe92014306 on PATH.
# Default: #148. Later steps: --append, --witness, --sequence, --write, --successor and --transition.
# --trace, --history, --initial, --ending, --hints, --scan, --singleton, --finite, --enumeration, --size-tests, --negate, --unit-valid, --primitives, --one-size, --cursor, --dedup, --reach, --natural, --cardinality, --size-cursor, --sequence-rows, --lookup, --active-read and --hint-limit select distinct mutations in the same module.
# --add-tag selects the checked Add projection and early-return bridge.
# --last-seed selects the final nonempty initialization step.
# --fresh-graph selects finite graph preservation under fresh insertion.
# --seed-key selects the one-based initialization write and its freshness proof.
# --seed-all selects the entire mathematical scan, including the empty input.
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
export CARGO_TARGET_DIR="$work/target"
mkdir -p "$work"/src/{checker,fol}
cp formal/fol/{syntax,rup}.miz "$work/src/fol/"
mode=${1-}
if [[ $mode = --trace || $mode = --history || $mode = --initial || $mode = --ending || $mode = --hints || $mode = --scan || $mode = --singleton || $mode = --finite || $mode = --enumeration || $mode = --size-tests || $mode = --negate || $mode = --unit-valid || $mode = --primitives || $mode = --one-size || $mode = --cursor || $mode = --dedup || $mode = --reach || $mode = --natural || $mode = --cardinality || $mode = --size-cursor || $mode = --sequence-rows || $mode = --lookup || $mode = --active-read || $mode = --hint-limit || $mode = --add-tag || $mode = --last-seed || $mode = --fresh-graph || $mode = --seed-key || $mode = --seed-all ]]; then set -- --transition; fi
case "${1-}" in
  '') module=rup_link ;;
  --append|--witness|--sequence|--write|--successor|--transition)
    module=rup_append
    mkdir "$work/src/foundation"
    cp formal/foundation/{integers,collections}.miz "$work/src/foundation/"
    cp checker/rup_link.miz "$work/src/checker/"
    if [[ $1 = --witness || $1 = --sequence || $1 = --write || $1 = --successor || $1 = --transition ]]; then
      module=rup_witness
      cp checker/rup_append.miz "$work/src/checker/"
    fi
    if [[ $1 = --sequence || $1 = --write || $1 = --successor || $1 = --transition ]]; then
      module=rup_sequence
      cp checker/rup_witness.miz "$work/src/checker/"
    fi
    if [[ $1 = --write || $1 = --successor || $1 = --transition ]]; then
      module=rup_write
      cp checker/rup_sequence.miz "$work/src/checker/"
    fi
    if [[ $1 = --successor || $1 = --transition ]]; then
      module=rup_successor
      cp checker/rup_write.miz "$work/src/checker/"
    fi
    if [[ $1 = --transition ]]; then
      module=rup_transition
      # Only the four unmodified mathematical definitions used here.
      # The complete Tracer and Algorithm are outside this linked check.
      mkdir "$work/src/tracer"
      {
        echo 'import formal.fol.syntax;'
        sed -n '8,18p;53,63p' tracer/values.miz
      } > "$work/src/tracer/values.miz"
      # Stage the original EcErrorDef, EcSequenceDef and EcOrderedResultDef.
      sed -n '4,5p;10,18p;27,31p' checker/rup.miz > "$work/src/checker/rup.miz"
      cp checker/rup_successor.miz "$work/src/checker/"
    fi
    ;;
  *) exit 2 ;;
esac
if [[ $mode = --seed-all ]]; then
  # The predicate rup_transition is already in scope as a symbol.
  cp checker/rup_transition.miz "$work/src/checker/rup_steps.miz"
  module=rup_seed
fi
source_file=checker/$module.miz
entry="$work/src/$source_file"
cp "$source_file" "$entry"
touch "$work/src/lib.rs"
cat > "$work/Cargo.toml" <<'TOML'
[package]
name = "formal"
version = "0.1.0"
edition = "2021"
[package.metadata.mizar]
edition = "2026"
TOML
(cd "$work" && cargo generate-lockfile --offline && cargo mizar verify --locked --offline)
echo "verified checker.$module"

# Each mutation starts from the original source. A parse error, an
# unrelated failure or a mutation that did nothing must fail this test.
reject() {
  local name=$1 edit=$2 rc=0
  sed "$edit" "$source_file" > "$entry"
  if cmp -s "$source_file" "$entry"; then echo "missing mutation $name" >&2; exit 1; fi
  (cd "$work" && cargo mizar verify --locked --offline) > "$work/output" 2>&1 || rc=$?
  if [[ $rc != 1 ]] || ! grep -Fxq "cargo mizar: formal: checker.$module: kernel.theorem.unproved" "$work/output"; then
    cat "$work/output" >&2
    exit 1
  fi
  echo "rejected $name"
}

if [[ $mode = --seed-all ]]; then
  reject omit_input_bound '/^theorem EcSeedAll:/,/^  Seq:/s/ \& ec_bounded_map(V, C0, L)//'
  reject omit_variables '/^theorem EcSeedInitial:/,/^  Source:/ { /^  Source:/!s/rup_variables(V) \& //; }'
  reject zero_high '/^theorem EcSeedInitial:/,/^proof$/s/rup_state_valid(V, m, M)/rup_state_valid(V, fol_zero, M)/'
  exit 0
fi

if [[ $mode = --seed-key ]]; then
  reject drop_ceiling '/^theorem EcCeilingFresh:/,/^  Next:/s/ec_ceiling(M, i) \& //'
  reject stale_key '/^theorem EcSeedStructure:/,/^proof$/s/not trc_successor(i) in I/not i in I/'
  reject zero_based_write '/^theorem EcSeedStructure:/,/^proof$/s/trc_put(M, trc_successor(i), C)/trc_put(M, i, C)/g'
  exit 0
fi

if [[ $mode = --fresh-graph ]]; then
  reject overwrite '/^theorem EcFreshRows:/,/^  Write:/s/not j in I \& //'
  reject omit_key '/^theorem EcFreshStructure:/,/^proof$/s/fol_graph(trc_put(M, j, C), trc_union(I, {j}))/fol_graph(trc_put(M, j, C), I)/'
  reject zero_key '/^theorem EcFreshStructure:/,/^  Write:/s/j <> fol_zero \& //'
  reject duplicate_growth '/^theorem EcExtendRange:/,/^proof$/s/holds fol_finite(S)/holds fol_finite(S) \& S <> D/'
  exit 0
fi

if [[ $mode = --last-seed ]]; then
  reject error_exit '/^theorem EcSeedChecks:/,/^  Code:/s/A = lib_ok(w)/A = ec_error(fol_zero, i)/'
  reject omit_literal_gate '/^theorem EcSeedChecks:/,/^  Code:/{ /not rup_literals(V, C) implies/d; }'
  reject accept_equal_limit '/^theorem EcSeedChecks:/,/^  Code:/s/not s in L/not s in L \& s <> L/'
  reject skipped_identifier '/^theorem EcLastSeed:/,/^  Trace:/s/N = trc_put(M, trc_successor(i), C)/N = trc_put(M, trc_successor(trc_successor(i)), C)/'
  exit 0
fi

if [[ $mode = --add-tag ]]; then
  reject wrong_payload '/^theorem EcOkDecode:/,/^proof$/s/holds z = lib_ok(U)/holds z = lib_ok(fol_zero)/'
  reject error_as_success '/^theorem EcErrorReject:/,/^proof$/s/holds not ec_left_result(z, fol_two)/holds not ec_left_result(z, fol_three)/'
  reject allow_zero_fallback '/^theorem EcOkDecode:/,/^  Codes:/s/ec_left_result(z, fol_two)/ec_left_result(z, fol_zero)/'
  reject accept_size_boundary '/^  pred EcSizeTestsDef:/,/^end;$/s/not s in L implies/(not s in L \& s <> L) implies/'
  reject permit_empty_hints '/^  pred EcSizeTestsDef:/,/^end;$/{ /n = fol_zero) implies/d; }'
  exit 0
fi

if [[ $mode = --hint-limit ]]; then
  reject accept_boundary '/^theorem EcBoundedPut:/,/^  Witness:/s/s in L/s = L/'
  reject grow_on_delete '/^theorem EcBoundedRemove:/,/^proof$/s/trc_difference/trc_union/g'
  reject repeat_at_limit '/^theorem EcRepeatSize:/,/^proof$/s/holds k in L/holds k = L/'
  reject unshifted_seed '/^theorem EcBoundedSeed:/,/^proof$/s/trc_put(M, trc_successor(i), C)/trc_put(M, i, C)/'
  reject forget_table_limit '/^theorem EcHintLimit:/,/^  Hit:/s/ec_bounded_map(V, M, L) \& fol_natural(L)/fol_natural(L)/'
  exit 0
fi

if [[ $mode = --active-read ]]; then
  reject key_zero '/^theorem EcKeyDomain:/,/^proof$/s/not fol_zero in K/fol_zero in K/'
  reject lookup_none '/^theorem EcMapLookup:/,/^proof$/s/lib_some(D)/lib_none/'
  reject exclude_empty_clause '/^theorem EcActiveRead:/,/^proof$/s/rup_literals(V, D)/D <> fol_zero/'
  reject unchecked_key '/^theorem EcOrderedRead:/,/^  Hint:/s/h in K \& ec_get_result/ec_get_result/'
  reject index_as_identifier '/^theorem EcOrderedRead:/,/^proof$/s/fol_value(M, h, D)/fol_value(M, i, D)/'
  exit 0
fi

if [[ $mode = --lookup ]]; then
  reject inverted_hit '/^theorem EcGetHit:/,/^proof$/s/iff fol_value/iff not fol_value/'
  reject wrong_default '/^theorem EcGetMissing:/,/^  by /s/x = fol_zero/x = fol_one/'
  reject zero_is_absent '/^theorem EcSequenceAt:/,/^proof$/s/lib_some(x)/lib_none/'
  reject miss_is_present '/^theorem EcSequenceMiss:/,/^proof$/s/lib_none/lib_some(fol_zero)/'
  reject unshifted_key '/^theorem EcSeedRead:/,/^proof$/s/trc_put(M, trc_successor(i), C)/trc_put(M, i, C)/'
  exit 0
fi

if [[ $mode = --sequence-rows ]]; then
  reject cross_key '/^theorem EcEntryAt:/,/^proof$/s/z in S \& ec_key_of(i, z)/z in S/'
  reject payloads_are_rows '/^theorem EcEntryEnumeration:/,/^proof$/s/lib_enumerates(ec_entries(S, n), n, S)/lib_enumerates(S, n, S)/'
  reject singleton_for_all '/^theorem EcSequenceMeasure:/,/^proof$/s/ec_size_witness(S, n)/ec_size_witness(S, fol_one)/'
  reject shorter_bound '/^theorem EcSequenceBound:/,/^proof$/s/holds k = n/holds k in n/'
  reject miss_first '/^theorem EcSequenceRead:/,/^proof$/s/i in k iff ec_defined(S, i)/not i in k iff ec_defined(S, i)/'
  exit 0
fi

if [[ $mode = --size-cursor ]]; then
  reject zero_for_all '/^theorem EcTrcSizeContract:/,/^proof$/s/fol_natural(n) \& ec_size_witness(D, n)/fol_natural(n) \& n = fol_zero \& ec_size_witness(D, n)/'
  reject input_counter '/^theorem EcPackedSize:/,/^proof$/s/ec_size_value(D, k)/ec_size_value(D, i)/'
  reject recount_duplicate '/^theorem EcSizeCursor:/,/^proof$/s/(v in D implies ec_size_value(trc_union(D, {v}), k))/(v in D implies ec_size_value(trc_union(D, {v}), trc_successor(k)))/'
  reject skip_fresh '/^theorem EcSizeCursor:/,/^proof$/s/(not v in D implies ec_size_value(trc_union(D, {v}), trc_successor(k)))/(not v in D implies ec_size_value(trc_union(D, {v}), k))/'
  reject wrong_unit '/^theorem EcSizeDecision:/,/^proof$/s/n = fol_one iff ec_singleton(R)/n = fol_zero iff ec_singleton(R)/'
  exit 0
fi

if [[ $mode = --cardinality ]]; then
  reject move_at_end '/^theorem EcTrimPosition:/,/^proof$/s/t in i iff v <> w/t in i iff v = w/'
  reject retain_deleted '/^theorem EcCancel:/,/^proof$/s/ec_card(ec_drop(D, v), i)/ec_card(D, i)/'
  reject distinct_lengths '/^theorem EcEnumerationLengthUnique:/,/^proof$/s/holds n = m/holds n <> m/'
  reject same_order '/^theorem EcEnumerationLengthUnique:/,/^proof$/s/holds n = m/holds E = F/'
  reject force_empty '/^theorem EcEnumerationExists:/,/^proof$/s/lib_enumerates(F, k, D)/lib_enumerates(F, fol_zero, D)/'
  exit 0
fi

if [[ $mode = --natural ]]; then
  reject member_is_whole '/^theorem EcNaturalMember:/,/^proof$/s/holds fol_natural(i)/holds fol_natural(i) \& i = n/'
  reject reversed_predecessor '/^theorem EcGreatestPredecessor:/,/^proof$/s/fol_successor(i, n)/fol_successor(n, i)/'
  reject exclude_zero '/^theorem EcNaturalIndex:/,/^proof$/s/holds ec_index(n)/holds ec_index(n) \& n <> fol_zero/'
  reject empty_output '/^theorem EcEnumerateNatural:/,/^proof$/s/lib_enumerates(F, k, D)/lib_enumerates(F, fol_zero, D)/'
  exit 0
fi

if [[ $mode = --reach ]]; then
  reject reversed_successor '/^theorem EcSegmentStep:/,/^proof$/s/fol_successor(n, trc_successor(n))/fol_successor(trc_successor(n), n)/'
  reject mark_reached_as_gap '/^theorem EcGapIndex:/,/^proof$/s/not ec_reachable/ec_reachable/'
  reject missing_endpoint '/^theorem EcReachAll:/,/^proof$/s/\& ec_reachable(E, n)/\& not ec_reachable(E, n)/'
  reject input_length '/^theorem EcEnumerateSegment:/,/^proof$/s/lib_enumerates(F, k, D)/lib_enumerates(F, n, D)/'
  exit 0
fi

if [[ $mode = --dedup ]]; then
  reject unequal_selected_indices '/^theorem EcKeepUnique:/,/^proof$/s/holds i = j/holds i <> j/'
  reject advance_duplicate '/^theorem EcPackRepeat:/,/^proof$/s/ec_packed(E, j, A, F, k)/ec_packed(E, j, A, F, trc_successor(k))/'
  reject input_as_key '/^theorem EcPackFresh:/,/^proof$/s/trc_put(F, k, v)/trc_put(F, i, v)/'
  reject return_input '/^theorem EcPackEnd:/,/^proof$/s/lib_enumerates(F, k, D)/lib_enumerates(E, n, D)/'
  exit 0
fi

if [[ $mode = --cursor ]]; then
  reject already_seen '/^theorem EcCursorFresh:/,/^proof$/s/not l in A/l in A/'
  reject stale_cursor '/^theorem EcCursorStep:/,/^proof$/s/ec_visited(E, j,/ec_visited(E, i,/'
  reject premature_end '/^theorem EcCursorEnd:/,/^  Range:/s/ec_visited(E, n, A)/ec_visited(E, fol_zero, A)/'
  reject satisfied_unit '/^theorem EcCursorUnit:/,/^proof$/s/not v in T/v in T/'
  exit 0
fi

if [[ $mode = --one-size ]]; then
  reject membership_only '/^theorem EcLoneEnumeration:/,/^  Seed:/s/R = {v}/v in R/'
  reject wrong_key '/^theorem EcLoneEnumeration:/,/^proof$/s/trc_put(fol_zero, fol_zero, v)/trc_put(fol_zero, fol_one, v)/'
  reject wrong_value '/^theorem EcLoneEnumeration:/,/^proof$/s/trc_put(fol_zero, fol_zero, v)/trc_put(fol_zero, fol_zero, fol_zero)/'
  reject wrong_length '/^theorem EcSingletonSize:/,/^proof$/s/holds n = fol_one/holds n = fol_zero/'
  exit 0
fi

if [[ $mode = --primitives ]]; then
  reject lost_operand '/^theorem EcUnionGrow:/,/^  by /s/trc_union(T, R)/trc_union(T, T)/'
  reject flipped_residual '/^theorem EcUnionScan:/,/^proof$/s/trc_union(R, {fol_pair(s, v)})/trc_union(R, {fol_pair(t, v)})/'
  reject overwrite_current '/^theorem EcStoreAssignment:/,/^proof$/s/trc_successor(i)/i/g'
  reject copy_old_value '/^theorem EcUnitStore:/,/^proof$/s/trc_successor(i), trc_union(T, R)/trc_successor(i), T/g'
  exit 0
fi

if [[ $mode = --unit-valid ]]; then
  reject blocked_member '/^theorem EcResidualCompatible:/,/^  Read:/{ /^  Read:/!s/y in R/y in D/; }'
  reject wrong_listing_entry '/^theorem EcUnitValid:/,/^  Table:/s/ec_put_result(E, n, v, F)/ec_put_result(E, n, T, F)/'
  reject unchecked_assignment '/^theorem EcAssignmentWrite:/,/^  Prior:/s/rup_literals(V, W)/rup_variables(V)/'
  reject unnegated_start '/^theorem EcAssignmentStart:/,/^proof$/s/fol_value(U, fol_zero, T)/fol_value(U, fol_zero, C)/'
  exit 0
fi

if [[ $mode = --negate ]]; then
  reject wrong_sign_reset '/^  pred EcSignBranchDef:/,/^end;/s/s = fol_one implies t = fol_zero/s = fol_one implies t = fol_one/'
  reject unrelated_variable '/^theorem EcNegatedDecode:/,/^  Clause:/s/fol_pair(s, v) in C/fol_pair(s, fol_one) in C/'
  reject unflipped_write '/^theorem EcNegatedStep:/,/^  Guard:/s/ec_visit(T, fol_pair(t, v), W)/ec_visit(T, fol_pair(s, v), W)/'
  reject unchecked_clause '/^theorem EcNegatedDisjoint:/,/^  Clause:/{ /^  Clause:/!s/rup_literals(V, C)/rup_variables(V)/; }'
  exit 0
fi

if [[ $mode = --size-tests ]]; then
  reject out_of_range_index '/^theorem EcEnumTotal:/,/^  Sequence:/s/i in n/i in fol_one/'
  reject arbitrary_member '/^theorem EcEnumLoneAt:/,/^  Total:/s/ec_lone(R, v)/v in R/'
  reject duplicate_listing '/^theorem EcEnumLoneIndex:/,/^  First:/{ /^  First:/!s/lib_enumerates(E, n, R)/ec_listing(E, n, R)/; }'
  # Proof dependency only. Enumerating E can preserve the same length,
  # so this edit does not supply a semantic counterexample (#164).
  reject proof_dependency_different_set '/^theorem EcSizeAgreement:/,/^  EmptyLeft:/s/lib_enumerates(F, m, R)/lib_enumerates(F, m, E)/'
  exit 0
fi

if [[ $mode = --enumeration ]]; then
  reject unrelated_range '/^theorem EcListingEnumeration:/,/^proof$/s/lib_enumerates(E, n, R)/lib_enumerates(E, n, E)/'
  reject duplicate_append '/^  pred EcFreshWriteDef:/,/^end;/s/not l in R \& //'
  reject unchecked_prefix '/^theorem EcDistinctWrite:/,/^  Fresh:/s/ec_distinct(E, n)/ec_distinct(E, fol_zero)/'
  reject repeated_visit '/^theorem EcDistinctUpdate:/,/^  Rule:/s/not l in A/not l in T/'
  exit 0
fi

if [[ $mode = --finite ]]; then
  reject reversed_inclusion '/^theorem EcListedKeep:/,/^  Shape:/s/fol_subset(E, F)/fol_subset(F, E)/'
  reject wrong_written_literal '/^theorem EcListedBack:/,/^  Shape:/s/ec_put_result(E, n, l, F)/ec_put_result(E, n, fol_zero, F)/'
  reject wrong_residual_literal '/^theorem EcListingStep:/,/^  Before:/s/ec_visit(R, l, S)/ec_visit(R, fol_zero, S)/'
  reject lost_blocked_witness '/^  pred EcListingUpdateDef:/,/^end;/s/F = E \& m = n/m = n/'
  exit 0
fi

if [[ $mode = --singleton ]]; then
  reject length_two '/^theorem EcOneHit:/,/^  Range:/s/lib_enumerates(E, fol_one, R)/lib_enumerates(E, fol_two, R)/'
  reject arbitrary_witness '/^theorem EcOneLone:/,/^  Sets:/s/ \& v in R//'
  reject omitted_union '/^theorem EcSingletonGrow:/,/^  Members:/s/ec_grow(T, R, W)/ec_grow(T, T, W)/'
  reject unrelated_enumeration '/^theorem EcSizeUnit:/,/^  Data:/{ /^  Data:/!s/lib_enumerates(E, fol_one, R)/lib_enumerates(E, fol_one, T)/; }'
  exit 0
fi

if [[ $mode = --scan ]]; then
  reject lost_earlier_literals '/^  pred EcVisitDef:/,/^end;/s/z in A or //'
  reject skipped_satisfaction_test '/^theorem EcScanStep:/,/^  Shape:/s/ \& not l in T//'
  reject zero_variable '/^theorem EcFlipMake:/,/^  Signs:/s/ \& v <> fol_zero//'
  reject wrong_sign '/^  pred EcScanSignDef:/,/^end;/s/s = fol_one implies t = fol_zero/s = fol_one implies t = fol_one/'
  reject dropped_unblocked_literal '/^  pred EcScanBranchDef:/,/^end;/s/ec_visit(R, fol_pair(s, v), S)/S = R/'
  exit 0
fi

if [[ $mode = --hints ]]; then
  reject unit_at_last '/^theorem EcHintBefore:/,/^  Shape:/s/ \& j <> n//'
  reject lost_assignment '/^  pred EcGrowDef:/,/^end;/s/z in T or //'
  reject satisfied_clause '/^  pred EcScanDef:/,/^end;/s/ \& (for l being set st l in D holds not l in T)//'
  reject unchanged_unit_write '/^theorem EcHintWrite:/,/^  Next:/s/ec_put_result(U, j, W, F)/ec_put_result(U, j, T, F)/'
  reject skipped_hints '/^theorem EcHintsFinish:/,/^  Whole:/s/ec_hints(M, H, U, k, n)/ec_hints(M, H, U, k, k)/'
  exit 0
fi

if [[ $mode = --ending ]]; then
  reject early_empty '/^  pred EcAddGuardDef:/,/^end;/s/(C = fol_zero \& t <> n) or //'
  reject nonempty_last '/^  pred EcAddGuardDef:/,/^end;/s/ or (C <> fol_zero \& t = n)//'
  reject final_delete '/^  pred EcGuardedWriteDef:/,/^end;/s/t <> n \& ec_put_result/ec_put_result/'
  reject mismatched_add '/^  pred EcGuardedWriteDef:/,/^end;/s/rup_add(d, B, P, T)/rup_add(d, fol_zero, P, T)/'
  reject no_prefix '/^theorem EcLoopFinish:/,/^  Branch:/s/ec_open(E, k) \& //'
  exit 0
fi

if [[ $mode = --initial ]]; then
  reject no_input_function '/^theorem EcClauseUnique:/,/^  Source:/s/fol_sequence(C0, m) \& //'
  reject lost_old_clauses '/^theorem EcShiftStep:/,/^  Data:/s/ \& fol_subset(M, N)//'
  reject zero_based_id '/^theorem EcSeedStep:/,/^  Prefix:/s/ec_put_result(M, j, C, N)/ec_put_result(M, i, C, N)/'
  reject unrelated_clause '/^theorem EcSeedStep:/,/^  Prefix:/s/fol_value(C0, i, C)/fol_value(C0, i, fol_zero)/'
  reject unchecked_map '/^theorem EcSeedComplete:/,/^  Seed:/s/ \& rup_map(V, M)//'
  exit 0
fi

if [[ $mode = --history ]]; then
  reject lost_inclusion '/^theorem EcFilledStep:/,/^  Keys:/s/ \& fol_subset(Z, W)//'
  reject wrong_initial_index '/^theorem EcHistoryStart:/,/^proof$/s/fol_pair(fol_zero, rup_state/fol_pair(t, rup_state/'
  reject overwrite_last '/^theorem EcHistoryStep:/,/^  Ready:/s/ec_put_result(Z, t, c, W)/ec_put_result(Z, i, c, W)/'
  reject forget_initial '/^theorem EcHistoryStep:/,/^proof$/s/ec_history(W, t, u, a, c)/ec_history(W, t, u, b, c)/'
  reject different_initial_map '/^theorem EcHistoryEndpoint:/,/^  History:/s/ec_history(Z, n, o, rup_state(m, M0), b)/ec_history(Z, n, o, rup_state(m, C0), b)/'
  exit 0
fi

if [[ $mode = --trace ]]; then
  reject lost_prefix '/^theorem EcTraceAdvance:/,/^  Next:/s/ec_trace(V, E, Z, i) \& //'
  reject wrong_state_index '/^theorem EcTraceAdvance:/,/^  Next:/s/ec_put_result(Z, t,/ec_put_result(Z, i,/'
  reject missing_end '/^theorem EcTraceRefutes:/,/^  Trace:/s/ \& ec_strict_end(E, k)//'
  reject missing_alignment '/^theorem EcLinkedReturn:/,/^  Prefix:/s/ \& ec_aligned(records, E, n)//'
  reject swapped_payload '/^theorem EcTraceReturn:/,/^proof$/s/fol_pair(E, fol_pair(Z, k))/fol_pair(Z, fol_pair(E, k))/'
  exit 0
fi

if [[ $module = rup_transition ]]; then
  reject reused_id '/^theorem EcOldKeysBelow:/,/^  Order:/s/h in j/h = j/'
  reject unchecked_hints '/^theorem EcAddTransition:/,/^  Prior:/s/ \& rup_ordered(V, M, C, H, U)//'
  reject inactive_delete '/^theorem EcDeleteTransition:/,/^  Diff:/s/ \& ec_active_keys(M, D)//'
  reject overwritten_state '/^theorem EcTraceWrite:/,/^  Next:/s/ec_put_result(Z, t,/ec_put_result(Z, i,/'
  reject wrong_event '/^theorem EcTraceOutput:/,/^  Ready:/s/ec_put_result(E, i, s,/ec_put_result(E, i, r,/'
  exit 0
fi

if [[ $module = rup_successor ]]; then
  reject omit_top '/^  private func EcNextDef:/,/^end;/s/z in n or z = n/z in n/'
  reject wrong_cut '/^  private func EcCutDef:/,/^end;/s/z in A \& z in n/z in A/'
  reject empty_subset '/^theorem EcChooseBounds:/,/^  assume Input:/s/ \& B <> fol_zero//'
  reject missing_input_match '/^theorem EcGenerateStep:/,/ec_record_matches(r, e);/s/ \& ec_record_matches(r, e)//'
  exit 0
fi

if [[ $module = rup_write ]]; then
  reject stale_key 's/z in E \& not (ex w being set st z = fol_pair(i, w))/z in E/'
  reject swapped_pair '/^theorem EcWriteExists:/,/^end;/s/fol_pair(i, e)/fol_pair(e, i)/'
  reject different_payload '/^theorem EcWriteUnique:/,/^  Left:/s/ec_put_result(E, i, e, G)/ec_put_result(E, i, i, G)/'
  reject missing_match '/^theorem EcWriteStep:/,/ec_record_matches(r, e);/s/ \& ec_record_matches(r, e)//'
  exit 0
fi

if [[ $module = rup_sequence ]]; then
  reject no_old_shape '/^theorem EcRowsAdvance:/,/^  Shape:/s/ec_rows(E, i) \& *//'
  reject no_old_function '/^theorem EcPutSingle:/,/^  Shape:/s/fol_sequence(E, i) \& *//'
  reject no_successor '/^theorem EcOutputStep:/,/ec_record_matches(r, e);/s/ \& fol_successor(i, j)//'
  reject no_match '/^theorem EcOutputStep:/,/ec_record_matches(r, e);/s/ \& ec_record_matches(r, e)//'
  exit 0
fi

if [[ $module = rup_witness ]]; then
  reject missing_old_witnesses '/^theorem EcWitnessCarry:/,/^  Strict:/s/ec_witness_prefix(records, E, i) \& //'
  reject missing_successor '/^theorem EcWitnessAdvance:/,/^  Next:/s/ \& fol_successor(i, j)//'
  reject missing_input_match '/^theorem EcWitnessAdvance:/,/^  Next:/s/ \& ec_record_matches(r, e)//'
  exit 0
fi

if [[ $module = rup_append ]]; then
  reject swapped_write 's/z = fol_pair(i, e) or/z = fol_pair(e, i) or/'
  reject lost_old_row 's/(z in E \& not/(z in fol_zero \& not/'
  reject missing_input_match '/^theorem EcPutStep:/,$s/fol_value(records, i, r) \& ec_record_matches(r, e)/fol_value(records, i, r)/'
  exit 0
fi

reject wrong_hint 's/\& e = rup_add(id, C, H, U)) or/\& e = rup_add(id, C, C, U)) or/'
reject different_delete 's/\& e = rup_delete(D));/\& e = rup_delete(fol_zero));/'
reject missing_match '/^theorem EcRecordsStep:/,$s/fol_value(F, i, e) \& ec_record_matches(r, e)/fol_value(F, i, e)/'
