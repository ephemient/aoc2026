use std::cmp::Reverse;
use std::collections::HashMap;

pub fn solve(input: &str) -> (usize, usize) {
    let mut counts = HashMap::new();
    for line in input.lines() {
        let Ok(x) = line.parse::<u32>() else {
            continue;
        };
        counts.entry(x).and_modify(|n| *n += 1).or_insert(1);
    }
    if counts.len() < 3 {
        let product = counts.keys().map(|x| *x as usize).product();
        (product, product)
    } else {
        let mut counts = counts.into_iter().collect::<Vec<_>>();
        counts.select_nth_unstable_by_key(2, |(_, n)| Reverse(*n));
        let part1 = counts.iter().take(3).map(|(x, _)| *x as usize).product();
        counts.select_nth_unstable_by_key(2, |(_, n)| *n);
        let part2 = counts.iter().take(3).map(|(x, _)| *x as usize).product();
        (part1, part2)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use indoc::indoc;
    use pretty_assertions::assert_eq;

    static EXAMPLE: &str = indoc! {"
        57
        57
        55
        57
        76
        78
        57
        45
        43
        78
        43
        76
        43
        78
        57
        45
        57
        76
        43
        43
        76
    "};

    #[test]
    fn examples() {
        assert_eq!((186276, 193050), solve(EXAMPLE));
    }
}
