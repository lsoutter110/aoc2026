import os;
import dictionary;
import aoc_lib from "../lib";

struct Count {
    key: i64,
    value: i64
}

fn part1(input: u8[:]) -> i64 {
    var counts = dictionary<i64, i64> {};
    for line in input.split('\n') {
        counts.update(parse_int(line.trim()), 1) { it += 1; };
    } 
    let largest = first_n(
        iter_dict<i64,i64,Count>(counts),
        3
    ) { a, b => a.value > b.value };
    return largest.fold(1) { a, b => a * b.key };
}

fn part2(input: u8[:]) -> i64 {
    var counts = dictionary<i64, i64> {};
    for line in input.split('\n') {
        counts.update(parse_int(line.trim()), 1) { it += 1; };
    } 
    let smallest = first_n(
        iter_dict<i64,i64,Count>(counts),
        3
    ) { a, b => a.value < b.value };
    return smallest.fold(1) { a, b => a * b.key };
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