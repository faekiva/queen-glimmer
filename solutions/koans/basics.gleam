pub fn add(a: Int, b: Int) -> Int {
  a + b
}

pub fn greet(name: String) -> String {
  "Hello, " <> name <> "!"
}

pub fn absolute(n: Int) -> Int {
  case n {
    _ if n < 0 -> 0 - n
    _ -> n
  }
}

pub fn describe_number(n: Int) -> String {
  case n {
    _ if n < 0 -> "negative"
    0 -> "zero"
    _ -> "positive"
  }
}
