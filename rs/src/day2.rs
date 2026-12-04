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
