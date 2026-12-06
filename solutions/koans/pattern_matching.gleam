//// More patterns: list shapes, several values at once, guards, alternatives,
//// and string prefixes.

pub fn describe_list(items: List(a)) -> String {
  case items {
    [] -> "empty"
    [_] -> "singleton"
    [_, _, ..] -> "many"
  }
}

pub fn first_or(items: List(a), default: a) -> a {
  case items {
    [] -> default
    [first, ..] -> first
  }
}

pub fn zip_with(list1: List(a), list2: List(b), f: fn(a, b) -> c) -> List(c) {
  case list1, list2 {
    [first1, ..rest1], [first2, ..rest2] -> [
      f(first1, first2),
      ..zip_with(rest1, rest2, f)
    ]
    _, _ -> []
  }
}

pub fn take(items: List(a), n: Int) -> List(a) {
  case items, n {
    _, n if n <= 0 -> []
    [], _ -> []
    [first, ..rest], n -> [first, ..take(rest, n - 1)]
  }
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

pub fn is_weekend(day: Day) -> Bool {
  case day {
    Saturday | Sunday -> True
    Monday | Tuesday | Wednesday | Thursday | Friday -> False
  }
}

pub type Command {
  Go(direction: String)
  Say(message: String)
  Unknown(input: String)
}

pub fn parse_command(input: String) -> Command {
  case input {
    "go " <> direction -> Go(direction)
    "say " <> message -> Say(message)
    _ -> Unknown(input)
  }
}
