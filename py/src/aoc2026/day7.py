from dataclasses import dataclass
from math import gcd


@dataclass
class _Row:
    x: int
    y: int
    coeff: dict[str, int]

    def eliminate(self, other: _Row, otherkey: str) -> _Row:
        d = self.coeff.get(otherkey)
        if not d:
            return self
        c = other.coeff[otherkey]
        g = gcd(c, d)
        c, d = c // g, d // g
        x = self.x * c - other.x * d
        y = self.y * c - other.y * d
        coeff = {key: value * c for key, value in self.coeff.items()}
        for key, value in other.coeff.items():
            value = coeff.get(key, 0) - d * value
            if value:
                coeff[key] = value
            elif key in coeff:
                del coeff[key]
        return _Row(x, y, coeff)


def _solve(input: str, goal: str) -> str:
    rows = []
    for line in input.splitlines():
        match line.split():
            case [name, "is", "at", pos]:
                x, y = tuple(map(int, pos.split(",")))
                row = _Row(x, y, {name: 1})
            case [src, "is", pos, "from", dst]:
                x, y = tuple(map(int, pos.split(",")))
                row = _Row(x, y, {src: 1, dst: -1})
            case [b, "is", "between", a, "and", c]:
                row = _Row(0, 0, {a: -1, b: 2, c: -1})
            case _:
                continue
        rows.append(row)
        if goal in row.coeff:
            goalrow = row
    while len(goalrow.coeff) > 1:
        otherkey = next(key for key in goalrow.coeff if key != goal)
        for i, otherrow in enumerate(rows):
            if otherrow != goalrow and otherkey in otherrow.coeff:
                rows.pop(i)
                break
        else:
            raise RuntimeError()
        rows = [
            newrow
            for row in rows
            if goal in (newrow := row.eliminate(otherrow, otherkey)).coeff
            and (goalrow := newrow)
            or True
        ]
    m = goalrow.coeff[goal]
    return f"{goalrow.x // m},{goalrow.y // m}"


def _part1(input: str) -> int:
    """
    >>> _part1(_SAMPLE_INPUT)
    '10185,13797'
    """
    return _solve(input, "SHOVEL")


def _part2(input: str) -> int:
    return _solve(input, "X")


_SAMPLE_INPUT = """A is at 10606,13707
B is +17,-161 from A
C is -91,+60 from D
E is at 10379,13888
G is +0,-0 from H
SHOVEL is between F and C
F is at 9960,13817
D is between E and B
"""

parts = _part1, _part2
