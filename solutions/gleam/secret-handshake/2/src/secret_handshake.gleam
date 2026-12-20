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
    let cvt = fn(i: Int,action: Command){
        convert(encoded_message - i, [action, ..result])
    }
    case encoded_message {
      x if x >= 16 -> cvt(16,Reverse) 
      x if x >= 8 ->  cvt(8,Jump)
      x if x >= 4 ->  cvt(4,CloseYourEyes)
      x if x >= 2 ->  cvt(2,DoubleBlink)
      x if x >= 1 ->  cvt(1,Wink)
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
