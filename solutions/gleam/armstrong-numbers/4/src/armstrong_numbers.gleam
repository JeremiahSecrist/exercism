import gleam/list

pub fn is_armstrong_number(number: Int) -> Bool {
   is_armstrong_acc(number, number, 0, [])
}

fn is_armstrong_acc(
  remaining: Int,
  original: Int,
  counter: Int,
  digits: List(Int),
) -> Bool {
  let compute = fn(d, c) {
    list.fold_until(d, 0, fn(acc, digit) {
      let sum = 
        acc + int_power(digit, c)
      case original < acc + int_power(digit, c) {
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
      original >= 0 && {compute([remaining, ..digits],counter +1) == original}
  }
}

fn int_power(n: Int, of power: Int) -> Int {
  do_int_power(n, power, 1)
}

fn do_int_power(n: Int, power: Int, acc: Int) -> Int {
  case power {
    0 -> acc
    _ -> {
      let next_acc = case power % 2 {
        0 -> acc
        _ -> acc * n
      }
      do_int_power(n * n, power / 2, next_acc)
    }
  }
}