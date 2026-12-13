//// More patterns: list shapes, several values at once, guards, alternatives,
//// and string prefixes.

/// Describe a list as "empty", "singleton", or "many".
pub fn describe_list(items: List(a)) -> String {
  case items {
    [] -> "empty"
    [_] -> "singleton"
    [_, ..] -> "many"
  }
}

/// Return the first element, or `default` when the list is empty.
pub fn first_or(items: List(a), default: a) -> a {
  case items {
    [] -> default
    [first, ..] -> first
  }
}

/// Combine two lists element by element, stopping at the shorter list.
///
/// `case` can match several values at once, separated by commas. Matching both
/// lists together saves nesting one `case` inside another.
pub fn zip_with(list1: List(a), list2: List(b), f: fn(a, b) -> c) -> List(c) {
  case list1, list2 {
    [first1, ..rest1], [first2, ..rest2] ->
      todo as "combine first1 and first2, then recurse on the rests"
    _, _ -> todo as "at least one list has run out"
  }
}

/// Take the first `n` elements. A non-positive `n` returns an empty list.
///
/// Match `items` and `n` together, and use a guard for the count.
pub fn take(items: List(a), n: Int) -> List(a) {
  todo
}

pub type Day {
  Monday
  Tuesday
  Wednesday
  Thursday
  Friday
  Saturday
  Sunday
}

/// Return whether a day falls on the weekend.
///
/// One clause can match several patterns separated by `|`. Name the weekdays
/// too, rather than writing `_ ->`, so the compiler checks this function if
/// the type ever changes.
pub fn is_weekend(day: Day) -> Bool {
  todo
}

pub type Command {
  Go(direction: String)
  Say(message: String)
  Unknown(input: String)
}

/// Parse "go north" into `Go("north")` and "say hello there" into
/// `Say("hello there")`. Anything else is `Unknown`, holding the whole input.
///
/// A string pattern can match a fixed prefix and bind the rest:
/// `"go " <> direction -> ...`.
pub fn parse_command(input: String) -> Command {
  todo
}
