pub type Error {
  NonPositiveNumber
}

pub fn steps(number: Int) -> Result(Int, Error) {
  steps_acc(number,0)
}

pub fn steps_acc(number: Int, counter: Int) -> Result(Int, Error) {
  case number {
    x if x < 1 -> Error(NonPositiveNumber)
    1 -> Ok(counter)
    x if x % 2 == 0 -> steps_acc(x/2, counter + 1)
    x -> steps_acc({x*3} + 1, counter + 1)
  }
}