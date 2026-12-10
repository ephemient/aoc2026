use std::cmp::Reverse;
use std::collections::{BinaryHeap, HashMap, VecDeque, hash_map::Entry};

fn parse(input: &str) -> Vec<Vec<&[u8]>> {
    let mut grids = vec![];
    let mut grid = vec![];
    for line in input.lines().chain([""]) {
        if line.is_empty() {
            grids.push(grid);
            grid = vec![];
        } else {
            grid.push(line.as_bytes());
        }
    }
    grids
}

struct Grid<'a> {
    grid: &'a [&'a [u8]],
    starts: Vec<(usize, usize)>,
    end_distance: Vec<Vec<usize>>,
}

impl<'a> Grid<'a> {
    fn new(grid: &'a [&'a [u8]]) -> Grid<'a> {
        let mut starts = vec![];
        let mut ends = vec![];
        for (y, row) in grid.iter().enumerate() {
            for (x, b) in row.iter().enumerate() {
                match *b {
                    b'@' => starts.push((x, y)),
                    b'S' => ends.push((x, y)),
                    _ => (),
                }
            }
        }
        let mut distances = grid
            .iter()
            .map(|row| vec![None::<usize>; row.len()])
            .collect::<Vec<_>>();
        for (x, y) in &ends {
            distances[*y][*x] = Some(0);
        }
        let mut queue: VecDeque<_> = ends.clone().into();
        while let Some(pos @ (x, y)) = queue.pop_front() {
            let d = distances[y][x].unwrap();
            for pos @ (x, y) in adj(grid, pos) {
                distances[y][x].get_or_insert_with(|| {
                    queue.push_back(pos);
                    d + 1
                });
            }
        }
        Grid {
            grid,
            starts,
            end_distance: distances
                .into_iter()
                .map(|row| row.into_iter().map(|d| d.unwrap_or_default()).collect())
                .collect(),
        }
    }
}

fn adj(grid: &[&[u8]], pos: (usize, usize)) -> impl Iterator<Item = (usize, usize)> {
    [(-1, 0), (0, -1), (1, 0), (0, 1)]
        .into_iter()
        .filter_map(move |(dx, dy)| {
            let y = pos.0.checked_add_signed(dy)?;
            let row = grid.get(y)?;
            let x = pos.0.checked_add_signed(dx)?;
            if row.get(x).is_some_and(|b| b != &b'#') {
                return Some((x, y));
            }
            None
        })
}

fn solve1(grid: Grid) -> Option<usize> {
    let mut steps = 0;
    'outer: for pos in grid.starts {
        let mut seen: HashMap<_, _> = [(pos, 0)].into();
        let mut queue: BinaryHeap<_> = [(Reverse(0), pos)].into();
        while let Some((_, pos @ (x, y))) = queue.pop() {
            let n = seen[&pos];
            if grid.grid[y][x] == b'S' {
                steps += n;
                continue 'outer;
            }
            for (dx, dy) in [(-1, 0), (0, -1), (1, 0), (0, 1)] {
                let (Some(x), Some(y)) = (x.checked_add_signed(dx), y.checked_add_signed(dy))
                else {
                    continue;
                };
                if grid
                    .grid
                    .get(y)
                    .and_then(|row| row.get(x))
                    .is_some_and(|b| b != &b'#')
                {
                    match seen.entry((x, y)) {
                        Entry::Vacant(entry) => {
                            entry.insert(n + 1);
                            queue.push((Reverse(n + grid.end_distance[y][x]), (x, y)));
                        }
                        _ => (),
                    }
                }
            }
        }
        return None;
    }
    Some(steps)
}

pub fn part1(input: &str) -> Option<usize> {
    let mut result = 1;
    for grid in parse(input) {
        result *= solve1(Grid::new(&grid))?;
    }
    Some(result)
}

#[cfg(test)]
mod tests {
    use super::*;
    use indoc::indoc;
    use pretty_assertions::assert_eq;

    static EXAMPLE: &str = indoc! {"
        ###################
        #@#...#@....#@....#
        #.#.#.#.###.#.#####
        #...#.#.#.#.#.#...#
        #.#####.#.#.#.#.#.#
        #....S#...#S#...#S#
        ###################

        #########################
        #@..#.#@....#@..#.#@....#
        #.###.#.#####.#.#.#####.#
        #.....#.#...#.#.#.#.#...#
        #####.#.#.###.###.#.#.###
        #....S#....S#....S#....S#
        #########################

        #########################
        #@..#...#@....#.#@......#
        #.#.#.#.#.#####.#.#.#####
        #.#...#.#.#.....#.#.....#
        #.#######.#.###.#.#####.#
        #...#...#.#...#.#.#...#.#
        #.#.#.###.###.#.#.###.#.#
        #.#....S#.....#S#...#..S#
        #########################
    "};

    #[test]
    fn part1_examples() {
        assert_eq!(Some(48384), part1(EXAMPLE));
    }
}
