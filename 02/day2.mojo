
from std.testing import assert_equal, assert_not_equal
from std.pathlib import Path

comptime pattern = "roygbv"
comptime pat_len = 6 # len(pattern)
comptime sorted_order = "rvbgyo" # part 2

def load_program(filename_or_program: String) raises -> String:
    if not filename_or_program.endswith(".txt"):
        return filename_or_program

    return Path(filename_or_program).read_text()

def part1(filename_or_program: String) raises -> Int:
    var program = load_program(filename_or_program)
    
    var idx = 0
    for char in program.strip():
        for _ in range(pat_len):
            idx += 1
            var byte = pattern[byte=(idx % pat_len)]
            if byte == char: break 

    return idx

def rearrange_program(program: String) raises -> String:
    # start with r's, if any
    # then end-to-front
    var stack = [String(c) for c in program.strip()]
    
    var final = ""
    for char in sorted_order:
        while char in stack:
            final += stack.pop(stack.index(char))
    
    return final

def part2(filename_or_program: String, rearrange_to: Optional[String] = None) raises -> Int:
    var program = load_program(filename_or_program)

    program = rearrange_program(program)    
    
    if case .Some(new_program) = rearrange_to:
        assert_equal(new_program, program)
    
    return part1(program)

def main_unsafe() raises -> None:
    assert_equal(part1("obbvb"), 16)
    assert_equal(part1("roygbv"), 11)
    assert_equal(part1("vbgyor"), 30)
    assert_equal(part1("vvvvvv"), 35)
    var result1 = part1("full.txt")
    assert_equal(result1, 3969);
    print("part 1:", result1);

    assert_equal(part2("rybryb", rearrange_to="rrbbyy"), 32);
    assert_equal(part2("vrvbvg", rearrange_to="rvvvbg"), 33);
    assert_equal(part2("groovyyoyo"), 55);
    assert_equal(part2("roygbvroygbvroygbv"), 103);
    var result2 = part2("full.txt");
    assert_equal(result2, 6463);
    print("part 2:", result2);


def main():
    try:
        main_unsafe()
        print("all good")
    except e:
        print('something went wrong', e)

