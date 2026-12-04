def _part1(input: str) -> int:
    """
    >>> _part1("#...#\\n.....\\n.....\\n.....\\n#...#\\n")
    1
    >>> _part1(".#..#\\n.....\\n.....\\n.#..#\\n.....\\n")
    1
    >>> _part1(".....\\n.....\\n.##..\\n.##..\\n.....\\n")
    1
    >>> _part1("#.###\\n.##.#\\n##.##\\n.#.#.\\n.##.#\\n")
    1
    >>> _part1("#..#\\n.##.\\n.##.\\n#..#\\n")
    2
    >>> _part1("#...#\\n.....\\n..#.#\\n.....\\n#.#.#\\n")
    2
    >>> _part1("#...#..\\n.......\\n..#...#\\n.......\\n#...#..\\n.......\\n..#...#\\n")
    2
    >>> _part1(".##..\\n.##.#\\n.....\\n#.##.\\n..##.\\n")
    2
    >>> _part1("#.#.#\\n.....\\n#.#.#\\n.....\\n#.#.#\\n")
    5
    >>> _part1("#####\\n#####\\n#####\\n#####\\n#####\\n")
    30
    """
    lines, count = input.splitlines(), 0
    for y in range(len(lines) - 1):
        line0 = lines[y]
        for x in range(len(line0) - 1):
            if line0[x] != "#":
                continue
            for d in range(1, min(len(line0) - x, len(lines) - y)):
                if line0[x + d] != "#":
                    continue
                line1 = lines[y + d]
                if x + d < len(line1) and line1[x] == "#" and line1[x + d] == "#":
                    count += 1
    return count


def _part2(input: str) -> int:
    """
    >>> _part2("#...#\\n.....\\n.....\\n.....\\n#...#\\n")
    1
    >>> _part2(".#...\\n....#\\n.....\\n#....\\n...#.\\n")
    1
    >>> _part2("..#..\\n.....\\n#...#\\n.....\\n..#..\\n")
    1
    >>> _part2("....#..\\n.......\\n#......\\n.......\\n......#\\n.......\\n..#....\\n")
    1
    >>> _part2("#..#..#\\n.......\\n.......\\n#..#..#\\n.......\\n.......\\n#..#..#\\n")
    6
    >>> _part2("..#....\\n....#..\\n.#....#\\n...#...\\n#....#.\\n..#....\\n....#..\\n")
    6
    >>> _part2("#.###\\n.##.#\\n##.##\\n.#.#.\\n.##.#\\n")
    5
    >>> _part2("#######\\n#######\\n#######\\n#######\\n#######\\n#######\\n#######\\n")
    196
    """
    lines, count = input.splitlines(), 0
    for y in range(len(lines) - 1):
        line0 = lines[y]
        for x in range(len(line0) - 1):
            if line0[x] != "#":
                continue
            for dy in range(min(x + 1, len(lines) - y)):
                line1 = lines[y + dy]
                for dx in range(1, min(len(line1) - x, len(lines) - y - dy)):
                    if (
                        line1[x + dx] == "#"
                        and x - dy < len(lines[y + dx])
                        and lines[y + dx][x - dy] == "#"
                        and x + dx - dy < len(lines[y + dy + dx])
                        and lines[y + dy + dx][x + dx - dy] == "#"
                    ):
                        count += 1
    return count


parts = (_part1, _part2)
