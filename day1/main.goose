import os;
import dictionary;
import array;

fn part1(input: u8[:]) -> i64 {
    var counts = dictionary<i64, i64> {};
    for line in input.split('\n') {
        counts.update(parse_int(line.trim()), 1) { it += 1; };
    } 
    let largest: i64[..3] = [];
    let largest_id: i64[..3] = [];
    counts.each() { id, count => block {
        if largest.len == largest.cap {
            if count < largest[largest.len-1] {
                break;
            }
            largest.pop();
            largest_id.pop();
        }
        var index = find_index(largest) { it < count };
        if index == -1 {
            largest.push(count);
            largest_id.push(id);
        } else {
            largest.insert_at(index, count);
            largest_id.insert_at(index, id);
        }
    }}
    return largest_id.fold(1) { a, b => a * b };
}

fn part2(input: u8[:]) -> i64 {
    var counts = dictionary<i64, i64> {};
    for line in input.split('\n') {
        counts.update(parse_int(line.trim()), 1) { it += 1; };
    } 
    let largest: i64[..3] = [];
    let largest_id: i64[..3] = [];
    counts.each() { id, count => block {
        if largest.len == largest.cap {
            if count > largest[largest.len-1] {
                break;
            }
            largest.pop();
            largest_id.pop();
        }
        var index = find_index(largest) { it > count };
        if index == -1 {
            largest.push(count);
            largest_id.push(id);
        } else {
            largest.insert_at(index, count);
            largest_id.insert_at(index, id);
        }
    }}
    return largest_id.fold(1) { a, b => a * b };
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