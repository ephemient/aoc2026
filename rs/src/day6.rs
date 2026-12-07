use std::collections::{HashMap, HashSet, VecDeque, hash_map::Entry};
use std::iter::{chain, successors};
use std::num::ParseIntError;

pub struct Day6 {
    edges: HashMap<usize, HashSet<usize>>,
    corners: HashSet<usize>,
    sides: HashSet<usize>,
}

#[derive(thiserror::Error, Debug)]
pub enum Error {
    #[error("invalid input format")]
    FormatException,
    #[error("{0}")]
    ParseException(#[from] ParseIntError),
    #[error("invalid input structure")]
    ValidationException,
}

impl Day6 {
    pub fn new(input: &str) -> Result<Self, Error> {
        let mut edges = HashMap::new();
        for line in input.lines() {
            let (lhs, rhs) = line.split_once('-').ok_or(Error::FormatException)?;
            let lhs = lhs.parse()?;
            let rhs = rhs
                .split(',')
                .map(|rhs| {
                    rhs.parse().inspect(|rhs| {
                        edges.entry(*rhs).or_insert_with(HashSet::new).insert(lhs);
                    })
                })
                .collect::<Result<Vec<_>, _>>()?;
            edges.entry(lhs).or_insert_with(HashSet::new).extend(&rhs);
        }
        let mut corners = HashSet::new();
        let mut sides = HashSet::new();
        for (lhs, rhs) in &edges {
            match rhs.len() {
                2 => corners.insert(*lhs),
                3 => sides.insert(*lhs),
                4 => false,
                _ => Err(Error::ValidationException)?,
            };
        }
        Ok(Day6 {
            edges,
            corners,
            sides,
        })
    }

    fn distances<I: IntoIterator<Item = usize>>(&self, starts: I) -> HashMap<usize, usize> {
        let mut distances = HashMap::new();
        let mut queue = starts
            .into_iter()
            .map(|start| (start, 0))
            .collect::<VecDeque<_>>();
        while let Some((n, d)) = queue.pop_front() {
            match distances.entry(n) {
                Entry::Occupied(_) => continue,
                Entry::Vacant(entry) => {
                    entry.insert(d);
                    queue.extend(self.edges[&n].iter().map(|n| (*n, d + 1)));
                }
            }
        }
        distances
    }

    pub fn part1(&self) -> Option<usize> {
        self.distances(self.corners.iter().copied())
            .iter()
            .max_by_key(|(_, d)| **d)
            .map(|(n, _)| *n)
    }

    fn part2_(
        &self,
        point1: (isize, isize),
        point2: (isize, isize),
        point3: (isize, isize),
        target: usize,
    ) -> Option<(isize, isize)> {
        let corner = *self.corners.iter().next()?;
        let mut axes = self.edges[&corner].iter().map(|start| {
            self.distances(chain(
                [corner],
                successors(Some((corner, *start)), |(a, b)| {
                    if !self.sides.contains(b) {
                        return None;
                    }
                    let c = self.edges[b]
                        .iter()
                        .filter(|c| {
                            a != *c && (self.corners.contains(*c) || self.sides.contains(*c))
                        })
                        .next()?;
                    Some((*b, *c))
                })
                .map(|(_, b)| b),
            ))
        });
        let axis1 = axes.next()?;
        let axis2 = axes.next()?;
        for (x, y) in [(&axis1, &axis2), (&axis2, &axis1)] {
            for mx in [1, -1] {
                for my in [1, -1] {
                    let dx = point1.0 - mx * x[&1] as isize;
                    let dy = point1.1 - my * y[&1] as isize;
                    if (mx * x[&2] as isize + dx, my * y[&2] as isize + dy) == point2
                        && (mx * x[&3] as isize + dx, my * y[&3] as isize + dy) == point3
                    {
                        return Some((
                            mx * x[&target] as isize + dx,
                            mx * y[&target] as isize + dy,
                        ));
                    }
                }
            }
        }
        None
    }

    pub fn part2(&self) -> Option<(isize, isize)> {
        self.part2_((47, 30), (29, 59), (56, 35), 2026)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use indoc::indoc;
    use pretty_assertions::assert_eq;

    static EXAMPLE: &str = indoc! {"
        7-8
        6-9,8
        1-4,6
        5-7,6,2
        9-2,4
        3-1
        8-3
    "};

    #[test]
    fn part1_examples() -> Result<(), Error> {
        let day6 = Day6::new(EXAMPLE)?;
        assert_eq!(Some(6), day6.part1());
        Ok(())
    }

    #[test]
    fn part2_examples() -> Result<(), Error> {
        let day6 = Day6::new(EXAMPLE)?;
        assert_eq!(Some((12, 22)), day6.part2_((11, 20), (10, 22), (12, 20), 7));
        Ok(())
    }
}
