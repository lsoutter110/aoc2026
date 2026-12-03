import os;

import aoc_lib from "../lib";

fn part1(input: u8[:]) -> i64 {
    let grid, w, h = map_to_grid(input);
    var squares = 0;
    for size in 1..min(w, h) {
        for x in w-size {
            for y in w-size {
                guard grid[y][x] == '#';
                guard grid[y+size][x] == '#';
                guard grid[y][x+size] == '#';
                guard grid[y+size][x+size] == '#';
                squares++;
            }
        }
    }
    return squares;
}

fn part2(input: u8[:]) -> i64 {
    let grid, w, h = map_to_grid(input);
    var squares = 0;
    for size in 1..min(w, h) {
        for x in w-size {
            for y in h-size {
                for rot in size {
                    guard grid[y][x+rot] == '#';
                    guard grid[y+size-rot][x] == '#';
                    guard grid[y+rot][x+size] == '#';
                    guard grid[y+size][x+size-rot] == '#';
                    squares++;
                }
            }
        }
    }
    return squares;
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