from collections import defaultdict, deque


def _preprocess(input: str) -> tuple[dict[int, set[int]], set[int], set[int]]:
    edges = defaultdict(set)
    for line in input.splitlines():
        if "-" not in line:
            continue
        lhs, rhs = line.split("-", maxsplit=1)
        key = int(lhs)
        for value in rhs.split(","):
            value = int(value)
            edges[key].add(value)
            edges[value].add(key)
    corners, sides = set(), set()
    for key, values in edges.items():
        match len(values):
            case 2:
                corners.add(key)
            case 3:
                sides.add(key)
    return edges, corners, sides


def _distances(edges: dict[int, set[int]], *start: int) -> dict[int, int]:
    distances, queue = {}, deque((key, 0) for key in start)
    while queue:
        key, distance = queue.popleft()
        if key in distances:
            continue
        distances[key] = distance
        queue.extend((value, distance + 1) for value in edges[key])
    return distances


def _part1(input: str) -> int:
    """
    >>> _part1(_SAMPLE_INPUT)
    6
    """
    edges, corners, _ = _preprocess(input)
    cornerdistances = _distances(edges, *corners)
    return max(cornerdistances, key=cornerdistances.get)


def _part2(
    input: str,
    point1: tuple[int, int] = (47, 30),
    point2: tuple[int, int] = (29, 59),
    point3: tuple[int, int] = (56, 35),
    target: int = 2026,
) -> str:
    """
    >>> _part2(_SAMPLE_INPUT, point1=(11, 20), point2=(10, 22), point3=(12, 20), target=7)
    '12,22'
    """
    edges, corners, sides = _preprocess(input)
    corner, axes = next(iter(corners)), []
    for start in edges[corner]:
        last, cur = axis = [corner, start]
        while cur in sides:
            last, cur = (
                cur,
                next(
                    value
                    for value in edges[cur]
                    if value != last and (value in corners or value in sides)
                ),
            )
            axis.append(cur)
        axes.append(_distances(edges, *axis))
    for x, y in (axes, axes[::-1]):
        for mx in (1, -1):
            for my in (1, -1):
                dx = point1[0] - mx * x[1]
                dy = point1[1] - my * y[1]
                if (
                    mx * x[2] + dx == point2[0]
                    and my * y[2] + dy == point2[1]
                    and mx * x[3] + dx == point3[0]
                    and my * y[3] + dy == point3[1]
                ):
                    return f"{mx * x[target] + dx},{my * y[target] + dy}"
    raise ValueError()


_SAMPLE_INPUT = """7-8
6-9,8
1-4,6
5-7,6,2
9-2,4
3-1
8-3
"""

parts = _part1, _part2
