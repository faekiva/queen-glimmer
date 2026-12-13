//// Modelling a domain with types: make invalid values impossible to build,
//// and give callers a small API to build valid ones.

import gleam/list

pub type Size {
  Small
  Medium
  Large
}

pub type Topping {
  Mushroom
  Olive
  Pepper
  Pineapple
}

/// Two named options instead of an `extra_cheese: Bool` field.
pub type Cheese {
  NormalCheese
  ExtraCheese
}

/// `opaque` hides the constructor outside this module, so other modules can
/// only make a Pizza through the functions below. This module decides which
/// pizzas can exist.
pub opaque type Pizza {
  Pizza(size: Size, toppings: List(Topping), cheese: Cheese)
}

/// Start a pizza with no toppings and normal cheese.
///
/// This is the builder pattern. Required values are arguments to `new`; every
/// other function takes a Pizza and returns an updated one, so callers chain
/// them in a pipeline. The label lets callers write `new(size: Large)`.
pub fn new(size size: Size) -> Pizza {
  Pizza(size:, toppings: [], cheese: NormalCheese)
}

/// Add a topping to the end of the list. A topping that's already on the pizza
/// isn't added twice.
pub fn add_topping(pizza: Pizza, topping: Topping) -> Pizza {
  Pizza(..pizza, toppings: list.unique(list.append(pizza.toppings, [topping])))
}

/// Switch to extra cheese.
pub fn extra_cheese(pizza: Pizza) -> Pizza {
  Pizza(..pizza, cheese: ExtraCheese)
}

/// The toppings, in the order they were added. Other modules can't read the
/// fields of an opaque type, so they need functions like this one.
pub fn toppings(pizza: Pizza) -> List(Topping) {
  pizza.toppings
}

/// The price in cents. Small is 800, Medium 1000, and Large 1200. Each
/// topping adds 150, and extra cheese adds 200.
pub fn price(pizza: Pizza) -> Int {
  let toppings_cost = list.length(pizza.toppings) * 150
  let size_cost = case pizza.size {
    Small -> 800
    Medium -> 1000
    Large -> 1200
  }
  let cheese_cost = case pizza.cheese {
    ExtraCheese -> 200
    NormalCheese -> 0
  }
  toppings_cost + size_cost + cheese_cost
}

/// The number of pizzas in an order, from 1 to 20.
///
/// The only way to get a Quantity is the `quantity` function, which checks
/// the range. So every Quantity in the program is valid, and no other code
/// needs to check it again.
pub opaque type Quantity {
  Quantity(Int)
}

pub type QuantityError {
  TooFew(requested: Int)
  TooMany(requested: Int)
}

/// Check a requested number of pizzas and wrap it in a Quantity.
pub fn quantity(requested: Int) -> Result(Quantity, QuantityError) {
  case requested {
    requested if requested < 1 -> Error(TooFew(requested:))
    requested if requested > 20 -> Error(TooMany(requested:))
    _ -> Ok(Quantity(requested))
  }
}

/// The total price in cents for `count` copies of a pizza.
///
/// A type with a single constructor can be unpacked with `let`:
/// `let Quantity(count) = count`.
pub fn order_total(pizza: Pizza, count: Quantity) -> Int {
  let Quantity(count) = count
  price(pizza) * count
}
