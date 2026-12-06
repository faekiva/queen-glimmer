import gleam/dict.{type Dict}

/// Increment the count for `word`, starting from one when it is absent.
pub fn increment(counts: Dict(String, Int), word: String) -> Dict(String, Int) {
  todo
}

/// Count how many times each word occurs.
pub fn word_count(words: List(String)) -> Dict(String, Int) {
  todo
}

/// Merge two count dictionaries, adding counts for shared keys.
pub fn merge_counts(
  left: Dict(String, Int),
  right: Dict(String, Int),
) -> Dict(String, Int) {
  todo
}

/// Sum every count in the dictionary.
pub fn total(counts: Dict(String, Int)) -> Int {
  todo
}
