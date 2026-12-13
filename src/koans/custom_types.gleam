//// Custom types, records, exhaustive pattern matching, and generic types.

import gleam/float
import gleam/result

pub type Shape {
  Circle(radius: Float)
  Rectangle(width: Float, height: Float)
  Triangle(base: Float, height: Float)
}

const pi = 3.14159

/// Compute the area of a shape. Use 3.14159 for pi.
pub fn area(shape: Shape) -> Float {
  case shape {
    Circle(radius) ->
      float.power(radius, 2.0)
      |> result.unwrap(or: 0.0)
      |> float.multiply(pi)
    Rectangle(width, height) -> width *. height
    Triangle(base, height) -> 0.5 *. base *. height
  }
}

/// Return "circle", "rectangle", or "triangle".
///
/// Name every variant instead of ending with a catch-all `_ ->`. Then when
/// someone adds a new shape, the compiler points at this function until it
/// handles that shape too.
pub fn shape_name(shape: Shape) -> String {
  case shape {
    Circle(_) -> "circle"
    Rectangle(_, _) -> "rectangle"
    Triangle(_, _) -> "triangle"
  }
}

/// A custom type in place of a Bool or an Int: each value says what it means,
/// and adding a fourth level later is easy.
pub type Level {
  Beginner
  Intermediate
  Expert
}

pub type Player {
  Player(name: String, score: Int, level: Level)
}

/// A new player has a score of 0 and starts as a Beginner.
///
/// When a variable has the same name as a field, label shorthand lets you
/// write `Player(name:, ...)` instead of `Player(name: name, ...)`.
pub fn new_player(name: String) -> Player {
  Player(name, 0, Beginner)
}

/// Add points to a player's score and keep everything else the same.
///
/// Record update syntax copies a record with some fields changed:
/// `Player(..player, score: 10)`. Read a field with `player.score`.
pub fn add_points(player: Player, points: Int) -> Player {
  Player(..player, score: player.score + points)
}

/// Move a player up one level. Experts stay Experts.
pub fn promote(player: Player) -> Player {
  case player.level {
    Beginner -> Player(..player, level: Intermediate)
    Intermediate -> Player(..player, level: Expert)
    Expert -> player
  }
}

/// A generic type: a tree holding values of any one type `a`.
pub type Tree(a) {
  Leaf(a)
  Node(left: Tree(a), right: Tree(a))
}

/// Sum every value in an integer tree.
pub fn tree_sum(tree: Tree(Int)) -> Int {
  case tree {
    Leaf(value) -> value
    Node(left:, right:) -> tree_sum(left) + tree_sum(right)
  }
}

/// Return whether a tree contains the target value.
pub fn tree_contains(tree: Tree(a), target: a) -> Bool {
  case tree {
    Leaf(value) -> value == target
    Node(left:, right:) ->
      tree_contains(left, target) || tree_contains(right, target)
  }
}

/// Apply a function to every value in a tree, keeping its shape.
pub fn tree_map(tree: Tree(a), f: fn(a) -> b) -> Tree(b) {
  case tree {
    Leaf(value) -> Leaf(f(value))
    Node(left:, right:) -> Node(tree_map(left, f), tree_map(right, f))
  }
}
