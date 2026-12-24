#![forbid(unsafe_code)]
// Standalone Formal #25 review candidate. No registration or source binding.
// Offline review only. Stage the isolated Base candidate alongside this file.
mod rank2;
use rank2::{DecodeError, Rank2, TAG};

fn fol_natural(tag: Option<&str>, mask: i128) -> Result<bool, DecodeError> {
    let n = Rank2::decode(tag, mask)?;
    let decode = |m| Rank2::decode(Some(TAG), m);
    let empty = decode(0)?;
    let domain = [empty, decode(1)?, decode(2)?, decode(3)?];

    // All possible elements, their elements, and all subsets lie in this domain.
    let members = |a: Rank2| domain.iter().copied().filter(move |&x| a.contains(x));
    let subset = |a, b: Rank2| members(a).all(|x| b.contains(x));
    let transitive = |a| members(a).all(|x| subset(x, a));
    let le = |x, y: Rank2| x == y || y.contains(x);

    Ok(transitive(n)
        && members(n).all(|x| transitive(x) && !x.contains(x))
        && members(n).all(|x| members(n).all(|y| le(x, y) || x.contains(y)))
        && domain.iter().copied()
            .filter(|&a| a != empty && subset(a, n))
            .all(|a| {
                members(a).any(|lo| members(a).all(|x| le(lo, x)))
                    && members(a).any(|hi| members(a).all(|x| le(x, hi)))
            }))
}

#[cfg(test)]
mod expected;
