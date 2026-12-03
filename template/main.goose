import os;

import aoc_lib from "../lib";

fn part1(input: u8[:]) -> i64 {
    return 0;
}

fn part2(input: u8[:]) -> i64 {
    return 0;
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