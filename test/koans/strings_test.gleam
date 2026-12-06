import koans/strings

pub fn initials_test() {
  assert strings.initials("Ada Lovelace") == "A.L."
  assert strings.initials("Grace Brewster Murray Hopper") == "G.B.M.H."
  assert strings.initials("") == ""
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

pub fn count_vowels_test() {
  assert strings.count_vowels("Hello World") == 3
  assert strings.count_vowels("rhythm") == 0
  assert strings.count_vowels("") == 0
}
