import gleam/string
import gleam/result
import gleam/list

pub fn first_letter(name: String) {
  name |> string.trim_start |> string.first() |> result.unwrap("")
}

pub fn initial(name: String) {
  name |> string.capitalise |> first_letter |> string.append(".")
}

pub fn initials(full_name: String) {
  full_name
  |> string.split(on: " ")
  |> list.map(initial)
  |> string.join(" ")
}

pub fn pair(full_name1: String, full_name2: String) {
  let first = initials(full_name1)
  let second = initials(full_name2)

  "
     ******       ******
   **      **   **      **
 **         ** **         **
**            *            **
**                         **
**     @1@  +  @2@     **
 **                       **
   **                   **
     **               **
       **           **
         **       **
           **   **
             ***
              *
"
  |> string.replace("@1@", first)
  |> string.replace("@2@", second)
}
