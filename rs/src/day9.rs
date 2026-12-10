use std::collections::HashMap;
use std::sync::LazyLock;

#[derive(Clone, Copy, PartialEq, Eq, Hash)]
enum Direction {
    U,
    L,
    D,
    R,
}

impl std::ops::Neg for Direction {
    type Output = Self;

    fn neg(self) -> Self::Output {
        match self {
            Direction::U => Direction::D,
            Direction::L => Direction::R,
            Direction::D => Direction::U,
            Direction::R => Direction::L,
        }
    }
}

impl std::ops::Add<Direction> for (usize, usize) {
    type Output = (usize, usize);

    fn add(self, direction: Direction) -> Self::Output {
        match direction {
            Direction::U => (self.0, self.1.wrapping_sub(1)),
            Direction::L => (self.0.wrapping_sub(1), self.1),
            Direction::D => (self.0, self.1.wrapping_add(1)),
            Direction::R => (self.0.wrapping_add(1), self.1),
        }
    }
}

static DIR_CHARS: LazyLock<HashMap<Direction, [u8; 3]>> = LazyLock::new(|| {
    [
        (Direction::U, *b"|7F"),
        (Direction::L, *b"-FL"),
        (Direction::D, *b"|JL"),
        (Direction::R, *b"-7J"),
    ]
    .into()
});

static CHAR_DIRS: LazyLock<HashMap<u8, [Direction; 2]>> = LazyLock::new(|| {
    [
        (b'|', [Direction::U, Direction::D]),
        (b'-', [Direction::L, Direction::R]),
        (b'F', [Direction::D, Direction::R]),
        (b'7', [Direction::L, Direction::D]),
        (b'L', [Direction::U, Direction::R]),
        (b'J', [Direction::U, Direction::L]),
    ]
    .into()
});

fn fill1(grid: &mut [Vec<u8>]) {
    loop {
        let mut modified = false;
        for y in 0..grid.len() {
            for x in 0..grid[y].len() {
                if grid[y][x] != b'.' {
                    continue;
                }
                let mut iter = CHAR_DIRS.iter().filter(|(_, dirs)| {
                    DIR_CHARS.iter().all(|(dir, chars)| {
                        let (x, y) = (x, y) + *dir;
                        let char = grid.get(y).and_then(|row| row.get(x)).unwrap_or(&b'#');
                        char == &b'.' || chars.contains(char) == dirs.contains(dir)
                    })
                });
                if let Some((char, _)) = iter.next()
                    && iter.next().is_none()
                {
                    grid[y][x] = *char;
                    modified = true;
                }
            }
        }
        if !modified {
            break;
        }
    }
}

fn sum(grid: &[Vec<u8>]) -> usize {
    grid.iter()
        .enumerate()
        .flat_map(|(y, line)| {
            line.iter().enumerate().filter_map(move |(x, char)| {
                match *char {
                    b'|' => Some(2),
                    b'-' => Some(3),
                    b'F' => Some(5),
                    b'7' => Some(7),
                    b'L' => Some(11),
                    b'J' => Some(13),
                    _ => None,
                }
                .map(|w| w * (1000 * x + y + 1))
            })
        })
        .sum()
}

pub fn part1(input: &str) -> usize {
    let mut grid = input
        .lines()
        .map(|line| line.bytes().collect())
        .collect::<Vec<_>>();
    fill1(&mut grid);
    sum(&grid)
}

#[cfg(test)]
mod tests {
    use super::*;
    use indoc::indoc;
    use pretty_assertions::assert_eq;

    static EXAMPLE_1: &str = indoc! {"
        ...#..
        ......
        F...F.
        L..7..
        ......
        ...#..
    "};

    static EXAMPLE_2: &str = indoc! {"
        ..........
        .|.F..|...
        ..|....-..
        ...L.F-..J
        L...#...-.
        .....-...|
        ..7#L..|..
        |.........
        ..||..-.-.
        ..........
    "};

    #[test]
    fn part1_examples() {
        assert_eq!(290521, part1(EXAMPLE_1));
        assert_eq!(1853455, part1(EXAMPLE_2));
    }
}
