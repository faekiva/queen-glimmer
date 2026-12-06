import gleam/string
import koans/pattern_matching.{
  Friday, Go, Monday, Saturday, Say, Sunday, Unknown, Wednesday,
}
import koans/style

pub fn describe_list_test() {
  assert pattern_matching.describe_list([]) == "empty"
  assert pattern_matching.describe_list([1]) == "singleton"
  assert pattern_matching.describe_list([1, 2]) == "many"
}

pub fn describe_list_style_test() {
  let code =
    style.function_source(in: "pattern_matching", named: "describe_list")

  assert !string.contains(code, "list.length")
    as "Match the list's shape directly: [] for empty, [_] for one item, [_, _, ..] for two or more."
}

pub fn first_or_test() {
  assert pattern_matching.first_or([], 42) == 42
  assert pattern_matching.first_or([5, 6], 42) == 5
}

pub fn zip_with_test() {
  let pair = fn(a, b) { #(a, b) }

  assert pattern_matching.zip_with([1, 2, 3], ["a", "b"], pair)
    == [#(1, "a"), #(2, "b")]
  assert pattern_matching.zip_with([], ["a"], pair) == []
}

pub fn take_test() {
  assert pattern_matching.take([1, 2, 3, 4], 2) == [1, 2]
  assert pattern_matching.take([1, 2], 0) == []
  assert pattern_matching.take([1, 2], -1) == []
  assert pattern_matching.take([1, 2], 10) == [1, 2]
}

pub fn take_style_test() {
  let code = style.function_source(in: "pattern_matching", named: "take")

  assert string.contains(code, "case items, n")
    as "Match the list and the count together: case items, n { ... }."
}

pub fn is_weekend_test() {
  assert pattern_matching.is_weekend(Saturday)
  assert pattern_matching.is_weekend(Sunday)
  assert !pattern_matching.is_weekend(Monday)
  assert !pattern_matching.is_weekend(Wednesday)
  assert !pattern_matching.is_weekend(Friday)
}

pub fn is_weekend_style_test() {
  let code = style.function_source(in: "pattern_matching", named: "is_weekend")

  assert string.contains(code, "|")
    as "Put several days in one clause with |, like Saturday | Sunday -> True."
  assert !string.contains(code, "_ ->")
    as "Name the weekdays too (Monday | Tuesday | ...) instead of using `_ ->`."
}

pub fn parse_command_test() {
  assert pattern_matching.parse_command("go north") == Go("north")
  assert pattern_matching.parse_command("say hello there") == Say("hello there")
  assert pattern_matching.parse_command("dance") == Unknown("dance")
  assert pattern_matching.parse_command("") == Unknown("")
}

pub fn parse_command_style_test() {
  let code =
    style.function_source(in: "pattern_matching", named: "parse_command")

  assert string.contains(code, "\" <> ")
    as "Match the prefix in the pattern itself: \"go \" <> direction -> Go(direction)."
}

pub fn conventions_test() {
  style.check_conventions(in: "pattern_matching")
}
