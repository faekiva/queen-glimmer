import koans/pattern_matching

pub fn describe_list_test() {
  assert pattern_matching.describe_list([]) == "empty"
  assert pattern_matching.describe_list([1]) == "singleton"
  assert pattern_matching.describe_list([1, 2]) == "many"
}

pub fn first_or_test() {
  assert pattern_matching.first_or([], 42) == 42
  assert pattern_matching.first_or([5, 6], 42) == 5
}

pub fn zip_with_test() {
  let pair = fn(a, b) { #(a, b) }

  assert pattern_matching.zip_with([1, 2, 3], ["a", "b"], pair)
    == [#(1, "a"), #(2, "b")]
  assert pattern_matching.zip_with([], ["a"], pair) == []
}

pub fn take_test() {
  assert pattern_matching.take([1, 2, 3, 4], 2) == [1, 2]
  assert pattern_matching.take([1, 2], 0) == []
  assert pattern_matching.take([1, 2], -1) == []
  assert pattern_matching.take([1, 2], 10) == [1, 2]
}

pub fn flatten_test() {
  assert pattern_matching.flatten([[1, 2], [3], [], [4, 5]]) == [1, 2, 3, 4, 5]
  assert pattern_matching.flatten([]) == []
}
