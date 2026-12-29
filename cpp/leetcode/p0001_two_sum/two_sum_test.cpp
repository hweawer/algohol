#include "two_sum.hpp"

#include <gtest/gtest.h>

TEST(TwoSumTest, Examples) {
    EXPECT_EQ(Solution().twoSum({2, 7, 11, 15}, 9), (std::vector<int>{0, 1}));
    EXPECT_EQ(Solution().twoSum({3, 2, 4}, 6), (std::vector<int>{1, 2}));
    EXPECT_EQ(Solution().twoSum({3, 3}, 6), (std::vector<int>{0, 1}));
}
