# algohol

Core algorithms and LeetCode solutions.

| Path | Contents |
| --- | --- |
| `python/algorithms`, `python/leetcode` | Python, tested with pytest |
| `go/algorithms`, `go/leetcode` | Go, tested with `go test` |
| `java` | Java, tested with JUnit; new problems go to `edu.agus.leetcode.pNNNN_name` |
| `cpp/leetcode` | C++ problems, tested with GoogleTest |
| `cpp/<topic>` | C++ programs that read stdin, tested with the cases in `cpp/io_tests` |

## Usage

Requires [uv](https://docs.astral.sh/uv/), Go 1.23+, JDK 21+, Maven, CMake, Ninja
and [just](https://just.systems/).

```sh
just setup               # install Python dependencies
just new py 15 3sum      # create a Python stub and a test
just new go 15 3sum      # same for Go; java and cpp also work
just test                # run all tests
just py -k two_sum       # run selected Python tests
just go -run TestTwoSum  # run selected Go tests
just java -Dtest=MinStackTest
just cpp -R two_sum
```

New stubs fail until implemented: replace `solve` with the LeetCode signature and fill in the cases.

In VS Code, open the repository root and install the recommended extensions.
Tests can then be run and debugged from the Testing panel.
Each Go problem has its own package so that helper names do not collide.

To test a C++ stdin program, add `cpp/io_tests/<target>/<case>.in` and `<case>.out`,
where `<target>` is its name in `cpp/CMakeLists.txt`.
