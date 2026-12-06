import gleam/string
import koans/strings
import koans/style

pub fn initials_test() {
  assert strings.initials("Ada Lovelace") == "A.L."
  assert strings.initials("Grace Brewster Murray Hopper") == "G.B.M.H."
  assert strings.initials("ada  lovelace") == "A.L."
    as "extra spaces make empty words; string.first fails on those, so list.filter_map skips them"
  assert strings.initials("") == ""
}

pub fn initials_style_test() {
  let code = style.function_source(in: "strings", named: "initials")

  assert string.contains(code, "|>")
    as "Write this as a pipeline: name |> string.split(\" \") |> ..."
  assert string.contains(code, "list.filter_map")
    as "list.filter_map with string.first takes first letters and skips empty words in one step."
}

pub fn is_palindrome_test() {
  assert strings.is_palindrome("Racecar")
  assert strings.is_palindrome("")
  assert !strings.is_palindrome("hello")
}

pub fn reverse_words_test() {
  assert strings.reverse_words("the quick brown fox") == "fox brown quick the"
  assert strings.reverse_words("gleam") == "gleam"
}

pub fn reverse_words_style_test() {
  let code = style.function_source(in: "strings", named: "reverse_words")

  assert string.contains(code, "|>")
    as "Write this as a pipeline: split, reverse, join."
}

pub fn count_vowels_test() {
  assert strings.count_vowels("Hello World") == 3
  assert strings.count_vowels("AEIOU") == 5
  assert strings.count_vowels("rhythm") == 0
  assert strings.count_vowels("") == 0
}

pub fn count_vowels_style_test() {
  let code = style.function_source(in: "strings", named: "count_vowels")

  assert string.contains(code, "list.count")
    as "list.count counts the items that match a predicate: no fold or recursion needed."
}

pub fn conventions_test() {
  style.check_conventions(in: "strings")
}
