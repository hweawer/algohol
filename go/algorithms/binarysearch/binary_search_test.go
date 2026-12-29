package binarysearch

import "testing"

func TestBinarySearch(t *testing.T) {
	tests := []struct {
		name   string
		nums   []int
		target int
		want   int
	}{
		{"empty", nil, 1, -1},
		{"single", []int{1}, 1, 0},
		{"first", []int{1, 3, 5, 7}, 1, 0},
		{"last", []int{1, 3, 5, 7}, 7, 3},
		{"absent", []int{1, 3, 5, 7}, 4, -1},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			if got := BinarySearch(tt.nums, tt.target); got != tt.want {
				t.Errorf("got %v, want %v", got, tt.want)
			}
		})
	}
}
