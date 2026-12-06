//// Custom types, records, exhaustive pattern matching, and generic types.

pub type Shape {
  Circle(radius: Float)
  Rectangle(width: Float, height: Float)
  Triangle(base: Float, height: Float)
}

pub fn area(shape: Shape) -> Float {
  case shape {
    Circle(radius:) -> 3.14159 *. radius *. radius
    Rectangle(width:, height:) -> width *. height
    Triangle(base:, height:) -> base *. height /. 2.0
  }
}

pub fn shape_name(shape: Shape) -> String {
  case shape {
    Circle(..) -> "circle"
    Rectangle(..) -> "rectangle"
    Triangle(..) -> "triangle"
  }
}

pub type Level {
  Beginner
  Intermediate
  Expert
}

pub type Player {
  Player(name: String, score: Int, level: Level)
}

pub fn new_player(name: String) -> Player {
  Player(name:, score: 0, level: Beginner)
}

pub fn add_points(player: Player, points: Int) -> Player {
  Player(..player, score: player.score + points)
}

pub fn promote(player: Player) -> Player {
  let level = case player.level {
    Beginner -> Intermediate
    Intermediate -> Expert
    Expert -> Expert
  }

  Player(..player, level:)
}

pub type Tree(a) {
  Leaf(a)
  Node(left: Tree(a), right: Tree(a))
}

pub fn tree_sum(tree: Tree(Int)) -> Int {
  case tree {
    Leaf(value) -> value
    Node(left:, right:) -> tree_sum(left) + tree_sum(right)
  }
}

pub fn tree_contains(tree: Tree(a), target: a) -> Bool {
  case tree {
    Leaf(value) -> value == target
    Node(left:, right:) ->
      tree_contains(left, target) || tree_contains(right, target)
  }
}

pub fn tree_map(tree: Tree(a), f: fn(a) -> b) -> Tree(b) {
  case tree {
    Leaf(value) -> Leaf(f(value))
    Node(left:, right:) -> Node(tree_map(left, f), tree_map(right, f))
  }
}
