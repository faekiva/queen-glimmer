//// Anonymous functions, function captures, recursion, and `use`.

import gleam/dict
import gleam/int
import gleam/list

/// Apply a function to a value twice.
pub fn apply_twice(f: fn(a) -> a, value: a) -> a {
  value
  |> f
  |> f
}

/// Apply `g` to `value`, then apply `f` to that result.
pub fn compose(f: fn(b) -> c, g: fn(a) -> b, value: a) -> c {
  value
  |> g
  |> f
}

/// Return a function with the arguments of `f` swapped.
///
/// Anonymous functions are written `fn(a, b) { ... }`.
pub fn flip(f: fn(a, b) -> c) -> fn(b, a) -> c {
  fn(a, b) { f(b, a) }
}

/// Add `amount` to every number.
///
/// A function capture fills in some arguments and leaves a `_` hole:
/// `int.add(_, amount)` is short for `fn(n) { int.add(n, amount) }`.
pub fn add_to_all(numbers: List(Int), amount: Int) -> List(Int) {
  list.map(numbers, int.add(_, amount))
}

/// Apply `f` to `value` `times` times. Zero or fewer returns `value`.
///
/// Gleam has no loops: recursion does that job. When the recursive call is the
/// last thing a function does, it runs in constant memory, however many times
/// it repeats.
pub fn apply_n(f: fn(a) -> a, times: Int, value: a) -> a {
  case times {
    times if times > 0 -> apply_n(f, times - 1, f(value))
    _ -> value
  }
}

/// Double `value` and pass the result to `next`. This one is done for you.
pub fn with_doubled(value: Int, next: fn(Int) -> a) -> a {
  next(value * 2)
}

/// Double a number twice, then add one: 3 becomes 13.
///
/// `use x <- f(arguments)` passes the rest of the block to `f` as a callback,
/// with `x` as the callback's argument. These two do the same thing:
///
/// ```gleam
/// with_doubled(value, fn(doubled) { doubled + 1 })
/// ```
///
/// ```gleam
/// use doubled <- with_doubled(value)
/// doubled + 1
/// ```
///
/// `use` keeps callback-heavy code flat. You'll lean on it in the results
/// koans.
pub fn quadruple_plus_one(value: Int) -> Int {
  use doubled <- with_doubled(value)
  use doubled <- with_doubled(doubled)
  doubled + 1
}
