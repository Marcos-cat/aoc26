#[derive(Debug, Clone, Copy)]
enum Cond {
    Less(i64),
    Greater(i64),
}

#[derive(Debug, Clone, Copy)]
enum Op {
    Add(i64),
    Sub(i64),
}

#[derive(Debug)]
struct Instr {
    cond: Cond,
    op: Op,
}

#[derive(Debug, Clone, Copy)]
struct Range {
    min: i64,
    max: i64,
}

impl Range {
    fn new(min: i64, max: i64) -> Self { Self { min, max } }
}

fn parse_cond(cond: &str) -> Cond {
    let less = cond.strip_prefix("< ").map(|n| Cond::Less(n.parse().unwrap()));
    let greater =
        cond.strip_prefix("> ").map(|n| Cond::Greater(n.parse().unwrap()));
    less.or(greater).unwrap()
}

fn parse_line(line: &str) -> Instr {
    let (rest, cond) = if let Some((rest, cond)) = line.split_once(" if acc ") {
        (rest, parse_cond(cond))
    } else {
        (line, Cond::Less(i64::MAX))
    };

    let rest = rest.strip_prefix("acc = ").unwrap();

    let add = rest.strip_prefix("acc + ").map(|n| Op::Add(n.parse().unwrap()));
    let sub = rest.strip_suffix(" - acc").map(|n| Op::Sub(n.parse().unwrap()));

    Instr {
        op: add.or(sub).unwrap(),
        cond,
    }
}

fn un_less(range: &Range, n: i64) -> Range {
    if range.max < n { *range } else { Range::new(range.min, n - 1) }
}
fn un_greater(range: &Range, n: i64) -> Range {
    if range.min > n { *range } else { Range::new(n + 1, range.max) }
}
fn pass_less(range: &Range, n: i64) -> Range {
    if range.min >= n { *range } else { Range::new(n, range.max) }
}
fn pass_greater(range: &Range, n: i64) -> Range {
    if range.max <= n { *range } else { Range::new(range.min, n) }
}

fn un_op(op: &Op, range: &Range) -> Range {
    match op {
        Op::Add(n) => Range::new(range.min - n, range.max - n),
        Op::Sub(n) => Range::new(n - range.max, n - range.min),
    }
}

fn main() {
    let input = std::fs::read_to_string("input.txt").unwrap();
    let instrs: Vec<Instr> = input.lines().map(parse_line).rev().collect();
    let mut ranges = vec![Range::new(2026, 2026)];

    for instr in &instrs {
        let mut un_ranges: Vec<Range> = ranges
            .iter()
            .map(|range| un_op(&instr.op, range))
            .map(|range| match instr.cond {
                Cond::Less(n) => un_less(&range, n),
                Cond::Greater(n) => un_greater(&range, n),
            })
            .collect();
        let mut pass_ranges: Vec<Range> = ranges
            .iter()
            .map(|range| match instr.cond {
                Cond::Less(n) => pass_less(range, n),
                Cond::Greater(n) => pass_greater(range, n),
            })
            .collect();

        pass_ranges.append(&mut un_ranges);

        ranges = pass_ranges
            .into_iter()
            .filter(|range| range.min <= range.max)
            .collect();

        ranges.sort_by_key(|a| a.min);

        let mut collasped = vec![*ranges.first().unwrap()];
        for range in ranges {
            let last = collasped.last_mut().unwrap();
            if last.max + 1 >= range.min {
                last.max = last.max.max(range.max)
            } else {
                collasped.push(range);
            }
        }

        ranges = collasped;
    }

    let count: i64 = ranges.iter().map(|range| range.max - range.min + 1).sum();

    println!("{:?}", count);
}
