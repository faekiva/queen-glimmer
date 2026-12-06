import koans/lists

pub fn sum_test() {
  assert lists.sum([]) == 0
  assert lists.sum([1, 2, 3, 4, 5]) == 15
}

pub fn evens_test() {
  assert lists.evens([1, 2, 3, 4, 5, 6]) == [2, 4, 6]
  assert lists.evens([1, 3, 5]) == []
}

pub fn my_map_test() {
  assert lists.my_map([1, 2, 3], fn(x) { x * x }) == [1, 4, 9]
  assert lists.my_map([], fn(x) { x + 1 }) == []
}

pub fn my_filter_test() {
  assert lists.my_filter([1, 2, 3, 4], fn(x) { x > 2 }) == [3, 4]
  assert lists.my_filter([1, 2], fn(_) { False }) == []
}

pub fn my_fold_test() {
  assert lists.my_fold([1, 2, 3], 0, fn(acc, x) { acc + x }) == 6
  assert lists.my_fold([1, 2, 3], [], fn(acc, x) { [x, ..acc] }) == [3, 2, 1]
}

pub fn reverse_test() {
  assert lists.reverse([1, 2, 3]) == [3, 2, 1]
  assert lists.reverse([]) == []
}
