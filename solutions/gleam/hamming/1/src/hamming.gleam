import gleam/string
import gleam/result

pub fn distance(strand1: String, strand2: String) -> Result(Int, Nil) {
  distance_acc(strand1, strand2, 0)
}

fn distance_acc(
  s1: String,
  s2: String,
  count: Int,
) -> Result(Int, Nil) {
  case s1, s2 {
    "", "" -> Ok(count)
    "", _ | _ , ""  -> Error(Nil)
    _, _ -> {
      use #(a, rest1) <- 
        result.try(string.pop_grapheme(s1))
      use #(b, rest2) <- 
        result.try(string.pop_grapheme(s2))
      let next_count = 
        case a == b {
          True -> count
          False -> count + 1
        }
      distance_acc(rest1, rest2, next_count)
    }
  }
}