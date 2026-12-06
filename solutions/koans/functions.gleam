pub fn apply_twice(f: fn(a) -> a, value: a) -> a {
  f(f(value))
}

pub fn compose(f: fn(b) -> c, g: fn(a) -> b, value: a) -> c {
  f(g(value))
}

pub fn flip(f: fn(a, b) -> c) -> fn(b, a) -> c {
  fn(b, a) { f(a, b) }
}

pub fn apply_n(f: fn(a) -> a, times: Int, value: a) -> a {
  case times {
    _ if times <= 0 -> value
    _ -> apply_n(f, times - 1, f(value))
  }
}
