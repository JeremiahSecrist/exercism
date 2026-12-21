import gleam/dict
import gleam/list
import gleam/string

pub fn find_anagrams(word: String, candidates: List(String)) -> List(String) {
  let word_hash = hash(word)
  list.filter(
    candidates,
    fn(x) {
      string.lowercase(x) != string.lowercase(word)
      && hash(x) == word_hash
    }
  )
}

fn hash(second: String) -> dict.Dict(String, Int) {
  second
  |> string.lowercase
  |> string.to_graphemes
  |> list.fold(dict.new(), fn(acc, letter) {
    let count = case dict.get(acc, letter) {
      Ok(x) -> x + 1
      Error(Nil) -> 1
    }
    dict.insert(acc, letter, count)
  })
}