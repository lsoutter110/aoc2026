import os;

import aoc_lib from "../lib";

fn c2i(c: u8) -> i64 {
    return match c {
        'r' => 0,
        'o' => 1,
        'y' => 2,
        'g' => 3,
        'b' => 4,
        'v' => 5,
        _ => -1,
    };
}

fn part1(input: u8[:]) -> i64 {
    var pos = 0;
    for c in input {
        pos = pos + (c2i(c) - pos - 1)%6 + 1;
    }
    return pos;
}

fn part2(input: u8[:]) -> i64 {
    return input.len*6-5;
}

fn main() {
    guard arg_count() > 1 else { print("Expected input file as argument")}

    let contents: u8[>..] = [];
    read_file(args()[1], contents);

    let result1 = part1(contents);
    print(str("Part 1: ", result1));

    let result2 = part2(contents);
    print(str("Part 2: ", result2));
}