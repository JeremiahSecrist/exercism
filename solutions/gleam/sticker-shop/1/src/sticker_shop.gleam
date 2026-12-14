import gleam/list
// Please define the Usd type
pub type Usd
// Please define the Eur type
pub type Eur
// Please define the Jpy type
pub type Jpy
// Please define the Money type
pub opaque type Money(currency){
  Money(amount: Int)
}
pub fn dollar(amount: Int) -> Money(Usd) {
  Money(amount: amount)
}

pub fn euro(amount: Int) -> Money(Eur) {
  Money(amount: amount)
}

pub fn yen(amount: Int) -> Money(Jpy) {
  Money(amount: amount)
}

pub fn total(prices: List(Money(currency))) -> Money(currency) {
  let amount =
    list.fold(prices, 0, fn(total, price) {
      total + price.amount
    })

  Money(amount: amount)
}