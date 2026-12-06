import gleam/list
import gleam/string

pub fn initials(name: String) -> String {
  let letters =
    string.split(name, " ")
    |> list.filter(fn(part) { part != "" })
    |> list.map(fn(part) {
      case string.to_graphemes(part) {
        [first, ..] -> string.uppercase(first)
        [] -> ""
      }
    })

  case letters {
    [] -> ""
    _ -> string.join(letters, ".") <> "."
  }
}

pub fn is_palindrome(text: String) -> Bool {
  let normalized = string.lowercase(text)

  normalized == string.reverse(normalized)
}

pub fn reverse_words(sentence: String) -> String {
  string.split(sentence, " ")
  |> list.reverse
  |> string.join(" ")
}

pub fn count_vowels(text: String) -> Int {
  let vowels = ["a", "e", "i", "o", "u"]

  text
  |> string.lowercase
  |> string.to_graphemes
  |> list.fold(0, fn(count, grapheme) {
    case list.contains(vowels, grapheme) {
      True -> count + 1
      False -> count
    }
  })
}
