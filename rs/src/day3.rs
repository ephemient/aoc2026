pub fn part1(input: &str) -> usize {
    let grid = input
        .lines()
        .map(|line| line.as_bytes())
        .collect::<Vec<_>>();
    let mut count = 0;
    for (y, line) in grid.iter().enumerate() {
        for (x, c) in line.iter().enumerate() {
            if c != &b'#' {
                continue;
            }
            for (d, c) in line[x..].iter().enumerate().take(grid.len() - y).skip(1) {
                if c == &b'#'
                    && grid[y + d].get(x) == Some(&b'#')
                    && grid[y + d].get(x + d) == Some(&b'#')
                {
                    count += 1;
                }
            }
        }
    }
    count
}

pub fn part2(input: &str) -> usize {
    let grid = input
        .lines()
        .map(|line| line.as_bytes())
        .collect::<Vec<_>>();
    let mut count = 0;
    for (y, line) in grid.iter().enumerate() {
        for (x, c) in line.iter().enumerate() {
            if c != &b'#' {
                continue;
            }
            for (dy, line) in grid[y..].iter().take(x + 1).enumerate() {
                for (dx, c) in line[x..]
                    .iter()
                    .enumerate()
                    .take(grid.len() - (y + dy))
                    .skip(1)
                {
                    if c == &b'#'
                        && grid[y + dx].get(x - dy) == Some(&b'#')
                        && grid[y + dy + dx].get(x + dx - dy) == Some(&b'#')
                    {
                        count += 1;
                    }
                }
            }
        }
    }
    count
}
