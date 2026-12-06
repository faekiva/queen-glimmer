import gleam/string
import koans/results.{
  AgeIsInvalid, AgeIsNegative, AgeIsNotANumber, AgeIsUnrealistic, NotAnInteger,
  NotPositive,
}
import koans/style

pub fn divide_test() {
  assert results.divide(10, 2) == Ok(5)
  assert results.divide(7, 2) == Ok(3)
  assert results.divide(1, 0) == Error(Nil)
}

pub fn map_result_test() {
  assert results.map_result(Ok(2), fn(x) { x * 3 }) == Ok(6)
  assert results.map_result(Error("bad"), fn(x) { x * 3 }) == Error("bad")
}

pub fn map_result_style_test() {
  let code = style.function_source(in: "results", named: "map_result")

  assert !string.contains(code, "result.")
    as "This one is practice: pattern match on Ok and Error yourself."
}

pub fn parse_positive_test() {
  assert results.parse_positive("42") == Ok(42)
  assert results.parse_positive("nope") == Error(NotAnInteger("nope"))
  assert results.parse_positive("0") == Error(NotPositive(0))
  assert results.parse_positive("-3") == Error(NotPositive(-3))
}

pub fn both_test() {
  assert results.both(Ok(1), Ok("a")) == Ok(#(1, "a"))
  assert results.both(Ok(1), Error("bad")) == Error("bad")
  assert results.both(Error("first"), Ok(1)) == Error("first")
  assert results.both(Error("first"), Error("second")) == Error("first")
    as "the first error wins"
}

pub fn both_style_test() {
  let code = style.function_source(in: "results", named: "both")

  assert !string.contains(code, "case ")
    as "No `case` needed: a second `use b <- result.try(second)` does it."
}

pub fn validate_age_test() {
  assert results.validate_age(0) == Ok(0)
  assert results.validate_age(150) == Ok(150)
  assert results.validate_age(-1) == Error(AgeIsNegative(-1))
  assert results.validate_age(151) == Error(AgeIsUnrealistic(151))
}

pub fn parse_age_test() {
  assert results.parse_age("42") == Ok(42)
  assert results.parse_age("0") == Ok(0)
  assert results.parse_age("forty") == Error(AgeIsNotANumber("forty"))
  assert results.parse_age("200") == Error(AgeIsInvalid(AgeIsUnrealistic(200)))
  assert results.parse_age("-5") == Error(AgeIsInvalid(AgeIsNegative(-5)))
}

pub fn parse_age_style_test() {
  let code = style.function_source(in: "results", named: "parse_age")

  assert string.contains(code, "result.try")
    as "Chain the steps: use age <- result.try(...)."
  assert string.contains(code, "result.map_error")
    as "Wrap validate_age's error with result.map_error(AgeIsInvalid)."
  assert !string.contains(code, "case ")
    as "No `case` needed: result.try, result.replace_error, and result.map_error cover it."
}

pub fn parse_all_test() {
  assert results.parse_all(["1", "2", "3"]) == Ok([1, 2, 3])
  assert results.parse_all([]) == Ok([])
  assert results.parse_all(["1", "x", "0"]) == Error(NotAnInteger("x"))
    as "stop at the first error"
}

pub fn parse_all_style_test() {
  let code = style.function_source(in: "results", named: "parse_all")

  assert string.contains(code, "list.try_map")
    as "list.try_map runs a fallible function on each item and stops at the first Error."
}

pub fn conventions_test() {
  style.check_conventions(in: "results")
}
