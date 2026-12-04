from collections import Counter
from math import prod


def _solve(input: str) -> tuple[int, int]:
    """
    >>> _solve(_SAMPLE_INPUT)
    (186276, 193050)
    """
    counts = Counter(int(line) for line in input.splitlines()).most_common()
    return prod(key for key, _ in counts[:3]), prod(key for key, _ in counts[-3:])


_SAMPLE_INPUT = """57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
"""

parts = (_solve,)
