use std::cmp::min;
use std::str::FromStr;

trait Day11 {
    type Value;
    type Acc;

    fn if_lt(line: &str, value: Self::Value, acc: Self::Acc) -> Self::Acc;
    fn if_gt(line: &str, value: Self::Value, acc: Self::Acc) -> Self::Acc;
    fn add(value: Self::Value, acc: Self::Acc) -> Self::Acc;
    fn sub(value: Self::Value, acc: Self::Acc) -> Self::Acc;
}

fn step<Part: Day11>(acc: Part::Acc, line: &str) -> Part::Acc
where
    Part::Value: FromStr,
{
    if let Some((line, value)) = line.split_once(" if acc < ")
        && let Ok(value) = value.parse()
    {
        Part::if_lt(line, value, acc)
    } else if let Some((line, value)) = line.split_once(" if acc > ")
        && let Ok(value) = value.parse()
    {
        Part::if_gt(line, value, acc)
    } else if let Some(value) = line.strip_prefix("acc = acc + ")
        && let Ok(value) = value.parse()
    {
        Part::add(value, acc)
    } else if let Some(line) = line.strip_prefix("acc = ")
        && let Some(value) = line.strip_suffix(" - acc")
        && let Ok(value) = value.parse()
    {
        Part::sub(value, acc)
    } else {
        acc
    }
}

pub fn part1(input: &str) -> isize {
    input.lines().fold(2026, step::<Part1>)
}
struct Part1();
impl Day11 for Part1 {
    type Value = isize;
    type Acc = isize;

    fn if_lt(line: &str, value: Self::Value, acc: Self::Acc) -> Self::Acc {
        if acc < value {
            step::<Part1>(acc, line)
        } else {
            acc
        }
    }

    fn if_gt(line: &str, value: Self::Value, acc: Self::Acc) -> Self::Acc {
        if acc > value {
            step::<Part1>(acc, line)
        } else {
            acc
        }
    }

    fn add(value: Self::Value, acc: Self::Acc) -> Self::Acc {
        acc + value
    }

    fn sub(value: Self::Value, acc: Self::Acc) -> Self::Acc {
        value - acc
    }
}

pub fn part2(input: &str) -> usize {
    input
        .lines()
        .fold(vec![(isize::MIN, isize::MAX, 1)], step::<Part2>)
        .into_iter()
        .find(|(lo, hi, _)| (*lo..=*hi).contains(&2026))
        .map_or(0, |(_, _, n)| n)
}
struct Part2();
impl Day11 for Part2 {
    type Value = isize;
    type Acc = Vec<(isize, isize, usize)>;

    fn if_lt(line: &str, value: Self::Value, acc: Self::Acc) -> Self::Acc {
        let (lo, hi) = split(acc, value);
        merge(&step::<Part2>(lo, line), &hi)
    }

    fn if_gt(line: &str, value: Self::Value, acc: Self::Acc) -> Self::Acc {
        let (lo, hi) = split(acc, value + 1);
        merge(&lo, &step::<Part2>(hi, line))
    }

    fn add(value: Self::Value, mut acc: Self::Acc) -> Self::Acc {
        for (lo, hi, _) in &mut acc {
            (*lo, *hi) = (lo.saturating_add(value), hi.saturating_add(value));
        }
        acc
    }

    fn sub(value: Self::Value, mut acc: Self::Acc) -> Self::Acc {
        for (lo, hi, _) in &mut acc {
            (*lo, *hi) = (value.saturating_sub(*hi), value.saturating_sub(*lo));
        }
        acc.reverse();
        acc
    }
}

fn split(
    mut acc: <Part2 as Day11>::Acc,
    pivot: <Part2 as Day11>::Value,
) -> (<Part2 as Day11>::Acc, <Part2 as Day11>::Acc) {
    let i = acc
        .iter()
        .position(|(_, hi, _)| pivot <= *hi)
        .unwrap_or(acc.len());
    let rest = if let Some((lo, hi, n)) = acc.get(i).copied()
        && lo < pivot
    {
        acc[i].1 = pivot - 1;
        [(pivot, hi, n)]
            .into_iter()
            .chain(acc.drain(i + 1..))
            .collect()
    } else {
        acc.drain(i..).collect()
    };
    (acc, rest)
}

struct PushBackIterator<I: Iterator> {
    cache: Option<<I as Iterator>::Item>,
    iter: I,
}

impl<I: Iterator> Iterator for PushBackIterator<I> {
    type Item = <I as Iterator>::Item;

    fn next(&mut self) -> Option<Self::Item> {
        self.cache.take().or_else(|| self.iter.next())
    }
}

impl<I: Iterator> PushBackIterator<I> {
    fn push_back(&mut self, item: <Self as Iterator>::Item) {
        assert!(self.cache.replace(item).is_none());
    }
}

fn merge(first: &<Part2 as Day11>::Acc, second: &<Part2 as Day11>::Acc) -> <Part2 as Day11>::Acc {
    let mut merged = vec![];
    let mut first = PushBackIterator {
        cache: None,
        iter: first.iter().copied(),
    };
    let mut second = PushBackIterator {
        cache: None,
        iter: second.iter().copied(),
    };
    loop {
        match (first.next(), second.next()) {
            (Some(a @ (lo1, hi1, n1)), Some(b @ (lo2, hi2, n2))) => {
                if hi1 < lo2 {
                    merged.push(a);
                    second.push_back(b);
                } else if hi2 < lo1 {
                    merged.push(b);
                    first.push_back(a);
                } else if lo1 < lo2 {
                    merged.push((lo1, lo2 - 1, n1));
                    first.push_back((lo2, hi1, n1));
                    second.push_back((lo2, hi2, n2));
                } else if lo2 < lo1 {
                    merged.push((lo2, lo1 - 1, n2));
                    first.push_back((lo1, hi1, n1));
                    second.push_back((lo1, hi2, n2));
                } else {
                    merged.push((lo1, min(hi1, hi2), n1 + n2));
                    if hi1 < hi2 {
                        second.push_back((hi1 + 1, hi2, n2));
                    } else if hi2 < hi1 {
                        first.push_back((hi2 + 1, hi1, n1));
                    }
                }
                continue;
            }
            (Some(a), _) => {
                merged.push(a);
                merged.extend(first);
            }
            (_, Some(b)) => {
                merged.push(b);
                merged.extend(second);
            }
            _ => (),
        }
        break;
    }
    merged
}

#[cfg(test)]
mod tests {
    use super::*;
    use indoc::indoc;
    use pretty_assertions::assert_eq;

    static EXAMPLE: &str = indoc! {"
        acc = acc + 48 if acc < 460
        acc = 1538 - acc
        acc = 2109 - acc if acc > 1055
        acc = acc + 513
        acc = acc + -8 if acc > 1554
        acc = 3937 - acc
        acc = 4773 - acc if acc > 2385
        acc = acc + 1 if acc > 2380
        acc = 4765 - acc if acc < 2382
        acc = acc + -1 if acc < 2384
        acc = 4769 - acc if acc < 2385
        acc = acc + -359
    "};

    #[test]
    fn part1_examples() {
        assert_eq!(3545, part1(EXAMPLE));
    }

    #[test]
    fn part2_examples() {
        assert_eq!(40, part2(EXAMPLE));
    }
}
