def _part1(input: str) -> int:
    pos = 0
    for c in input:
        try:
            r = "roygbv".index(c)
        except ValueError:
            continue
        pos = (pos + 6 - r) // 6 * 6 + r
    return pos


def _part2(input: str) -> int:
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
