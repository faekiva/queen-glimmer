import koans/custom_types.{Circle, Leaf, Node, Rectangle, Triangle}

pub fn area_test() {
  assert custom_types.area(Circle(2.0)) == 3.14159 *. 2.0 *. 2.0
  assert custom_types.area(Rectangle(3.0, 4.0)) == 12.0
  assert custom_types.area(Triangle(3.0, 4.0)) == 6.0
}

pub fn shape_name_test() {
  assert custom_types.shape_name(Circle(1.0)) == "circle"
  assert custom_types.shape_name(Rectangle(1.0, 2.0)) == "rectangle"
  assert custom_types.shape_name(Triangle(1.0, 2.0)) == "triangle"
}

fn sample_tree() {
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
