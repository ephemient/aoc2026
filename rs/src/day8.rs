pub fn part1(input: &str) -> Option<String> {
    solve(input, 0)
}

pub fn part2(input: &str) -> Option<String> {
    solve(input, 100000000000000)
}

fn solve(input: &str, offset: usize) -> Option<String> {
    let mut iter = input.lines();
    let seed = iter.next()?.strip_prefix("Seed: ")?.as_bytes();
    let start = offset
        + iter
            .next()?
            .strip_prefix("Password start: ")?
            .parse::<usize>()
            .ok()?
        - 1;
    let length = iter
        .next()?
        .strip_prefix("Password length: ")?
        .parse::<usize>()
        .ok()?;
    String::from_utf8(
        (start..start + length)
            .map(|mut i| {
                while i >= seed.len() {
                    let n = ((1 + 8 * (i - seed.len())).isqrt() - 1) / 2;
                    let k = i - (seed.len() + n * (n + 1) / 2);
                    i = 2 * n - k;
                }
                seed[i]
            })
            .collect::<Vec<_>>(),
    )
    .ok()
}

#[cfg(test)]
mod tests {
    use super::*;
    use indoc::indoc;
    use pretty_assertions::assert_eq;

    static EXAMPLE: &str = indoc! {"
        Seed: abcde
        Password start: 60
        Password length: 8
    "};

    #[test]
    fn part1_examples() {
        assert_eq!(Some("dceacbed".to_string()), part1(EXAMPLE));
    }

    #[test]
    fn part2_examples() {
        assert_eq!(Some("edebcaac".to_string()), part2(EXAMPLE));
    }
}
