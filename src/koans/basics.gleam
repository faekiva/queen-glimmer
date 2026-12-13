//// Values, functions, strings, `case`, and calling the standard library.

import gleam/int
import gleam/string

/// Return the sum of two integers.
pub fn add(a: Int, b: Int) -> Int {
  a + b
}

/// Build a greeting like "Hello, Gleam!". Strings join with `<>`.
pub fn greet(name: String) -> String {
  "Hello, " <> name <> "!"
}

/// Classify an integer as "negative", "zero", or "positive".
///
/// `case` matches literal values, and a guard adds a condition to a pattern:
/// `n if n < 0 -> ...`.
pub fn describe_number(n: Int) -> String {
  case n {
    n if n < 0 -> "negative"
    n if n > 0 -> "positive"
    _ -> "zero"
  }
}

/// Return the absolute value of an integer.
///
/// The standard library already does this. Find it in `gleam/int`
/// (https://hexdocs.pm/gleam_stdlib/gleam/int.html) and call it through the
/// module, as `int.something(n)`. Gleam code imports modules, not functions.
pub fn absolute(n: Int) -> Int {
  todo
}

/// Uppercase a message and add "!" to the end: "hi" becomes "HI!".
///
/// `|>` passes the value on its left as the first argument of the call on its
/// right, so a pipeline reads top to bottom, one step per line.
pub fn shout(message: String) -> String {
  message
  |> string.uppercase
  |> todo as "pipe into a gleam/string function that adds \"!\" to the end"
}

/// Zero-pad an order number to four digits: 7 becomes "0007".
///
/// Arguments can have labels, like `to:` and `with:` here. Labels say what
/// each argument means at the call site.
pub fn order_number(id: Int) -> String {
  id
  |> int.to_string
  |> string.pad_start(to: todo, with: todo)
}
