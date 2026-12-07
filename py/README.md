# [Advent of Code 2026](https://adventofcode.com/2026)
### my answers in [Python](https://www.python.org/) ![Python CI](https://github.com/ephemient/aoc2026/workflows/Python%20CI/badge.svg)

This project builds with [uv](https://docs.astral.sh/uv/).

Setup:

```sh
curl -LsSf https://astral.sh/uv/install.sh | sh
```

Run the test suite:

```sh
uv run pytest
```

Run the benchmarks:

```sh
uv run pytest --benchmark-enable
```

Print solutions for the inputs provided in local data files:

```sh
uv run aoc2026
```

Lint and format code with [Ruff](https://docs.astral.sh/ruff/):

```sh
uv run ruff check --fix
uv run ruff format
```
