import gleam/list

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
    [], _ -> []
    _, [] -> []
    [first1, ..rest1], [first2, ..rest2] -> [
      f(first1, first2),
      ..zip_with(rest1, rest2, f)
    ]
  }
}

pub fn take(items: List(a), n: Int) -> List(a) {
  case items, n {
    _, n if n <= 0 -> []
    [], _ -> []
    [first, ..rest], _ -> [first, ..take(rest, n - 1)]
  }
}

pub fn flatten(items: List(List(a))) -> List(a) {
  list.flatten(items)
}
