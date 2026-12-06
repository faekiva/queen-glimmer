//// Lists. First you build the basic tools yourself with recursion, then you
//// use the gleam/list versions, the way real Gleam code does.

import gleam/int
import gleam/list

// Part 1: recursion practice. Real code uses the stdlib for all of these.

/// Sum a list of integers with recursion. (Real code: `int.sum`.)
pub fn sum(numbers: List(Int)) -> Int {
  todo
}

/// Implement map with recursion. (Real code: `list.map`.)
pub fn my_map(items: List(a), f: fn(a) -> b) -> List(b) {
  todo
}

/// Implement filter with recursion. (Real code: `list.filter`.)
pub fn my_filter(items: List(a), predicate: fn(a) -> Bool) -> List(a) {
  todo
}

/// Implement a left fold with recursion. (Real code: `list.fold`.)
///
/// Make the recursive call the last thing the function does, and carry the
/// running result along in `initial`. This is how Gleam writes loops.
pub fn my_fold(items: List(a), initial: b, f: fn(b, a) -> b) -> b {
  todo
}

// Part 2: real code. Gleam programmers reach for gleam/list
// (https://hexdocs.pm/gleam_stdlib/gleam/list.html) rather than writing the
// recursion out by hand.

/// Keep only the even integers.
pub fn evens(numbers: List(Int)) -> List(Int) {
  list.filter(numbers, todo as "gleam/int has a function for this")
}

/// Square the even numbers and add the squares up: [1, 2, 3, 4] gives
/// 4 + 16 = 20.
///
/// Write it as one pipeline, one step per line, with no `case` and no
/// recursion.
pub fn sum_of_even_squares(numbers: List(Int)) -> Int {
  todo
}

/// Return the longest word, or `Error(Nil)` for an empty list. When two words
/// are equally long, the earlier one wins.
///
/// gleam/list has a fold that starts from the first element instead of an
/// initial value. Because the list might be empty, it returns a Result.
pub fn longest_word(words: List(String)) -> Result(String, Nil) {
  todo
}
