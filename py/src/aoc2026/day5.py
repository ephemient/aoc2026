from collections.abc import Callable, Generator
from dataclasses import dataclass


@dataclass
class _Append(Callable):
    operand: int

    def __call__(self, value: int) -> int:
        return 10 * value + self.operand


@dataclass
class _Multiply(Callable):
    operand: int

    def __call__(self, value: int) -> int:
        return value * self.operand


@dataclass
class _Divide(Callable):
    operand: int

    def __call__(self, value: int) -> int:
        return value // self.operand


@dataclass
class _Replace(Callable):
    old: str
    new: str

    def __call__(self, value: int) -> int:
        return int(str(value).replace(self.old, self.new))


@dataclass
class _Oct(Callable):
    def __call__(self, value: int) -> int:
        return int(oct(value)[2:])


def _parse(input: str) -> Generator[Callable[[int], int]]:
    for word in input.split():
        if word[:1] != "[" or word[-1:] != "]":
            continue
        word = word[1:-1]
        if word.isdigit():
            yield _Append(int(word))
        elif word[:1] == "*" and word[1:].isdigit():
            yield _Multiply(int(word[1:]))
        elif word[:1] == "/" and word[1:].isdigit():
            yield _Divide(int(word[1:]))
        elif "->" in word:
            yield _Replace(*word.split("->", maxsplit=1))
        elif word == "oct":
            yield _Oct()
        elif word == "bksp":
            yield _Divide(10)


def _part1(input: str) -> int:
    """
    >>> _part1(_SAMPLE_INPUT)
    4268
    """
    operations = list(_parse(input))
    all_values = {0}
    last_values = frozenset(all_values)
    for _ in range(3):
        last_values = frozenset(
            operation(value) for operation in operations for value in last_values
        )
        all_values |= last_values
    return sum(all_values)


def _part2(input: str) -> int:
    """
    >>> _part2(_SAMPLE_INPUT)
    35332647
    """
    operations = list(_parse(input))
    all_values = {0}
    last_values = frozenset(all_values)
    while True:
        last_values = frozenset(
            new_value
            for operation in operations
            for value in last_values
            if (new_value := operation(value)) < 10000
        )
        if all_values.issuperset(last_values):
            break
        all_values.update(last_values)
    return sum(all_values)


_SAMPLE_INPUT = "[9] [*9] [/2] [1->9] [oct] [bksp]\n"


parts = _part1, _part2
