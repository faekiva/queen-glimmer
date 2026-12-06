//// Results. Gleam has no exceptions: a function that can fail returns
//// `Ok(value)` or `Error(reason)`, and the caller decides what to do.

import gleam/int
import gleam/list
import gleam/result

pub fn divide(a: Int, b: Int) -> Result(Int, Nil) {
  case b {
    0 -> Error(Nil)
    _ -> Ok(a / b)
  }
}

pub fn map_result(value: Result(a, e), f: fn(a) -> b) -> Result(b, e) {
  case value {
    Ok(a) -> Ok(f(a))
    Error(error) -> Error(error)
  }
}

pub type ParseError {
  NotAnInteger(input: String)
  NotPositive(value: Int)
}

pub fn parse_positive(raw: String) -> Result(Int, ParseError) {
  use number <- result.try(
    int.parse(raw)
    |> result.replace_error(NotAnInteger(raw)),
  )
  case number > 0 {
    True -> Ok(number)
    False -> Error(NotPositive(number))
  }
}

pub fn both(first: Result(a, e), second: Result(b, e)) -> Result(#(a, b), e) {
  use a <- result.try(first)
  use b <- result.try(second)
  Ok(#(a, b))
}

pub type AgeError {
  AgeIsNegative(age: Int)
  AgeIsUnrealistic(age: Int)
}

pub fn validate_age(age: Int) -> Result(Int, AgeError) {
  case age {
    age if age < 0 -> Error(AgeIsNegative(age))
    age if age > 150 -> Error(AgeIsUnrealistic(age))
    age -> Ok(age)
  }
}

pub type AgeInputError {
  AgeIsNotANumber(input: String)
  AgeIsInvalid(reason: AgeError)
}

pub fn parse_age(raw: String) -> Result(Int, AgeInputError) {
  use age <- result.try(
    int.parse(raw)
    |> result.replace_error(AgeIsNotANumber(raw)),
  )
  validate_age(age)
  |> result.map_error(AgeIsInvalid)
}

pub fn parse_all(raws: List(String)) -> Result(List(Int), ParseError) {
  list.try_map(raws, parse_positive)
}
