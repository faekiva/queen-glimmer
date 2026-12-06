import gleam/dict
import gleam/string
import koans/dicts
import koans/style

pub fn increment_test() {
  let counts = dict.new() |> dicts.increment("gleam")
  assert counts == dict.from_list([#("gleam", 1)])

  let counts = dicts.increment(counts, "gleam")
  assert counts == dict.from_list([#("gleam", 2)])
}

pub fn word_count_test() {
  assert dicts.word_count(["gleam", "beam", "gleam"])
    == dict.from_list([#("gleam", 2), #("beam", 1)])
  assert dicts.word_count([]) == dict.new()
}

pub fn word_count_style_test() {
  let code = style.function_source(in: "dicts", named: "word_count")

  assert string.contains(code, "list.fold")
    as "Fold over the words with list.fold, starting from dict.new()."
}

pub fn merge_counts_test() {
  let left = dict.from_list([#("gleam", 2), #("beam", 1)])
  let right = dict.from_list([#("gleam", 3), #("erlang", 4)])

  assert dicts.merge_counts(left, right)
    == dict.from_list([#("gleam", 5), #("beam", 1), #("erlang", 4)])
}

pub fn merge_counts_style_test() {
  let code = style.function_source(in: "dicts", named: "merge_counts")

  assert string.contains(code, "dict.combine")
    as "dict.combine merges two dicts and takes a function for keys in both."
}

pub fn total_test() {
  assert dicts.total(dict.from_list([#("gleam", 2), #("beam", 1)])) == 3
  assert dicts.total(dict.new()) == 0
}

pub fn total_style_test() {
  let code = style.function_source(in: "dicts", named: "total")

  assert string.contains(code, "dict.values")
    && string.contains(code, "int.sum")
    as "Take the dict's values, then sum them: dict.values(counts) |> int.sum."
}

pub fn conventions_test() {
  style.check_conventions(in: "dicts")
}
