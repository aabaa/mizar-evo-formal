// Opaque set transfer only. Hand inputs from the two outer provider binders.
use formal::{Set, client, hit};
use std::sync::Arc;

fn main() {
    let mut ordinals = Vec::new();
    for n in 0..=7 {
        let value = Set(Arc::new(ordinals.iter().cloned().collect()));
        assert_eq!(value.0.len(), n);
        ordinals.push(value);
    }
    // (group, binder anchor, type child, guard serial). Third case is a
    // transport control with zero in slot 2, not a matched occurrence.
    for (g, a, t, p) in [(1, 4, 0, 1), (1, 7, 0, 1), (1, 0, 2, 3)] {
        let args = [g, a, t, p].map(|i| &ordinals[i]);
        let [group, anchor, leaf, serial] = args;
        let direct = hit::anchor(group, anchor, leaf, serial);
        let relayed = client::relay(group, anchor, leaf, serial);
        assert_eq!(&direct, anchor);
        assert_eq!(relayed, direct);
        assert!(Arc::ptr_eq(&relayed.0, &anchor.0));
        assert_ne!(&relayed, serial);
        assert_ne!(&relayed, group);
        assert_ne!(&relayed, leaf);
    }
}
