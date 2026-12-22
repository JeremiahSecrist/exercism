import gleam/string
import gleam/list
import gleam/int
import gleam/result

pub fn largest_product(digits: String, span: Int) -> Result(Int, Nil) {
  use digits <- result.try(
    digits
    |> string.to_graphemes
    |> list.try_map(with: to_int)
  )
  let len = list.length(digits) 
  case span {
    n if n < 0 -> Error(Nil)
    n if n > len -> Error(Nil)
    0 -> Ok(1)
    _ ->
      digits
      |> list.window(by: span)
      |> list.map(fn(window) {
        list.fold(window, 1, fn(acc, digit) {
          acc * digit
        })
      })
      |> list.max(int.compare)
  }
}

fn to_int(s: String) -> Result(Int, Nil) {
  case s {
    "0" -> Ok(0)
    "1" -> Ok(1)
    "2" -> Ok(2)
    "3" -> Ok(3)
    "4" -> Ok(4)
    "5" -> Ok(5)
    "6" -> Ok(6)
    "7" -> Ok(7)
    "8" -> Ok(8)
    "9" -> Ok(9)
    _ -> Error(Nil)
  }
}