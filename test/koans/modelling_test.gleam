import gleam/string
import koans/modelling.{
  Large, Medium, Mushroom, Olive, Pepper, Small, TooFew, TooMany,
}
import koans/style

pub fn new_test() {
  let pizza = modelling.new(size: Small)

  assert modelling.toppings(pizza) == []
  assert modelling.price(pizza) == 800
}

pub fn new_style_test() {
  let code = style.function_source(in: "modelling", named: "new")

  assert string.contains(code, "size:,")
    as "Use label shorthand: Pizza(size:, ...)."
}

pub fn add_topping_test() {
  let pizza =
    modelling.new(size: Medium)
    |> modelling.add_topping(Mushroom)
    |> modelling.add_topping(Olive)

  assert modelling.toppings(pizza) == [Mushroom, Olive]
    as "toppings keep the order they were added in"
  assert modelling.toppings(modelling.add_topping(pizza, Mushroom))
    == [Mushroom, Olive]
    as "adding a topping twice changes nothing"
}

pub fn add_topping_style_test() {
  let code = style.function_source(in: "modelling", named: "add_topping")

  assert string.contains(code, "..pizza")
    as "Use record update syntax: Pizza(..pizza, toppings: ...)."
}

pub fn extra_cheese_test() {
  let pizza = modelling.new(size: Small) |> modelling.extra_cheese

  assert modelling.price(pizza) == 1000
  assert modelling.price(modelling.extra_cheese(pizza)) == 1000
    as "asking for extra cheese twice still means extra cheese once"
}

pub fn price_test() {
  let pizza =
    modelling.new(size: Large)
    |> modelling.add_topping(Pepper)
    |> modelling.add_topping(Olive)
    |> modelling.extra_cheese

  assert modelling.price(pizza) == 1200 + 150 * 2 + 200
  assert modelling.price(modelling.new(size: Medium)) == 1000
}

pub fn price_style_test() {
  let code = style.function_source(in: "modelling", named: "price")

  assert !string.contains(code, "_ ->")
    as "Name every size and cheese instead of using `_ ->`, so a new option makes the compiler check the price."
}

pub fn quantity_test() {
  assert modelling.quantity(0) == Error(TooFew(0))
  assert modelling.quantity(-2) == Error(TooFew(-2))
  assert modelling.quantity(21) == Error(TooMany(21))
}

pub fn order_total_test() {
  let pizza = modelling.new(size: Small) |> modelling.add_topping(Mushroom)
  let assert Ok(one) = modelling.quantity(1)
  let assert Ok(twenty) = modelling.quantity(20)

  assert modelling.order_total(pizza, one) == 950
  assert modelling.order_total(pizza, twenty) == 950 * 20
}

pub fn conventions_test() {
  style.check_conventions(in: "modelling")
}
