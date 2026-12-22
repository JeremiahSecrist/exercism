import gleam/string
import gleam/list

pub type Student {
  Alice
  Bob
  Charlie
  David
  Eve
  Fred
  Ginny
  Harriet
  Ileana
  Joseph
  Kincaid
  Larry
}

pub type Plant {
  Radishes
  Clover
  Violets
  Grass
}

pub fn plants(diagram: String, student: Student) -> List(Plant) {
  diagram
  |> string.split("\n")
  |> list.map(string.to_graphemes)
  |> fn(x) {
    case x {
      [first, second] ->
        list.zip(first, second)
        |> list.drop(student_to_position(student) * 2)
        |> list.take(2)
        |> fn(pairs) {
          case pairs {
            [#(a, b), #(c, d)] -> [a, c, b, d]
            _ -> []
          }
        }
      _ -> []
    }
  }
  |> list.map(convert_letter)
}

fn convert_letter(letter: String) -> Plant {
  case letter {
    "G" -> Grass
    "C" -> Clover
    "R" -> Radishes
    _ -> Violets
  }
}

fn student_to_position(student: Student) -> Int {
  case student {
    Alice -> 0
    Bob -> 1
    Charlie -> 2
    David -> 3
    Eve -> 4
    Fred -> 5
    Ginny -> 6
    Harriet -> 7
    Ileana -> 8
    Joseph -> 9
    Kincaid -> 10
    Larry -> 11
  }
}