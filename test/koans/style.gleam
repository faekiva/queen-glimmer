//// Style checks. These read your koan source code and fail when it passes
//// its tests in a way Gleam programmers wouldn't usually write it. The
//// failure message says what to reach for instead.
////
//// The checks read text, so they expect formatted code. `bin/koan` runs
//// `gleam format` before the tests.

import gleam/list
import gleam/result
import gleam/string
import simplifile

/// The code of one top-level function in `src/koans/<module>.gleam`, without
/// comment lines. Returns "" when there is no function with that name.
pub fn function_source(in module: String, named name: String) -> String {
  code_lines(module)
  |> list.drop_while(fn(line) { !defines(line, name) })
  |> list.take_while(fn(line) { line != "}" })
  |> string.join("\n")
}

/// All the code in `src/koans/<module>.gleam`, without comment lines.
pub fn module_source(in module: String) -> String {
  code_lines(module)
  |> string.join("\n")
}

/// Fail if the module breaks a convention that applies to all Gleam code.
pub fn check_conventions(in module: String) -> Nil {
  let lines = code_lines(module)

  assert unqualified_function_imports(lines) == []
    as "Call functions through their module, as list.map(...) rather than map(...). Types and constructors may be imported unqualified, functions and constants may not."

  assert unannotated_functions(lines) == []
    as "Annotate every function's arguments and return type, including private helpers: fn helper(count: Int) -> Int"

  assert !list.any(lines, string.contains(_, "let assert"))
    as "Don't use let assert here: it crashes the program on bad input. Handle every case with `case`, or return a Result."

  assert !list.any(lines, string.contains(_, "panic"))
    as "Don't panic here: return a Result so the caller decides what to do about the error."
}

fn code_lines(module: String) -> List(String) {
  let path = "src/koans/" <> module <> ".gleam"
  let source = case simplifile.read(path) {
    Ok(source) -> source
    Error(error) ->
      panic as {
        "could not read " <> path <> ": " <> simplifile.describe_error(error)
      }
  }

  source
  |> string.split("\n")
  |> list.filter(fn(line) { !string.starts_with(string.trim_start(line), "//") })
}

fn defines(line: String, name: String) -> Bool {
  string.starts_with(line, "pub fn " <> name <> "(")
  || string.starts_with(line, "fn " <> name <> "(")
}

/// Names imported like `import gleam/list.{map}`.
fn unqualified_function_imports(lines: List(String)) -> List(String) {
  lines
  |> list.filter(string.starts_with(_, "import "))
  |> list.filter_map(fn(line) {
    use #(_, imported) <- result.try(string.split_once(line, ".{"))
    use #(imported, _) <- result.map(string.split_once(imported, "}"))
    string.split(imported, ",")
  })
  |> list.flatten
  |> list.map(string.trim)
  |> list.filter(fn(name) {
    case string.first(name) {
      Ok(first) ->
        !string.starts_with(name, "type ") && first == string.lowercase(first)
      Error(Nil) -> False
    }
  })
}

/// Names of top-level functions missing an argument or return annotation.
fn unannotated_functions(lines: List(String)) -> List(String) {
  signatures(lines, [])
  |> list.filter(fn(signature) { !is_annotated(signature) })
}

/// Each top-level function signature, joined onto one line.
fn signatures(lines: List(String), found: List(String)) -> List(String) {
  case lines {
    [] -> list.reverse(found)
    [line, ..rest] ->
      case
        string.starts_with(line, "pub fn ") || string.starts_with(line, "fn ")
      {
        False -> signatures(rest, found)
        True -> {
          let #(signature_lines, rest) = take_signature([line, ..rest], [])
          let signature =
            signature_lines
            |> list.map(string.trim)
            |> string.join(" ")
          signatures(rest, [signature, ..found])
        }
      }
  }
}

/// Split off the lines of a signature, up to and including the one that ends
/// with the function body's opening `{`.
fn take_signature(
  lines: List(String),
  taken: List(String),
) -> #(List(String), List(String)) {
  case lines {
    [] -> #(list.reverse(taken), [])
    [line, ..rest] ->
      case string.ends_with(string.trim_end(line), "{") {
        True -> #(list.reverse([line, ..taken]), rest)
        False -> take_signature(rest, [line, ..taken])
      }
  }
}

fn is_annotated(signature: String) -> Bool {
  let #(parameters, after_parameters) = split_parameters(signature)
  let arguments_annotated =
    parameters
    |> list.map(string.trim)
    |> list.filter(fn(parameter) { parameter != "" })
    |> list.all(string.contains(_, ":"))

  arguments_annotated
  && string.starts_with(string.trim_start(after_parameters), "->")
}

/// Split `fn name(a: Int, f: fn(a) -> b) -> c {` into its parameters and the
/// text after the closing bracket.
fn split_parameters(signature: String) -> #(List(String), String) {
  let after_name = case string.split_once(signature, "(") {
    Ok(#(_, after_name)) -> after_name
    Error(Nil) -> ""
  }
  split_parameters_loop(string.to_graphemes(after_name), 0, "", [])
}

fn split_parameters_loop(
  characters: List(String),
  depth: Int,
  current: String,
  done: List(String),
) -> #(List(String), String) {
  case characters, depth {
    [], _ -> #(list.reverse([current, ..done]), "")
    [")", ..rest], 0 -> #(list.reverse([current, ..done]), string.concat(rest))
    [",", ..rest], 0 -> split_parameters_loop(rest, 0, "", [current, ..done])
    ["(" as character, ..rest], _ ->
      split_parameters_loop(rest, depth + 1, current <> character, done)
    [")" as character, ..rest], _ ->
      split_parameters_loop(rest, depth - 1, current <> character, done)
    [character, ..rest], _ ->
      split_parameters_loop(rest, depth, current <> character, done)
  }
}
