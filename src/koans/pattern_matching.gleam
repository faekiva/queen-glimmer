/// Describe a list as "empty", "singleton", or "many".
pub fn describe_list(items: List(a)) -> String {
  todo
}

/// Return the first element, or `default` when the list is empty.
pub fn first_or(items: List(a), default: a) -> a {
  todo
}

/// Combine two lists element by element, stopping at the shorter list.
pub fn zip_with(list1: List(a), list2: List(b), f: fn(a, b) -> c) -> List(c) {
  todo
}

/// Take the first `n` elements. A non-positive `n` returns an empty list.
pub fn take(items: List(a), n: Int) -> List(a) {
  todo
}

/// Flatten a list of lists.
pub fn flatten(items: List(List(a))) -> List(a) {
  todo
}
