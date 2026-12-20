import gleam/string
import gleam/list

const letters = "abcdefghijklmnopqrstuvwxyz"

pub fn is_pangram(sentence: String) -> Bool {
  let list_letters =
    letters |> string.split(on: "")
  let sentence_list =
    sentence
    |> string.lowercase
    |> string.split(on: "")
  list.all(
    list_letters,
    list.contains(sentence_list,_)
  )
}
