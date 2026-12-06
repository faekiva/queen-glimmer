import gleam/string
import koans/basics
import koans/style

pub fn add_test() {
  assert basics.add(2, 3) == 5
  assert basics.add(-1, 1) == 0
}

pub fn greet_test() {
  assert basics.greet("Gleam") == "Hello, Gleam!"
  assert basics.greet("world") == "Hello, world!"
}

pub fn describe_number_test() {
  assert basics.describe_number(-3) == "negative"
  assert basics.describe_number(0) == "zero"
  assert basics.describe_number(7) == "positive"
}

pub fn absolute_test() {
  assert basics.absolute(-5) == 5
  assert basics.absolute(3) == 3
  assert basics.absolute(0) == 0
}

pub fn absolute_style_test() {
  let code = style.function_source(in: "basics", named: "absolute")

  assert string.contains(code, "int.absolute_value")
    as "gleam/int already has this: look for absolute_value."
}

pub fn shout_test() {
  assert basics.shout("hi") == "HI!"
  assert basics.shout("gleam is fun") == "GLEAM IS FUN!"
}

pub fn order_number_test() {
  assert basics.order_number(7) == "0007"
  assert basics.order_number(1234) == "1234"
  assert basics.order_number(98_765) == "98765"
    as "pad_start pads up to a length; it never cuts a string short"
}

pub fn conventions_test() {
  style.check_conventions(in: "basics")
}
