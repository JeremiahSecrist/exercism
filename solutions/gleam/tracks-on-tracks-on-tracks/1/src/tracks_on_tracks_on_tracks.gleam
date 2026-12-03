pub fn new_list() -> List(String) {
  []
}

pub fn existing_list() -> List(String) {
  ["Gleam", "Go", "TypeScript"]
}

pub fn add_language(languages: List(String), language: String) -> List(String) {
  [language, ..languages]
}

fn length(list: List(String), len: Int) -> Int {
  case list {
    [] -> len
    [_, ..rest] -> length(rest, len + 1)
  }
}

pub fn count_languages(languages: List(String)) -> Int {
  length(languages, 0)
}

fn reverse(list: List(String), result: List(String)) -> List(String) {
  case list {
    [] -> result
    [first, ..rest] -> reverse(rest, [first, ..result])
  }
}

pub fn reverse_list(languages: List(String)) -> List(String) {
  reverse(languages, [])
}

pub fn exciting_list(languages: List(String)) -> Bool {
  case languages {
    ["Gleam", .._rest] -> True
    [_, "Gleam"] -> True
    [_, "Gleam", _] -> True
    _ -> False
  }
}