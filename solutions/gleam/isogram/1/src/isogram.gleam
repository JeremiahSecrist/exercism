import gleam/string
import gleam/list
import gleam/dict
import gleam/option
pub fn is_isogram(phrase phrase: String) -> Bool {
phrase
|> string.lowercase
|> string.to_graphemes
|> list.fold(dict.new(), fn(acc, x) {
  case x {
    "-"| " " -> acc
    _ ->
      dict.upsert(acc, x, fn(existing) {
        case existing {
          option.Some(count) -> count + 1
          option.None -> 1
        }
      })
  }
})
|> dict.to_list
|> list.all(fn(x) { x.1 == 1 })
}
