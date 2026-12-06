import gleam/dict
import koans/dicts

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

pub fn merge_counts_test() {
  let left = dict.from_list([#("gleam", 2), #("beam", 1)])
  let right = dict.from_list([#("gleam", 3), #("erlang", 4)])

  assert dicts.merge_counts(left, right)
    == dict.from_list([#("gleam", 5), #("beam", 1), #("erlang", 4)])
}

pub fn total_test() {
  assert dicts.total(dict.from_list([#("gleam", 2), #("beam", 1)])) == 3
  assert dicts.total(dict.new()) == 0
}
