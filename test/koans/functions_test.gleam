import gleam/list
import gleam/string
import koans/functions
import koans/style

pub fn apply_twice_test() {
  assert functions.apply_twice(fn(x) { x * 2 }, 3) == 12
  assert functions.apply_twice(fn(x) { x + 1 }, 0) == 2
}

pub fn compose_test() {
  let double = fn(x) { x * 2 }
  let increment = fn(x) { x + 1 }

  assert functions.compose(increment, double, 5) == 11
  assert functions.compose(double, increment, 5) == 12
}

pub fn flip_test() {
  let subtract = fn(a, b) { a - b }

  assert functions.flip(subtract)(3, 10) == 7
}

pub fn add_to_all_test() {
  assert functions.add_to_all([1, 2, 3], 10) == [11, 12, 13]
  assert functions.add_to_all([], 10) == []
}

pub fn add_to_all_style_test() {
  let code = style.function_source(in: "functions", named: "add_to_all")

  assert string.contains(code, "(_") || string.contains(code, "_)")
    as "Use a function capture, like int.add(_, amount), instead of writing out fn(n) { ... }."
}

pub fn apply_n_test() {
  let increment = fn(x) { x + 1 }

  assert functions.apply_n(increment, 3, 0) == 3
  assert functions.apply_n(increment, 0, 10) == 10
  assert functions.apply_n(increment, -2, 10) == 10
}

pub fn quadruple_plus_one_test() {
  assert functions.quadruple_plus_one(3) == 13
  assert functions.quadruple_plus_one(0) == 1
}

pub fn quadruple_plus_one_style_test() {
  let code = style.function_source(in: "functions", named: "quadruple_plus_one")
  let uses = list.length(string.split(code, "<- with_doubled(")) - 1

  assert uses >= 2
    as "Practise `use`: add a second `use quadrupled <- with_doubled(doubled)` line instead of doing the arithmetic yourself."
}

pub fn conventions_test() {
  style.check_conventions(in: "functions")
}
