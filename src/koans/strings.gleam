//// Strings. gleam/string works in graphemes: one grapheme is one character
//// as a person sees it, even when Unicode stores it as several code points.

import gleam/list
import gleam/string

/// Return the uppercase initials of a name: "Ada Lovelace" becomes "A.L.".
///
/// Write a pipeline: split into words, take each word's first letter,
/// uppercase it, add ".", and join them. `string.first` returns a Result, and
/// `list.filter_map` keeps only the `Ok` values, so empty words drop out.
pub fn initials(name: String) -> String {
  todo
}

/// Return whether a string reads the same forwards and backwards, ignoring
/// letter case.
pub fn is_palindrome(text: String) -> Bool {
  todo
}

/// Reverse the order of words in a sentence, as one pipeline.
pub fn reverse_words(sentence: String) -> String {
  todo
}

/// Count the vowels in a string, ignoring letter case.
///
/// `list.count` counts the items that match a predicate. Write the predicate
/// as a private function that uses `case` with `|` patterns.
pub fn count_vowels(text: String) -> Int {
  todo
}
