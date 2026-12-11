#[derive(Debug)]
enum Cond {
    Less(i64),
    Greater(i64),
}

#[derive(Debug)]
enum Op {
    /// acc + x
    Add(i64),
    /// x - acc
    Sub(i64),
}

#[derive(Debug)]
struct Instr {
    cond: Option<Cond>,
    op: Op,
}

#[derive(Debug, Clone, Copy)]
struct Range {
    min: i64,
    max: i64,
}

fn parse_cond(cond: &str) -> Cond {
    let less = cond.strip_prefix("< ").map(|n| Cond::Less(n.parse().unwrap()));
    let greater =
        cond.strip_prefix("> ").map(|n| Cond::Greater(n.parse().unwrap()));
    less.or(greater).unwrap()
}

fn parse_line(line: &str) -> Instr {
    let (rest, cond) = if let Some((rest, cond)) = line.split_once(" if acc ") {
        (rest, Some(parse_cond(cond)))
    } else {
        (line, None)
    };

    let rest = rest.strip_prefix("acc = ").unwrap();

    let add = rest.strip_prefix("acc + ").map(|n| Op::Add(n.parse().unwrap()));
    let sub = rest.strip_suffix(" - acc").map(|n| Op::Sub(n.parse().unwrap()));

    Instr {
        op: add.or(sub).unwrap(),
        cond: cond,
    }
}

fn main() {
    let input = std::fs::read_to_string("input.txt").unwrap();
    let instrs: Vec<Instr> = input.lines().map(parse_line).rev().collect();
    let mut ranges = vec![Range {
        min: 2026,
        max: 2026,
    }];

    for instr in &instrs {
        let mut new_ranges: Vec<Range> = ranges
            .iter()
            .map(|range| match instr.op {
                Op::Add(n) => Range {
                    min: range.min - n,
                    max: range.max - n,
                },
                Op::Sub(n) => Range {
                    min: n - range.max,
                    max: n - range.min,
                },
            })
            .flat_map(|range| match instr.cond {
                Some(Cond::Less(n)) => {
                    if range.max < n {
                        Some(range)
                    } else if range.min < n {
                        Some(Range {
                            min: range.min,
                            max: n - 1,
                        })
                    } else {
                        None
                    }
                }
                Some(Cond::Greater(n)) => {
                    if range.min > n {
                        Some(range)
                    } else if range.max > n {
                        Some(Range {
                            min: n + 1,
                            max: range.max,
                        })
                    } else {
                        None
                    }
                }
                None => Some(range),
            })
            .collect();
        ranges = ranges
            .clone()
            .iter()
            .flat_map(|range| match instr.cond {
                Some(Cond::Less(n)) => {
                    if range.min >= n {
                        Some(*range)
                    } else if range.max >= n {
                        Some(Range {
                            min: n,
                            max: range.max,
                        })
                    } else {
                        None
                    }
                }
                Some(Cond::Greater(n)) => {
                    if range.max <= n {
                        Some(*range)
                    } else if range.min <= n {
                        Some(Range {
                            min: range.min,
                            max: n,
                        })
                    } else {
                        None
                    }
                }
                None => None,
            })
            .collect();

        ranges.append(&mut new_ranges);

        ranges.sort_by(|a, b| a.min.cmp(&b.min));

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
