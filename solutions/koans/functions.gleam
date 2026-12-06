//// Anonymous functions, function captures, recursion, and `use`.

import gleam/int
import gleam/list

pub fn apply_twice(f: fn(a) -> a, value: a) -> a {
  f(f(value))
}

pub fn compose(f: fn(b) -> c, g: fn(a) -> b, value: a) -> c {
  f(g(value))
}

pub fn flip(f: fn(a, b) -> c) -> fn(b, a) -> c {
  fn(b, a) { f(a, b) }
}

pub fn add_to_all(numbers: List(Int), amount: Int) -> List(Int) {
  list.map(numbers, int.add(_, amount))
}

pub fn apply_n(f: fn(a) -> a, times: Int, value: a) -> a {
  case times {
    times if times <= 0 -> value
    _ -> apply_n(f, times - 1, f(value))
  }
}

pub fn with_doubled(value: Int, next: fn(Int) -> a) -> a {
  next(value * 2)
}

pub fn quadruple_plus_one(value: Int) -> Int {
  use doubled <- with_doubled(value)
  use quadrupled <- with_doubled(doubled)
  quadrupled + 1
}
