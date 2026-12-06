import koans/results

pub fn divide_test() {
  assert results.divide(10, 2) == Ok(5)
  assert results.divide(7, 2) == Ok(3)
  assert results.divide(1, 0) == Error("division by zero")
}

pub fn parse_positive_test() {
  assert results.parse_positive("42") == Ok(42)
  assert results.parse_positive("nope") == Error("not an integer")
  assert results.parse_positive("0") == Error("not positive")
  assert results.parse_positive("-3") == Error("not positive")
}

pub fn validate_age_test() {
  assert results.validate_age(0) == Ok(0)
  assert results.validate_age(150) == Ok(150)
  assert results.validate_age(-1) == Error("age cannot be negative")
  assert results.validate_age(151) == Error("age is unrealistic")
}

pub fn both_test() {
  assert results.both(Ok(1), Ok("a")) == Ok(#(1, "a"))
  assert results.both(Ok(1), Error("bad")) == Error("bad")
  assert results.both(Error("first"), Ok(1)) == Error("first")
}

pub fn map_result_test() {
  assert results.map_result(Ok(2), fn(x) { x * 3 }) == Ok(6)
  assert results.map_result(Error("bad"), fn(x) { x * 3 }) == Error("bad")
}
