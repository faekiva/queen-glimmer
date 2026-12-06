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

pub type Cheese {
  NormalCheese
  ExtraCheese
}

pub opaque type Pizza {
  Pizza(size: Size, toppings: List(Topping), cheese: Cheese)
}

pub fn new(size size: Size) -> Pizza {
  Pizza(size:, toppings: [], cheese: NormalCheese)
}

pub fn add_topping(pizza: Pizza, topping: Topping) -> Pizza {
  case list.contains(pizza.toppings, topping) {
    True -> pizza
    False -> Pizza(..pizza, toppings: list.append(pizza.toppings, [topping]))
  }
}

pub fn extra_cheese(pizza: Pizza) -> Pizza {
  Pizza(..pizza, cheese: ExtraCheese)
}

pub fn toppings(pizza: Pizza) -> List(Topping) {
  pizza.toppings
}

pub fn price(pizza: Pizza) -> Int {
  let base = case pizza.size {
    Small -> 800
    Medium -> 1000
    Large -> 1200
  }
  let cheese = case pizza.cheese {
    NormalCheese -> 0
    ExtraCheese -> 200
  }

  base + 150 * list.length(pizza.toppings) + cheese
}

pub opaque type Quantity {
  Quantity(Int)
}

pub type QuantityError {
  TooFew(requested: Int)
  TooMany(requested: Int)
}

pub fn quantity(requested: Int) -> Result(Quantity, QuantityError) {
  case requested {
    requested if requested < 1 -> Error(TooFew(requested))
    requested if requested > 20 -> Error(TooMany(requested))
    requested -> Ok(Quantity(requested))
  }
}

pub fn order_total(pizza: Pizza, count: Quantity) -> Int {
  let Quantity(count) = count
  price(pizza) * count
}
