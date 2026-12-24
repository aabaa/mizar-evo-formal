use super::*;
const TAG_V1: &str = "pure-set-rank2-mask-v1";

#[test]
fn four_sets_including_nontransitive_singleton() {
    // Independent expected results from Formal #25, comment 8014890114.
    for (mask, expected) in [(0, true), (1, true), (2, false), (3, true)] {
        assert_eq!(fol_natural(Some(TAG_V1), mask), Ok(expected), "mask {mask}");
    }
}

#[test]
fn missing_or_swapped_tag_has_no_decision() {
    assert_eq!(fol_natural(None, 3), Err(DecodeError::MissingTag));
    assert_eq!(fol_natural(Some("ordinal"), 2), Err(DecodeError::WrongTag));
}

#[test]
fn unsupported_payload_has_no_decision() {
    for mask in [i128::MIN, -1, 4, (1 << 100) + 3, i128::MAX] {
        assert_eq!(fol_natural(Some(TAG_V1), mask), Err(DecodeError::InvalidMask));
    }
}
