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
