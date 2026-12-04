def _part1(input: str) -> int:
    return sum(_solve1(line) for line in input.splitlines())


def _part2(input: str) -> int:
    return _solve1("".join(input.splitlines()))


def _solve1(input: str) -> int:
    for x in range(1, len(input) + 1):
        if all(len(set(input[i::x]).difference("?")) <= 1 for i in range(x)):
            return x
    return 0


parts = (_part1, _part2)
