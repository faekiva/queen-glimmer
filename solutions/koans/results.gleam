import gleam/int

pub fn divide(a: Int, b: Int) -> Result(Int, String) {
  case b {
    0 -> Error("division by zero")
    _ -> Ok(a / b)
  }
}

pub fn parse_positive(raw: String) -> Result(Int, String) {
  case int.parse(raw) {
    Error(_) -> Error("not an integer")
    Ok(n) if n <= 0 -> Error("not positive")
    Ok(n) -> Ok(n)
  }
}

pub fn validate_age(age: Int) -> Result(Int, String) {
  case age {
    _ if age < 0 -> Error("age cannot be negative")
    _ if age > 150 -> Error("age is unrealistic")
    _ -> Ok(age)
  }
}

pub fn both(first: Result(a, e), second: Result(b, e)) -> Result(#(a, b), e) {
  case first {
    Error(error) -> Error(error)
    Ok(a) ->
      case second {
        Error(error) -> Error(error)
        Ok(b) -> Ok(#(a, b))
      }
  }
}

pub fn map_result(value: Result(a, e), f: fn(a) -> b) -> Result(b, e) {
  case value {
    Ok(a) -> Ok(f(a))
    Error(error) -> Error(error)
  }
}
