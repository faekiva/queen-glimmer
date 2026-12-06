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

The exercises live in `src/koans/`. Each function is implemented as `todo`;
the tests in `test/koans/` describe the behavior to implement.

Work through the modules in this order:

1. `basics` — values, functions, strings, and `case`
2. `functions` — higher-order functions and recursion
3. `custom_types` — custom types, pattern matching, and generic trees
4. `lists` — list recursion, map, filter, and fold
5. `pattern_matching` — multiple patterns, guards, and list destructuring
6. `results` — `Result`, error handling, and `int.parse`
7. `dicts` — dictionaries and folds
8. `strings` — string and grapheme manipulation
9. `bit_arrays` — bit-array patterns and binary decoding

Run one module's tests at a time:

```sh
bin/koan basics
```

Run the whole suite:

```sh
bin/koan all
```

Or use `gleam test` directly. Format your code with `gleam format`.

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
- `solutions/koans/` — reference implementations
- `bin/koan` — run one koan module's tests
- `flake.nix` — development toolchain
