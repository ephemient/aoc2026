use std::collections::hash_set::HashSet;
use std::iter::successors;

enum Operation<'a> {
    Append(usize),
    Multiply(usize),
    Divide(usize),
    Replace(&'a str, &'a str),
    Oct,
}

impl Operation<'_> {
    fn call(&self, value: usize) -> usize {
        match self {
            Operation::Append(operand) => 10 * value + operand,
            Operation::Multiply(operand) => value * operand,
            Operation::Divide(operand) => value / operand,
            Operation::Replace(old, new) => value.to_string().replace(old, new).parse().unwrap(),
            Operation::Oct => format!("{0:o}", value).parse().unwrap(),
        }
    }
}

pub struct Day5<'a> {
    operations: Vec<Operation<'a>>,
}

impl<'a> Day5<'a> {
    pub fn new(input: &'a str) -> Self {
        let mut operations = vec![];
        for word in input.split_ascii_whitespace() {
            let Some(word) = word
                .strip_prefix("[")
                .and_then(|word| word.strip_suffix("]"))
            else {
                continue;
            };
            if let Ok(operand) = word.parse() {
                operations.push(Operation::Append(operand));
            } else if let Some(word) = word.strip_prefix('*')
                && let Ok(operand) = word.parse()
            {
                operations.push(Operation::Multiply(operand))
            } else if let Some(word) = word.strip_prefix('/')
                && let Ok(operand) = word.parse()
            {
                operations.push(Operation::Divide(operand))
            } else if let Some((old, new)) = word.split_once("->") {
                operations.push(Operation::Replace(old, new));
            } else if word == "oct" {
                operations.push(Operation::Oct);
            } else if word == "bksp" {
                operations.push(Operation::Divide(10));
            }
        }
        Self { operations }
    }

    pub fn part1(&self) -> usize {
        let mut all_values = HashSet::new();
        successors(Some([0].into()), |values: &HashSet<_>| {
            Some(
                self.operations
                    .iter()
                    .flat_map(|operation| values.iter().map(|value| operation.call(*value)))
                    .collect(),
            )
        })
        .take(4)
        .for_each(|values| all_values.extend(values));
        all_values.iter().sum()
    }

    #[expect(clippy::unnecessary_fold)]
    pub fn part2(&self) -> usize {
        let mut all_values = HashSet::new();
        successors(Some([0].into()), |values: &HashSet<_>| {
            Some(
                self.operations
                    .iter()
                    .flat_map(|operation| values.iter().map(|value| operation.call(*value)))
                    .filter(|value| value < &10000)
                    .collect(),
            )
        })
        .find(|values| {
            !values
                .iter()
                .fold(false, |b, value| all_values.insert(*value) || b)
        });
        all_values.iter().sum()
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use indoc::indoc;
    use pretty_assertions::assert_eq;

    static EXAMPLE: &str = indoc! {"
        [9] [*9] [/2] [1->9] [oct] [bksp]
    "};

    #[test]
    fn part1_examples() {
        assert_eq!(4268, Day5::new(EXAMPLE).part1());
    }

    #[test]
    fn part2_examples() {
        assert_eq!(35332647, Day5::new(EXAMPLE).part2());
    }
}
