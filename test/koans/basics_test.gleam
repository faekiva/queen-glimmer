import koans/basics

pub fn add_test() {
  assert basics.add(2, 3) == 5
  assert basics.add(-1, 1) == 0
}

pub fn greet_test() {
  assert basics.greet("Gleam") == "Hello, Gleam!"
  assert basics.greet("world") == "Hello, world!"
}

pub fn absolute_test() {
  assert basics.absolute(-5) == 5
  assert basics.absolute(3) == 3
  assert basics.absolute(0) == 0
}

pub fn describe_number_test() {
  assert basics.describe_number(-3) == "negative"
  assert basics.describe_number(0) == "zero"
  assert basics.describe_number(7) == "positive"
}
