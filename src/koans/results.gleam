//// Results. Gleam has no exceptions: a function that can fail returns
//// `Ok(value)` or `Error(reason)`, and the caller decides what to do.

import gleam/int
import gleam/list
import gleam/result

/// Divide two integers, failing on division by zero.
///
/// There's nothing more to say about a division by zero, so the error is
/// `Nil`. The stdlib does the same: see `int.divide`.
pub fn divide(a: Int, b: Int) -> Result(Int, Nil) {
  todo
}

/// Transform the success value of a result and leave errors alone.
///
/// You're writing your own `result.map` here. From here on, use the real one.
pub fn map_result(value: Result(a, e), f: fn(a) -> b) -> Result(b, e) {
  todo
}

/// An error is a custom type that says what went wrong and holds the details,
/// so callers can match on it or build a helpful message.
pub type ParseError {
  NotAnInteger(input: String)
  NotPositive(value: Int)
}

/// Parse a positive integer.
///
/// `result.try` continues with the value when a result is `Ok`, and returns
/// the error straight away otherwise. With `use`, the steps read top to
/// bottom, with no `case` nested inside another.
pub fn parse_positive(raw: String) -> Result(Int, ParseError) {
  use number <- result.try(
    int.parse(raw)
    |> result.replace_error(
      todo as "which ParseError? int.parse's own error is just Nil",
    ),
  )
  todo as "return the number, or the right error if it isn't positive"
}

/// Combine two results into one result holding a tuple. The first error wins.
pub fn both(first: Result(a, e), second: Result(b, e)) -> Result(#(a, b), e) {
  use a <- result.try(first)
  todo as "the same move for `second`, then wrap both values"
}

pub type AgeError {
  AgeIsNegative(age: Int)
  AgeIsUnrealistic(age: Int)
}

/// Accept ages from 0 through 150.
pub fn validate_age(age: Int) -> Result(Int, AgeError) {
  todo
}

/// An error at a higher level can hold the lower-level error that caused it.
pub type AgeInputError {
  AgeIsNotANumber(input: String)
  AgeIsInvalid(reason: AgeError)
}

/// Parse and validate an age that a user typed in.
///
/// Chain the steps with `use` and `result.try`. `result.map_error` converts
/// one error type into another. A constructor such as `AgeIsInvalid` is a
/// function, so you can pass it in by name.
pub fn parse_age(raw: String) -> Result(Int, AgeInputError) {
  todo
}

/// Parse every string as a positive integer, stopping at the first error.
///
/// gleam/list functions whose names start with `try_` stop at the first
/// `Error`.
pub fn parse_all(raws: List(String)) -> Result(List(Int), ParseError) {
  todo
}
