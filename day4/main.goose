import os;

import aoc_lib from "../lib";

fn verify_len(barcode: u8[:], length: i64) -> bool {
    for instr in length {
        var i: i64 = instr;
        var col: u8 = '?';
        while i < barcode.len {
            if col == '?' {
                col = barcode[i];
            } else if barcode[i] != '?' && col != barcode[i] {
                return false;
            }
            i += length;
        }
    }
    return true;
}

fn part1(input: u8[:]) -> i64 {
    var total = 0;
    for barcode in input.split('\n') {
        for i in 1..barcode.len+1 {
            guard verify_len(barcode, i);
            total += i;
            break;
        }
    }
    return total;
}

fn part2(input: u8[:]) -> i64 {
    let barcode: u8[>..] = [];
    join(barcode, input.split('\n'), "");
    for i in 1..barcode.len+1 {
        guard verify_len(barcode, i);
        return i;
    }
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