/// Apply a function to a value twice.
pub fn apply_twice(f: fn(a) -> a, value: a) -> a {
  todo
}

/// Apply `g` to `value`, then apply `f` to that result.
pub fn compose(f: fn(b) -> c, g: fn(a) -> b, value: a) -> c {
  todo
}

/// Return a function with the arguments of `f` swapped.
pub fn flip(f: fn(a, b) -> c) -> fn(b, a) -> c {
  todo
}

/// Apply `f` to `value` `times` times. Zero or fewer returns `value`.
pub fn apply_n(f: fn(a) -> a, times: Int, value: a) -> a {
  todo
}
