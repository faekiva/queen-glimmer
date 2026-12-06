//// Strings. gleam/string works in graphemes: one grapheme is one character
//// as a person sees it, even when Unicode stores it as several code points.

import gleam/list
import gleam/string

pub fn initials(name: String) -> String {
  name
  |> string.split(" ")
  |> list.filter_map(string.first)
  |> list.map(fn(letter) { string.uppercase(letter) <> "." })
  |> string.concat
}

pub fn is_palindrome(text: String) -> Bool {
  let text = string.lowercase(text)
  text == string.reverse(text)
}

pub fn reverse_words(sentence: String) -> String {
  sentence
  |> string.split(" ")
  |> list.reverse
  |> string.join(" ")
}

pub fn count_vowels(text: String) -> Int {
  text
  |> string.lowercase
  |> string.to_graphemes
  |> list.count(is_vowel)
}

fn is_vowel(grapheme: String) -> Bool {
  case grapheme {
    "a" | "e" | "i" | "o" | "u" -> True
    _ -> False
  }
}
