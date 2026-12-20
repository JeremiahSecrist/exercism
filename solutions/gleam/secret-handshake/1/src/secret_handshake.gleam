import gleam/list

pub type Command {
  Wink
  DoubleBlink
  CloseYourEyes
  Jump
  Reverse
}

fn convert(encoded_message: Int, result: List(Command)) 
  -> List(Command){
    case encoded_message {
      x if x >= 16 -> 
        convert(encoded_message - 16, [Reverse, ..result])
      x if x >= 8 -> 
        convert(encoded_message - 8, [Jump, ..result])
      x if x >= 4 -> 
        convert(encoded_message - 4, [CloseYourEyes, ..result]) 
      x if x >= 2 -> 
        convert(encoded_message - 2, [DoubleBlink, ..result])
      x if x >= 1 -> 
        convert(encoded_message - 1, [Wink, ..result])
      _ -> {
        case list.contains(result, Reverse) {
          True -> list.take(result,list.length(result) - 1) |> list.reverse
          False -> result
        }
      }
    }
}
pub fn commands(encoded_message: Int) -> List(Command) {
  convert(encoded_message,[])
}
