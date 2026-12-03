from collections import Counter
from math import prod


def _solve(input: str) -> tuple[int, int]:
    counts = Counter(int(line) for line in input.splitlines()).most_common()
    return prod(key for key, _ in counts[:3]), prod(key for key, _ in counts[-3:])


parts = (_solve,)
