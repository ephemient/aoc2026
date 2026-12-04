def _part1(input: str) -> int:
    """
    >>> _part1("obbvb")
    16
    >>> _part1("roygbv")
    11
    >>> _part1("vbgyor")
    30
    >>> _part1("vvvvvv")
    35
    """
    pos = 0
    for c in input:
        try:
            r = "roygbv".index(c)
        except ValueError:
            continue
        pos = (pos + 6 - r) // 6 * 6 + r
    return pos


def _part2(input: str) -> int:
    """
    >>> _part2("rybryb")
    32
    >>> _part2("vrvbvg")
    33
    >>> _part2("groovyyoyo")
    55
    >>> _part2("roygbvroygbvroygbv")
    103
    """
    n, d = 0, 0
    for c in input:
        try:
            e = "rvbgyo".index(c)
        except ValueError:
            continue
        n += 1
        d = max(d, e)
    return 6 * n - d


parts = (_part1, _part2)
