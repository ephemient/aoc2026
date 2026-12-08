from math import sqrt


def _part1(input: str) -> str:
    """
    >>> _part1(_SAMPLE_INPUT)
    'dceacbed'
    """
    return _solve(input, offset=-1)


def _part2(input: str) -> str:
    """
    >>> _part2(_SAMPLE_INPUT)
    'edebcaac'
    """
    return _solve(input, offset=99999999999999)


def _solve(input: str, offset: int) -> str:
    line1, line2, line3 = input.splitlines()
    seed = line1[line1.index(": ") + 2 :]
    start = int(line2[line2.index(": ") + 2 :]) + offset
    length = int(line3[line3.index(": ") + 2 :])
    result = ""
    for i in range(start, start + length):
        while i >= len(seed):
            n = int(sqrt(0.25 + 2 * (i - len(seed))) - 0.5)
            k = i - (len(seed) + n * (n + 1) // 2)
            i = 2 * n - k
        result += seed[i]
    return result


_SAMPLE_INPUT = """Seed: abcde
Password start: 60
Password length: 8
"""

parts = _part1, _part2
