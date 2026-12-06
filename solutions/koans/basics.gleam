//// Values, functions, strings, `case`, and calling the standard library.

import gleam/int
import gleam/string

pub fn add(a: Int, b: Int) -> Int {
  a + b
}

pub fn greet(name: String) -> String {
  "Hello, " <> name <> "!"
}

pub fn describe_number(n: Int) -> String {
  case n {
    0 -> "zero"
    n if n < 0 -> "negative"
    _ -> "positive"
  }
}

pub fn absolute(n: Int) -> Int {
  int.absolute_value(n)
}

pub fn shout(message: String) -> String {
  message
  |> string.uppercase
  |> string.append("!")
}

pub fn order_number(id: Int) -> String {
  id
  |> int.to_string
  |> string.pad_start(to: 4, with: "0")
}
