
from std.testing import assert_equal

def part1(filename: String) raises -> Int:
    var result = 0
            
    with open(filename, "r") as f:
        var lines = f.read().splitlines()
        for line in lines:
            if not line: break
        
            print(line)

    return result


def part2(filename: String) raises -> Int:
    var result = 0

    with open(filename, "r") as f:
        var lines = f.read().splitlines()
        for line in lines:
            if not line: break
            
            print(line)
    
    return result

def main_unsafe() raises -> None:
    assert_equal(part1("example.txt"), 0);
    var result1 = part1("full.txt");
    assert_equal(result1, 0);
    print("part 1:", result1);

    assert_equal(part2("example.txt"), 0);
    var result2 = part2("full.txt");
    assert_equal(result2, 0);
    print("part 2:", result2);


def main():
    try:
        main_unsafe()
        print("all good")
    except e:
        print('something went wrong', e)

