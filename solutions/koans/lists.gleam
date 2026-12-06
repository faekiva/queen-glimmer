import gleam/list

pub fn sum(numbers: List(Int)) -> Int {
  case numbers {
    [] -> 0
    [first, ..rest] -> first + sum(rest)
  }
}

pub fn evens(numbers: List(Int)) -> List(Int) {
  list.filter(numbers, fn(n) { n % 2 == 0 })
}

pub fn my_map(items: List(a), f: fn(a) -> b) -> List(b) {
  case items {
    [] -> []
    [first, ..rest] -> [f(first), ..my_map(rest, f)]
  }
}

pub fn my_filter(items: List(a), predicate: fn(a) -> Bool) -> List(a) {
  case items {
    [] -> []
    [first, ..rest] ->
      case predicate(first) {
        True -> [first, ..my_filter(rest, predicate)]
        False -> my_filter(rest, predicate)
      }
  }
}

pub fn my_fold(items: List(a), initial: b, f: fn(b, a) -> b) -> b {
  case items {
    [] -> initial
    [first, ..rest] -> my_fold(rest, f(initial, first), f)
  }
}

pub fn reverse(items: List(a)) -> List(a) {
  my_fold(items, [], fn(acc, item) { [item, ..acc] })
}
