//// Dictionaries, and the Option type for values that may be missing.

import gleam/dict.{type Dict}
import gleam/int
import gleam/list
import gleam/option.{None, Some}

/// Increment the count for `word`, starting from one when it's missing.
///
/// `dict.upsert` updates a key whether or not it's already there. The function
/// you give it receives an `Option(Int)`: `Some(count)` when the key exists,
/// `None` when it doesn't. Option is for values that may be missing. For
/// operations that can fail, Gleam uses Result.
pub fn increment(counts: Dict(String, Int), word: String) -> Dict(String, Int) {
  dict.upsert(counts, word, fn(existing) {
    case existing {
      Some(val) -> val + 1
      None -> 1
    }
  })
}

/// Count how many times each word occurs. Fold over the words with
/// `increment`.
pub fn word_count(words: List(String)) -> Dict(String, Int) {
  words
  |> list.fold(from: dict.new(), with: increment)
}

/// Merge two count dictionaries, adding the counts for shared keys.
///
/// gleam/dict can merge two dicts, calling a function you supply for keys in
/// both. Named functions like `int.add` can be passed in directly.
pub fn merge_counts(
  left: Dict(String, Int),
  right: Dict(String, Int),
) -> Dict(String, Int) {
  dict.combine(left, right, int.add)
}

/// Sum every count in the dictionary. Two pipeline steps are enough.
pub fn total(counts: Dict(String, Int)) -> Int {
  dict.fold(counts, from: 0, with: fn(acc, _, value) { acc + value })
}
