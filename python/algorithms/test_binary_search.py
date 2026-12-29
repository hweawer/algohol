import pytest

from algorithms.binary_search import binary_search


@pytest.mark.parametrize(
    ("nums", "target", "expected"),
    [
        ([], 1, -1),
        ([1], 1, 0),
        ([1, 3, 5, 7], 1, 0),
        ([1, 3, 5, 7], 7, 3),
        ([1, 3, 5, 7], 4, -1),
    ],
)
def test_binary_search(nums, target, expected):
    assert binary_search(nums, target) == expected
