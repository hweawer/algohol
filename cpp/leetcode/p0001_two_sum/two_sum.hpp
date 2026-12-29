#pragma once

#include <unordered_map>
#include <vector>

// https://leetcode.com/problems/two-sum/
// Time: O(n), space: O(n)
class Solution {
public:
    std::vector<int> twoSum(const std::vector<int> &nums, int target) {
        std::unordered_map<int, int> seen;
        for (int i = 0; i < static_cast<int>(nums.size()); ++i) {
            if (auto it = seen.find(target - nums[i]); it != seen.end()) {
                return {it->second, i};
            }
            seen[nums[i]] = i;
        }
        return {};
    }
};
