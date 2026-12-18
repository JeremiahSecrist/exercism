pub type Error {
  InvalidSquare
}

pub fn square(square: Int) -> Result(Int, Error) {
  square_acc(square,1)
}

fn square_acc(square: Int, result: Int)-> Result(Int, Error) {
  case square {
    x if x > 64 -> Error(InvalidSquare)
    x if x <= 0 -> Error(InvalidSquare)
    1 -> Ok(result)
    x -> square_acc(square - 1, result * 2)
  }
}

pub fn total() -> Int {
  total_acc(64,0)
}

fn total_acc(start: Int, result: Int) -> Int {
  case start {
    0 -> result
    _ -> {
      let assert Ok(grains) = square(start)
      total_acc(start - 1, result + grains)
    }
  }
}