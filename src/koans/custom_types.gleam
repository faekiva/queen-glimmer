pub type Shape {
  Circle(radius: Float)
  Rectangle(width: Float, height: Float)
  Triangle(base: Float, height: Float)
}

pub type Tree(a) {
  Leaf(a)
  Node(left: Tree(a), right: Tree(a))
}

/// Compute the area of a shape. Use 3.14159 for pi.
pub fn area(shape: Shape) -> Float {
  todo
}

/// Return "circle", "rectangle", or "triangle".
pub fn shape_name(shape: Shape) -> String {
  todo
}

/// Sum every value in an integer tree.
pub fn tree_sum(tree: Tree(Int)) -> Int {
  todo
}

/// Return whether a tree contains the target value.
pub fn tree_contains(tree: Tree(a), target: a) -> Bool {
  todo
}

/// Apply a function to every value in a tree.
pub fn tree_map(tree: Tree(a), f: fn(a) -> b) -> Tree(b) {
  todo
}
