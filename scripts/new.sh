#!/usr/bin/env bash
# Create a solution stub and a failing test: new.sh <py|go|java|cpp> <number> <slug>
set -euo pipefail

usage="usage: just new <py|go|java|cpp> <number> <slug>, e.g. just new go 15 3sum"
[[ $# -eq 3 && $1 =~ ^(py|go|java|cpp)$ && $2 =~ ^[0-9]+$ && $3 =~ ^[a-z0-9]+([-_][a-z0-9]+)*$ ]] || {
    echo "$usage" >&2
    exit 1
}

lang=$1
url="https://leetcode.com/problems/${3//_/-}/"
name=${3//-/_}
id=$(printf 'p%04d_%s' "$((10#$2))" "$name")
root=$(cd "$(dirname "$0")/.." && pwd)

ensure_absent() {
    [[ ! -e $1 ]] || { echo "already exists: $1" >&2; exit 1; }
}

if [[ $lang == py ]]; then
    dir=$root/python/leetcode
    solution=$dir/$id.py
    test=$dir/test_$id.py
    ensure_absent "$solution"
    ensure_absent "$test"
    cat >"$solution" <<EOF
# $url
# Time: O(?), space: O(?)


class Solution:
    def solve(self, value: int) -> int:
        raise NotImplementedError
EOF
    cat >"$test" <<EOF
import pytest

from leetcode.$id import Solution


@pytest.mark.parametrize(
    ("value", "expected"),
    [
        (0, 0),
    ],
)
def test_$name(value, expected):
    assert Solution().solve(value) == expected
EOF
elif [[ $lang == java ]]; then
    package=edu.agus.leetcode.$id
    solution=$root/java/src/main/java/${package//.//}/Solution.java
    test=$root/java/src/test/java/${package//.//}/SolutionTest.java
    ensure_absent "$solution"
    ensure_absent "$test"
    mkdir -p "${solution%/*}" "${test%/*}"
    cat >"$solution" <<EOF
package $package;

// $url
// Time: O(?), space: O(?)
class Solution {
  public int solve(int value) {
    throw new UnsupportedOperationException("not implemented");
  }
}
EOF
    cat >"$test" <<EOF
package $package;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class SolutionTest {
  @Test
  void example1() {
    assertEquals(0, new Solution().solve(0));
  }
}
EOF
elif [[ $lang == cpp ]]; then
    dir=$root/cpp/leetcode/$id
    solution=$dir/$name.hpp
    test=$dir/${name}_test.cpp
    ensure_absent "$dir"
    mkdir -p "$dir"
    cat >"$solution" <<EOF
#pragma once

#include <stdexcept>

// $url
// Time: O(?), space: O(?)
class Solution {
public:
    int solve(int value) {
        throw std::logic_error("not implemented");
    }
};
EOF
    cat >"$test" <<EOF
#include "$name.hpp"

#include <gtest/gtest.h>

TEST(SolutionTest, Example1) {
    EXPECT_EQ(Solution().solve(0), 0);
}
EOF
else
    dir=$root/go/leetcode/$id
    # The prefix keeps the package name valid for slugs such as 3sum.
    package=${name//_/}
    [[ $package =~ ^[a-z] ]] || package=p$package
    solution=$dir/$name.go
    test=$dir/${name}_test.go
    ensure_absent "$dir"
    mkdir -p "$dir"
    cat >"$solution" <<EOF
package $package

// $url
// Time: O(?), space: O(?)
func solve(value int) int {
	panic("not implemented")
}
EOF
    cat >"$test" <<EOF
package $package

import (
	"reflect"
	"testing"
)

func TestSolve(t *testing.T) {
	tests := []struct {
		name  string
		value int
		want  int
	}{
		{"example 1", 0, 0},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			if got := solve(tt.value); !reflect.DeepEqual(got, tt.want) {
				t.Errorf("got %v, want %v", got, tt.want)
			}
		})
	}
}
EOF
fi

echo "$solution"
echo "$test"
