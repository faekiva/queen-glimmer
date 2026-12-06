import gleam/string
import koans/lists
import koans/style

pub fn sum_test() {
  assert lists.sum([]) == 0
  assert lists.sum([1, 2, 3, 4, 5]) == 15
}

pub fn sum_style_test() {
  let code = style.function_source(in: "lists", named: "sum")

  assert !string.contains(code, "int.") && !string.contains(code, "list.")
    as "This one is recursion practice: pattern match on [] and [first, ..rest]."
}

pub fn my_map_test() {
  assert lists.my_map([1, 2, 3], fn(x) { x * x }) == [1, 4, 9]
  assert lists.my_map([], fn(x) { x + 1 }) == []
}

pub fn my_map_style_test() {
  let code = style.function_source(in: "lists", named: "my_map")

  assert !string.contains(code, "list.")
    as "This one is recursion practice: write it without gleam/list."
}

pub fn my_filter_test() {
  assert lists.my_filter([1, 2, 3, 4], fn(x) { x > 2 }) == [3, 4]
  assert lists.my_filter([1, 2], fn(_) { False }) == []
}

pub fn my_filter_style_test() {
  let code = style.function_source(in: "lists", named: "my_filter")

  assert !string.contains(code, "list.")
    as "This one is recursion practice: write it without gleam/list."
}

pub fn my_fold_test() {
  assert lists.my_fold([1, 2, 3], 0, fn(acc, x) { acc + x }) == 6
  assert lists.my_fold([1, 2, 3], [], fn(acc, x) { [x, ..acc] }) == [3, 2, 1]
    as "a left fold visits the items first to last"
}

pub fn my_fold_style_test() {
  let code = style.function_source(in: "lists", named: "my_fold")

  assert !string.contains(code, "list.")
    as "This one is recursion practice: write it without gleam/list."
}

pub fn evens_test() {
  assert lists.evens([1, 2, 3, 4, 5, 6]) == [2, 4, 6]
  assert lists.evens([1, 3, 5]) == []
}

pub fn evens_style_test() {
  let code = style.function_source(in: "lists", named: "evens")

  assert string.contains(code, "int.is_even")
    as "Pass int.is_even straight to list.filter: a named function works wherever a function is expected."
}

pub fn sum_of_even_squares_test() {
  assert lists.sum_of_even_squares([1, 2, 3, 4]) == 20
  assert lists.sum_of_even_squares([1, 3]) == 0
  assert lists.sum_of_even_squares([]) == 0
}

pub fn sum_of_even_squares_style_test() {
  let code = style.function_source(in: "lists", named: "sum_of_even_squares")

  assert string.contains(code, "|>")
    as "Write this as a pipeline: numbers |> list.filter(...) |> ..."
  assert !string.contains(code, "case ")
    as "No `case` needed: list.filter, list.map, and int.sum do all the work."
}

pub fn longest_word_test() {
  assert lists.longest_word(["gleam", "is", "lovely"]) == Ok("lovely")
  assert lists.longest_word(["tie", "two", "a"]) == Ok("tie")
    as "the earlier word wins a tie"
  assert lists.longest_word([]) == Error(Nil)
}

pub fn longest_word_style_test() {
  let code = style.function_source(in: "lists", named: "longest_word")

  assert string.contains(code, "list.reduce")
    as "list.reduce is a fold that starts from the first element, and returns Error(Nil) for an empty list."
}

pub fn conventions_test() {
  style.check_conventions(in: "lists")
}
