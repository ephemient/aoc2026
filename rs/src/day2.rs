use std::cmp::max;

pub fn part1(input: &str) -> usize {
    input.chars().fold(0, |pos, ch| {
        let Some(r) = "roygbv".find(ch) else {
            return pos;
        };
        (pos + 6 - r) / 6 * 6 + r
    })
}

pub fn part2(input: &str) -> usize {
    let (n, d) = input.chars().fold((0, 0), |(n, d), ch| {
        let Some(e) = "rvbgyo".find(ch) else {
            return (n, d);
        };
        (n + 1, max(d, e))
    });
    6 * n - d
}

#[cfg(test)]
mod tests {
    use super::*;
    use pretty_assertions::assert_eq;

    #[test]
    fn part1_examples() {
        assert_eq!(16, part1("obbvb"));
        assert_eq!(11, part1("roygbv"));
        assert_eq!(30, part1("vbgyor"));
        assert_eq!(35, part1("vvvvvv"));
    }

    #[test]
    fn part2_examples() {
        assert_eq!(32, part2("rybryb"));
        assert_eq!(33, part2("vrvbvg"));
        assert_eq!(55, part2("groovyyoyo"));
        assert_eq!(103, part2("roygbvroygbvroygbv"));
    }
}
