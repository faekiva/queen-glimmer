import gleam/string
import koans/custom_types.{
  Beginner, Circle, Expert, Intermediate, Leaf, Node, Player, Rectangle,
  Triangle,
}
import koans/style

pub fn area_test() {
  assert custom_types.area(Circle(radius: 2.0)) == 3.14159 *. 2.0 *. 2.0
  assert custom_types.area(Rectangle(width: 3.0, height: 4.0)) == 12.0
  assert custom_types.area(Triangle(base: 3.0, height: 4.0)) == 6.0
}

pub fn shape_name_test() {
  assert custom_types.shape_name(Circle(radius: 1.0)) == "circle"
  assert custom_types.shape_name(Rectangle(width: 1.0, height: 2.0))
    == "rectangle"
  assert custom_types.shape_name(Triangle(base: 1.0, height: 2.0)) == "triangle"
}

pub fn shape_name_style_test() {
  let code = style.function_source(in: "custom_types", named: "shape_name")

  assert !string.contains(code, "_ ->")
    as "Name every variant instead of using `_ ->`, so the compiler can tell you when a new shape needs handling."
}

pub fn new_player_test() {
  assert custom_types.new_player("Ada")
    == Player(name: "Ada", score: 0, level: Beginner)
}

pub fn new_player_style_test() {
  let code = style.function_source(in: "custom_types", named: "new_player")

  assert string.contains(code, "name:,") || string.contains(code, "name:)")
    as "Use label shorthand: Player(name:, ...) instead of Player(name: name, ...)."
}

pub fn add_points_test() {
  let player = Player(name: "Ada", score: 5, level: Intermediate)

  assert custom_types.add_points(player, 10)
    == Player(name: "Ada", score: 15, level: Intermediate)
}

pub fn add_points_style_test() {
  let code = style.function_source(in: "custom_types", named: "add_points")

  assert string.contains(code, "..player")
    as "Use record update syntax, Player(..player, score: ...), so you only mention the field that changes."
}

pub fn promote_test() {
  let player = Player(name: "Ada", score: 5, level: Beginner)

  assert custom_types.promote(player).level == Intermediate
  assert custom_types.promote(custom_types.promote(player)).level == Expert
  assert custom_types.promote(Player(..player, level: Expert)).level == Expert
  assert custom_types.promote(player).score == 5
    as "promoting a player keeps their score"
}

pub fn promote_style_test() {
  let code = style.function_source(in: "custom_types", named: "promote")

  assert !string.contains(code, "_ ->")
    as "Match every level instead of using `_ ->`, so adding a level makes the compiler check this function."
  assert string.contains(code, "..player")
    as "Use record update syntax: Player(..player, level: ...)."
}

fn sample_tree() -> custom_types.Tree(Int) {
  Node(Node(Leaf(1), Leaf(2)), Leaf(3))
}

pub fn tree_sum_test() {
  assert custom_types.tree_sum(sample_tree()) == 6
  assert custom_types.tree_sum(Leaf(10)) == 10
}

pub fn tree_contains_test() {
  assert custom_types.tree_contains(sample_tree(), 2)
  assert !custom_types.tree_contains(sample_tree(), 9)
}

pub fn tree_map_test() {
  let doubled = custom_types.tree_map(sample_tree(), fn(x) { x * 2 })

  assert doubled == Node(Node(Leaf(2), Leaf(4)), Leaf(6))
}

pub fn conventions_test() {
  style.check_conventions(in: "custom_types")
}
