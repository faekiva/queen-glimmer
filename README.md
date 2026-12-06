# queen-glimmer

A Gleam project with a set of koans for learning the language.

## Setup

With Nix and direnv:

```sh
direnv allow
```

Or enter the development shell directly:

```sh
nix develop
```

The shell provides Gleam, Erlang/OTP, rebar3, and Zed. Open the editor with
`zed .`.

## Doing the koans

The exercises live in `src/koans/`, and the tests in `test/koans/` describe
what each one should do. The koans aim to teach idiomatic Gleam, following the
official [conventions, patterns, and anti-patterns][conventions] guide, so
that the easiest way to pass a test is usually the way a Gleam programmer
would write it:

- **Fill in the holes.** Some functions are a bare `todo`. Others start with
  the idiomatic structure already written and `todo` in the gaps. The compiler
  warning for each `todo` tells you the type that goes there, and its message
  is a hint that appears when the test fails.
- **Follow the types.** Signatures use custom error types, records, and
  labelled arguments, so the non-idiomatic version often doesn't type-check.
- **Read the failure messages.** Many assertions say what they're checking
  and why.
- **Style checks.** Tests ending in `_style_test` read your source and fail
  when code passes its behavior tests in a way Gleam code isn't usually
  written, such as recursion where a `gleam/list` function exists, or a `_ ->`
  catch-all over a custom type. The message says what to reach for instead.
- **Conventions.** Each module's `conventions_test` checks rules that apply to
  all Gleam code: qualified function calls, type annotations on every
  function (private helpers included), and no `let assert` or `panic`.

The style checks read code as text, so `bin/koan` runs `gleam format` on
`src/` before testing.

Work through the modules in this order:

1. `basics` — values, strings, `case`, pipelines, labelled arguments, and the stdlib
2. `functions` — anonymous functions, captures, recursion, and `use`
3. `custom_types` — custom types, records, record update, and exhaustive matching
4. `lists` — recursion practice, then `gleam/list` the way real code uses it
5. `pattern_matching` — list patterns, multiple subjects, `|`, and string prefixes
6. `results` — custom error types, `use` with `result.try`, and wrapping errors
7. `dicts` — dictionaries, `Option`, and passing functions by name
8. `strings` — grapheme-aware string pipelines
9. `bit_arrays` — bit-array patterns, records, and accumulator loops
10. `modelling` — opaque types, the builder pattern, and smart constructors

Run one module's tests at a time:

```sh
bin/koan basics
```

Run the whole suite:

```sh
bin/koan all
```

[conventions]: https://gleam.run/documentation/conventions-patterns-and-anti-patterns/

## Solutions

Completed implementations are in `solutions/koans/`. They are outside `src/`,
so they do not affect the exercises. To try one, copy it over the exercise:

```sh
cp solutions/koans/basics.gleam src/koans/basics.gleam
bin/koan basics
```

To restore an exercise, copy the `todo` version back from git or re-create it
from the repository.

## Project layout

- `src/koans/` — exercises to implement
- `test/koans/` — tests for each exercise module
- `test/koans/style.gleam` — helpers for the style and conventions checks
- `solutions/koans/` — reference implementations
- `bin/koan` — format `src/`, then run one koan module's tests
- `flake.nix` — development toolchain
