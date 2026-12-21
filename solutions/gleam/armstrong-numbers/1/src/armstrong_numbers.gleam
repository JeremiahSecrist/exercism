import gleam/list

pub fn is_armstrong_number(number: Int) -> Bool {
  number >= 0 && is_armstrong_acc(number, number, 0, []) == number
}

fn is_armstrong_acc(
  remaining: Int,
  original: Int,
  counter: Int,
  digits: List(Int),
) -> Int {
  let compute = fn(d, c) {
    list.fold_until(d, 0, fn(acc, digit) {
      let sum = 
        acc + int_power(digit, c)
      case sum > original {
        True -> list.Stop(sum)
        False -> list.Continue(sum)
      }
    })
  }
  case remaining >= 10 {
    True ->
      is_armstrong_acc(
        remaining / 10,
        original,
        counter + 1,
        [remaining % 10, ..digits],
      )
    False -> 
      compute([remaining, ..digits],counter +1)
  }
}

fn int_power(base: Int, exponent: Int) -> Int {
  case exponent {
    0 -> 1
    _ -> {
      let half = int_power(base, exponent / 2)
      let squared = half * half
      case exponent % 2 {
        0 -> squared
        _ -> squared * base
      }
    }
  }
}