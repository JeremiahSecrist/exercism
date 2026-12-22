import gleam/dict.{type Dict}
import gleam/list
import gleam/string
import gleam/option

pub type School {
  School(Dict(Int,List(String)))
}

pub fn create() -> School {
  School(dict.new())
}

fn sort_strings(strings: List(String)) -> List(String) {
  list.sort(strings, fn(a, b) {
    string.compare(a, b)
  })
}

pub fn roster(school: School) -> List(String) {
  let School(sch) = school
  sch
  |> dict.to_list() 
  |> list.map(fn(x){x.1 |> sort_strings}) 
  |> list.flatten
}

pub fn add(
  to school: School,
  student student: String,
  grade desired_grade: Int,
) -> Result(School, Nil) {
  let School(sch) = school
  let has_student = list.any(roster(school), fn(x) { x == student })
  case has_student {
    True -> Error(Nil)
    False -> {
      let updated =
        dict.upsert(sch, desired_grade, fn(existing) {
          case existing {
            option.Some(students) -> [student, ..students]
            option.None -> [student]
          }
        })

      Ok(School(updated))
    }
  }
}

pub fn grade(school: School, desired_grade: Int) -> List(String) {
  let School(sch) = school
  let grade = dict.get(sch,desired_grade)
  case grade {
    Error(_) -> []
    Ok(x) -> x 
  }
}
