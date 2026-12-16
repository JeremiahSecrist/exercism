import gleam/string
pub fn reverse(value: String) -> String {
  reverse_acc(value,"")
}
fn reverse_acc(value: String, result: String) -> String {
  case string.first(value) {
    Error(_) -> result
    Ok(a) ->  reverse_acc(string.drop_start(value,1),a <> result) 
  }
}