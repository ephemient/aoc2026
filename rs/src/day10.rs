use std::cmp::Reverse;
use std::collections::{BinaryHeap, HashMap, VecDeque, hash_map::Entry};

use rayon::prelude::*;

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
                    && let Entry::Vacant(entry) = seen.entry((x, y))
                {
                    entry.insert(n + 1);
                    queue.push((Reverse(n + grid.end_distance[y][x]), (x, y)));
                }
            }
        }
        return None;
    }
    Some(steps)
}

fn solve2(grid: Grid) -> Option<usize> {
    let mut seen: HashMap<_, _> = [(grid.starts.clone(), 0)].into();
    let mut queue: BinaryHeap<_> = [(Reverse(0), grid.starts)].into();
    while let Some((_, state)) = queue.pop() {
        let n = seen[&state];
        if state.iter().all(|(x, y)| grid.grid[*y][*x] == b'S') {
            return Some(n);
        }
        for (dx, dy) in [(-1, 0), (0, -1), (1, 0), (0, 1)] {
            let state = state
                .iter()
                .map(|pos @ (x, y)| {
                    if let (Some(x), Some(y)) = (x.checked_add_signed(dx), y.checked_add_signed(dy))
                        && let Some(row) = grid.grid.get(y)
                        && let Some(b) = row.get(x)
                        && b != &b'#'
                    {
                        (x, y)
                    } else {
                        *pos
                    }
                })
                .collect::<Vec<_>>();
            if let Entry::Vacant(entry) = seen.entry(state.clone()) {
                entry.insert(n + 1);
                queue.push((
                    Reverse(
                        state
                            .iter()
                            .map(|(x, y)| n + grid.end_distance[*y][*x])
                            .sum::<usize>(),
                    ),
                    state,
                ));
            }
        }
    }
    None
}

pub fn part1(input: &str) -> Option<usize> {
    parse(input)
        .par_iter()
        .map(|grid| solve1(Grid::new(grid)))
        .try_fold(|| 1, |acc, r| Some(acc * r?))
        .try_reduce(|| 1, |x, y| Some(x * y))
}

pub fn part2(input: &str) -> Option<usize> {
    parse(input)
        .par_iter()
        .map(|grid| solve2(Grid::new(grid)))
        .try_fold(|| 1, |acc, r| Some(acc * r?))
        .try_reduce(|| 1, |x, y| Some(x * y))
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

    #[test]
    fn part2_examples() {
        assert_eq!(Some(11424), part2(EXAMPLE));
    }
}
