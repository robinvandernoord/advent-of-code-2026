
from std.testing import assert_equal
from std.collections import Counter
from std.collections.counter import CountTuple



def product(values: List[CountTuple[Int]]) -> Int:
    var result = 1
    for value in values:
        result *= value._value
    return result

def product(values: List[Int]) -> Int:
    var result = 1
    for value in values:
        result *= value
    return result


def part1(filename: String) raises -> Int:
    var counts = Counter[Int]()
        
    with open(filename, "r") as f:
        var lines = f.read().splitlines()
        for line in lines:
            if not line: break
        
            counts[Int(line)] += 1 

    return product(counts.most_common(3))

def least_common(counts: Counter[Int], n: Int) -> List[Int]:
    var l = len(counts)
    var ordered = counts.most_common(l)
    return [i._value for i in ordered[l-n:]]


def part2(filename: String) raises -> Int:
    var counts = Counter[Int]()
        
    with open(filename, "r") as f:
        var lines = f.read().splitlines()
        for line in lines:
            if not line: break
        
            counts[Int(line)] += 1 

    # sort by uncommon:
    return product(least_common(counts, 3))


def main_unsafe() raises -> None:
    assert_equal(part1("example.txt"), 186276);
    var result1 = part1("full.txt");
    assert_equal(result1, 208811148);
    print("part 1:", result1);

    assert_equal(part2("example.txt"), 193050);
    var result2 = part2("full.txt");
    assert_equal(result2, 36672000);
    print("part 2:", result2);


def main():
    try:
        main_unsafe()
        print("all good")
    except e:
        print('something went wrong', e)

