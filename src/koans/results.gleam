/// Divide two integers, returning an error on division by zero.
pub fn divide(a: Int, b: Int) -> Result(Int, String) {
  todo
}

/// Parse a positive integer. Errors are "not an integer" or "not positive".
pub fn parse_positive(raw: String) -> Result(Int, String) {
  todo
}

/// Accept ages from 0 through 150, with a descriptive error otherwise.
pub fn validate_age(age: Int) -> Result(Int, String) {
  todo
}

/// Combine two results into a result containing a tuple.
pub fn both(first: Result(a, e), second: Result(b, e)) -> Result(#(a, b), e) {
  todo
}

/// Transform the success value of a result.
pub fn map_result(value: Result(a, e), f: fn(a) -> b) -> Result(b, e) {
  todo
}
