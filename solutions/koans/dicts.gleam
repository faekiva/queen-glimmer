//// Dictionaries, and the Option type for values that may be missing.

import gleam/dict.{type Dict}
import gleam/int
import gleam/list
import gleam/option.{None, Some}

pub fn increment(counts: Dict(String, Int), word: String) -> Dict(String, Int) {
  dict.upsert(counts, word, fn(existing) {
    case existing {
      Some(count) -> count + 1
      None -> 1
    }
  })
}

pub fn word_count(words: List(String)) -> Dict(String, Int) {
  list.fold(words, dict.new(), increment)
}

pub fn merge_counts(
  left: Dict(String, Int),
  right: Dict(String, Int),
) -> Dict(String, Int) {
  dict.combine(left, right, int.add)
}

pub fn total(counts: Dict(String, Int)) -> Int {
  counts
  |> dict.values
  |> int.sum
}
