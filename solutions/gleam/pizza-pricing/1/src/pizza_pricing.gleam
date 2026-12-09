// TODO: please define the Pizza custom type
import gleam/list
import gleam/int

pub type Pizza {
  Margherita
  Caprese
  Formaggio
  ExtraSauce(Pizza)
  ExtraToppings(Pizza)
}
pub fn pizza_price(pizza: Pizza) -> Int {
    pizza_price_acc(pizza,0)
}
pub fn pizza_price_acc(pizza:Pizza, price: Int) -> Int {
  case pizza {
    Margherita -> price + 7
    Caprese -> price + 9
    Formaggio -> price + 10
    ExtraSauce(x) -> pizza_price_acc(x,price + 1)
    ExtraToppings(x) -> pizza_price_acc(x,price + 2)
  }
}
pub fn order_price(order: List(Pizza)) -> Int {
  let fee = case list.length(order) {
    1 -> 3
    2 -> 2
    _ -> 0
  }
  order 
  |> list.map(pizza_price)
  |> list.fold(fee,int.add)
}
