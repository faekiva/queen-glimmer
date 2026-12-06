import gleam/dict.{type Dict}
import gleam/list

pub fn increment(counts: Dict(String, Int), word: String) -> Dict(String, Int) {
  let count = case dict.get(counts, word) {
    Ok(n) -> n
    Error(_) -> 0
  }

  dict.insert(counts, word, count + 1)
}

pub fn word_count(words: List(String)) -> Dict(String, Int) {
  list.fold(words, dict.new(), fn(counts, word) { increment(counts, word) })
}

pub fn merge_counts(
  left: Dict(String, Int),
  right: Dict(String, Int),
) -> Dict(String, Int) {
  dict.fold(right, left, fn(counts, word, count) {
    let existing = case dict.get(counts, word) {
      Ok(n) -> n
      Error(_) -> 0
    }

    dict.insert(counts, word, existing + count)
  })
}

pub fn total(counts: Dict(String, Int)) -> Int {
  dict.fold(counts, 0, fn(sum, _word, count) { sum + count })
}
