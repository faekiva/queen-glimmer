pub type Shape {
  Circle(radius: Float)
  Rectangle(width: Float, height: Float)
  Triangle(base: Float, height: Float)
}

pub type Tree(a) {
  Leaf(a)
  Node(left: Tree(a), right: Tree(a))
}

pub fn area(shape: Shape) -> Float {
  case shape {
    Circle(radius) -> 3.14159 *. radius *. radius
    Rectangle(width, height) -> width *. height
    Triangle(base, height) -> base *. height /. 2.0
  }
}

pub fn shape_name(shape: Shape) -> String {
  case shape {
    Circle(_) -> "circle"
    Rectangle(_, _) -> "rectangle"
    Triangle(_, _) -> "triangle"
  }
}

pub fn tree_sum(tree: Tree(Int)) -> Int {
  case tree {
    Leaf(value) -> value
    Node(left, right) -> tree_sum(left) + tree_sum(right)
  }
}

pub fn tree_contains(tree: Tree(a), target: a) -> Bool {
  case tree {
    Leaf(value) -> value == target
    Node(left, right) ->
      tree_contains(left, target) || tree_contains(right, target)
  }
}

pub fn tree_map(tree: Tree(a), f: fn(a) -> b) -> Tree(b) {
  case tree {
    Leaf(value) -> Leaf(f(value))
    Node(left, right) -> Node(tree_map(left, f), tree_map(right, f))
  }
}
