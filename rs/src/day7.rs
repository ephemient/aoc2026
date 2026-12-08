use std::collections::HashMap;

fn solve(input: &str, goal: &str) -> Option<(isize, isize)> {
    let mut rows = input
        .lines()
        .map(|line| {
            let (key, line) = line.split_once(' ')?;
            if let Some(pos) = line.strip_prefix("is at ") {
                let (x, y) = pos.split_once(',')?;
                Some((x.parse().ok()?, y.parse().ok()?, [(key, 1)].into()))
            } else if let Some(line) = line.strip_prefix("is between ") {
                let (x, y) = line.split_once(" and ")?;
                Some((0, 0, [(x, -1), (key, 2), (y, -1)].into()))
            } else {
                let line = line.strip_prefix("is ")?;
                let (pos, key2) = line.split_once(" from ")?;
                let (x, y) = pos.split_once(',')?;
                Some((
                    x.parse().ok()?,
                    y.parse().ok()?,
                    [(key, 1), (key2, -1)].into(),
                ))
            }
        })
        .collect::<Option<Vec<(isize, isize, HashMap<&str, isize>)>>>()?;
    let (mut goal_index, _) = rows
        .iter()
        .enumerate()
        .find(|(_, row)| row.2.contains_key(goal))?;
    loop {
        let goal_row = &rows[goal_index];
        if goal_row.2.len() == 1 {
            let (_, m) = goal_row.2.iter().next()?;
            break Some((goal_row.0 / *m, goal_row.1 / *m));
        }
        let key = *goal_row.2.iter().filter(|(key, _)| **key != goal).next()?.0;
        let (key_index, _) = rows
            .iter()
            .enumerate()
            .find(|(i, row)| *i != goal_index && row.2.contains_key(key))?;
        if key_index < goal_index {
            goal_index -= 1;
        }
        let key_row = rows.remove(key_index);
        let c = *key_row.2.get(key)?;
        for row in &mut rows {
            let Some(d) = row.2.get(key) else {
                continue;
            };
            let g = gcd(c, *d);
            let (c, d) = (c / g, d / g);
            row.0 = row.0 * c - key_row.0 * d;
            row.1 = row.1 * c - key_row.1 * d;
            for (_, value) in &mut row.2 {
                *value *= c;
            }
            for (key, value) in &key_row.2 {
                let value = row.2.get(key).unwrap_or(&0) - value * d;
                if value != 0 {
                    row.2.insert(key, value);
                } else {
                    row.2.remove(key);
                }
            }
        }
    }
}

pub fn part1(input: &str) -> Option<(isize, isize)> {
    solve(input, "SHOVEL")
}

pub fn part2(input: &str) -> Option<(isize, isize)> {
    solve(input, "X")
}

fn gcd(mut a: isize, mut b: isize) -> isize {
    loop {
        if b == 0 {
            return a;
        }
        (b, a) = (a % b, b);
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use indoc::indoc;
    use pretty_assertions::assert_eq;

    static EXAMPLE: &str = indoc! {"
        A is at 10606,13707
        B is +17,-161 from A
        C is -91,+60 from D
        E is at 10379,13888
        G is +0,-0 from H
        SHOVEL is between F and C
        F is at 9960,13817
        D is between E and B
    "};

    #[test]
    fn part1_examples() {
        assert_eq!(Some((10185, 13797)), part1(EXAMPLE));
    }
}
