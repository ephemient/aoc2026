fn solve1(input: &str) -> usize {
    let input = input.as_bytes();
    (1..=input.len())
        .find(|x| {
            (0..*x).all(|i| {
                let mut iter = (i..input.len())
                    .step_by(*x)
                    .map(|i| input[i])
                    .filter(|b| b != &b'?');
                iter.next().is_none_or(|b| iter.all(|c| b == c))
            })
        })
        .unwrap_or(0)
}

pub fn part1(input: &str) -> usize {
    input.lines().map(solve1).sum()
}

pub fn part2(input: &str) -> usize {
    solve1(&input.replace("\n", ""))
}

#[cfg(test)]
mod tests {
    use super::*;
    use indoc::indoc;
    use pretty_assertions::assert_eq;

    static EXAMPLE_1: &str = indoc! {"
        rgbrgbrgbr
        ?rv
        o??v???y
        ??bg?v??
        ??b?????
        ???
    "};
    static EXAMPLE_2: &str = indoc! {"
        rro??
        ?g
        ?g???
        ??r?????
        ??g?
        ??
        yy?v?o
        ???v
        b?g??
        ?y??v?or
        ????r?o
        ??
        ?????
        ?r??v?r
    "};

    #[test]
    fn part1_examples() {
        assert_eq!(16, part1(EXAMPLE_1));
    }

    #[test]
    fn part2_examples() {
        assert_eq!(16, part2(EXAMPLE_2));
    }
}
