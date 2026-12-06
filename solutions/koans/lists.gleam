//// Lists. First you build the basic tools yourself with recursion, then you
//// use the gleam/list versions, the way real Gleam code does.

import gleam/int
import gleam/list
import gleam/string

pub fn sum(numbers: List(Int)) -> Int {
  case numbers {
    [] -> 0
    [first, ..rest] -> first + sum(rest)
  }
}

pub fn my_map(items: List(a), f: fn(a) -> b) -> List(b) {
  case items {
    [] -> []
    [first, ..rest] -> [f(first), ..my_map(rest, f)]
  }
}

pub fn my_filter(items: List(a), predicate: fn(a) -> Bool) -> List(a) {
  case items {
    [] -> []
    [first, ..rest] ->
      case predicate(first) {
        True -> [first, ..my_filter(rest, predicate)]
        False -> my_filter(rest, predicate)
      }
  }
}

pub fn my_fold(items: List(a), initial: b, f: fn(b, a) -> b) -> b {
  case items {
    [] -> initial
    [first, ..rest] -> my_fold(rest, f(initial, first), f)
  }
}

pub fn evens(numbers: List(Int)) -> List(Int) {
  list.filter(numbers, int.is_even)
}

pub fn sum_of_even_squares(numbers: List(Int)) -> Int {
  numbers
  |> list.filter(int.is_even)
  |> list.map(fn(n) { n * n })
  |> int.sum
}

pub fn longest_word(words: List(String)) -> Result(String, Nil) {
  list.reduce(words, fn(longest, word) {
    case string.length(word) > string.length(longest) {
      True -> word
      False -> longest
    }
  })
}
