Top :: struct {
    n: int;
    c: int;
}

main :: () {
    args := get_command_line_arguments();
    src, _ := read_entire_file(args[1]);
    c: [1000] int;

    i := 0;
    while i < src.count {
        while i < src.count && (src.data[i] == #char "\n" || src.data[i] == #char "\r" || src.data[i] == #char " " || src.data[i] == #char "\t") {
            i += 1;
        }
        if i + 2 >= src.count break;
        num := 0;
        while i < src.count && src.data[i] >= #char "0" && src.data[i] <= #char "9" {
            num = num * 10 + (src.data[i] - #char "0");
            i += 1;
        }

        if num >= 0 && num < 1000 {
            c[num] += 1;
        }
    }

    part1(c);
    part2(c);
}

part2 :: (c: [] int) {
    top: [3] Top;
    top[0] = Top.{0, 999};
    top[1] = Top.{0, 999};
    top[2] = Top.{0, 999};

    for n : 1..999 {
        count := c[n];
        if count == 0 continue;
        if count <= top[0].c {
            top[2] = top[1];
            top[1] = top[0];
            top[0] = Top.{n, count};
        } else if count <= top[1].c {
            top[2] = top[1];
            top[1] = Top.{n, count};
        } else if count <= top[2].c {
            top[2] = Top.{n, count};
        }
    }

    print("%\n%\n%\n%\n", top[0], top[1], top[2], top[0].n * top[1].n * top[2].n);
}

part1 :: (c: [] int) {
    top: [3] Top;
    for n : 0..999 {
        count := c[n];
        if count >= top[0].c {
            top[2] = top[1];
            top[1] = top[0];
            top[0] = Top.{n, count};
        } else if count >= top[1].c {
            top[2] = top[1];
            top[1] = Top.{n, count};
        } else if count >= top[2].c {
            top[2] = Top.{n, count};
        }
    }

    print("%\n%\n%\n%\n", top[0], top[1], top[2], top[0].n * top[1].n * top[2].n);
}

#import "Basic";
#import "File";
