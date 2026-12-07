import gleam/int

pub fn convert(number: Int) -> String {
  let drop = fn(result: #(Int, String), condition: #(Int, String)) -> #(Int, String) {
    case result.0 % condition.0 == 0 {
      True  -> #(result.0, result.1 <> condition.1)
      False -> result
    }
  }

  let result =
    #(number, "")
    |> drop(#(3, "Pling"))
    |> drop(#(5, "Plang"))
    |> drop(#(7, "Plong"))

  case result.1 == "" {
      True -> result.0 |> int.to_string()
      False -> result.1
  }
}
