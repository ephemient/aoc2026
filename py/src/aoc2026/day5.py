from collections import deque
from collections.abc import Callable, Generator, Iterable
from dataclasses import dataclass
from math import inf
from numbers import Number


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


def _solve(
    operations: Iterable[Callable[[int], int]],
    maxdepth: Number,
    maxvalue: Number,
) -> int:
    values = set()
    queue = deque(((0, 0),))
    while queue:
        value, depth = queue.popleft()
        if value in values:
            continue
        values.add(value)
        if depth < maxdepth:
            queue.extend(
                (newvalue, depth + 1)
                for operation in operations
                if (newvalue := operation(value)) <= maxvalue
            )
    return sum(values)


def _part1(input: str) -> int:
    """
    >>> _part1(_SAMPLE_INPUT)
    4268
    """
    return _solve(list(_parse(input)), maxdepth=3, maxvalue=inf)


def _part2(input: str) -> int:
    """
    >>> _part2(_SAMPLE_INPUT)
    35332647
    """
    return _solve(list(_parse(input)), maxdepth=inf, maxvalue=9999)


_SAMPLE_INPUT = "[9] [*9] [/2] [1->9] [oct] [bksp]\n"


parts = _part1, _part2
