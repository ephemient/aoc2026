use aoc2026::{day1, day2, day3, day4, day5, day6, day7, day8, day9, day10, day11};
use criterion::Criterion;
use std::env;
use std::fs;
use std::hint::black_box;
use std::io;
use std::path::Path;

fn get_day_input(day: u8) -> io::Result<String> {
    let datadir = env::var("AOC2026_DATADIR")
        .ok()
        .filter(|s| !s.is_empty())
        .unwrap_or_else(|| ".".to_string());
    fs::read_to_string(Path::new(&datadir).join(format!("day{}.txt", day)))
}

fn aoc2026_bench(c: &mut Criterion) -> io::Result<()> {
    let data = get_day_input(1)?;
    let mut g = c.benchmark_group("day 1");
    g.bench_function("both", |b| b.iter(|| day1::solve(black_box(&data))));
    g.finish();

    let data = get_day_input(2)?;
    let mut g = c.benchmark_group("day 2");
    g.bench_function("part 1", |b| b.iter(|| day2::part1(black_box(&data))));
    g.bench_function("part 2", |b| b.iter(|| day2::part2(black_box(&data))));
    g.finish();

    let data = get_day_input(3)?;
    let mut g = c.benchmark_group("day 3");
    g.bench_function("part 1", |b| b.iter(|| day3::part1(black_box(&data))));
    g.bench_function("part 2", |b| b.iter(|| day3::part2(black_box(&data))));
    g.finish();

    let data = get_day_input(4)?;
    let mut g = c.benchmark_group("day 4");
    g.bench_function("part 1", |b| b.iter(|| day4::part1(black_box(&data))));
    g.bench_function("part 2", |b| b.iter(|| day4::part2(black_box(&data))));
    g.finish();

    let data = get_day_input(5)?;
    let mut g = c.benchmark_group("day 5");
    g.bench_function("part 1", |b| b.iter(|| day5::part1(black_box(&data))));
    g.bench_function("part 2", |b| b.iter(|| day5::part2(black_box(&data))));
    g.finish();

    let data = get_day_input(6)?;
    let mut g = c.benchmark_group("day 6");
    g.bench_function("part 1", |b| {
        b.iter(|| day6::Day6::new(black_box(&data)).map(|day6| day6.part1()))
    });
    g.bench_function("part 2", |b| {
        b.iter(|| day6::Day6::new(black_box(&data)).map(|day6| day6.part2()))
    });
    g.bench_function("both", |b| {
        b.iter(|| day6::Day6::new(black_box(&data)).map(|day6| (day6.part1(), day6.part2())))
    });
    g.finish();

    let data = get_day_input(7)?;
    let mut g = c.benchmark_group("day 7");
    g.bench_function("part 1", |b| b.iter(|| day7::part1(black_box(&data))));
    g.bench_function("part 2", |b| b.iter(|| day7::part2(black_box(&data))));
    g.finish();

    let data = get_day_input(8)?;
    let mut g = c.benchmark_group("day 8");
    g.bench_function("part 1", |b| b.iter(|| day8::part1(black_box(&data))));
    g.bench_function("part 2", |b| b.iter(|| day8::part2(black_box(&data))));
    g.finish();

    let data = get_day_input(9)?;
    let mut g = c.benchmark_group("day 9");
    g.bench_function("part 1", |b| b.iter(|| day9::part1(black_box(&data))));
    g.finish();

    let data = get_day_input(10)?;
    let mut g = c.benchmark_group("day 10");
    g.bench_function("part 1", |b| b.iter(|| day10::part1(black_box(&data))));
    g.bench_function("part 2", |b| b.iter(|| day10::part2(black_box(&data))));
    g.finish();

    let data = get_day_input(11)?;
    let mut g = c.benchmark_group("day 11");
    g.bench_function("part 1", |b| b.iter(|| day11::part1(black_box(&data))));
    g.bench_function("part 2", |b| b.iter(|| day11::part2(black_box(&data))));
    g.finish();

    Ok(())
}

fn aoc2026() -> io::Result<()> {
    let mut criterion = Criterion::default().configure_from_args();
    aoc2026_bench(&mut criterion)?;
    Ok(())
}

fn main() -> io::Result<()> {
    aoc2026()?;
    Criterion::default().configure_from_args().final_summary();
    Ok(())
}
