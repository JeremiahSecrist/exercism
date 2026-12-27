import gleam/string

type Direction {
  Left(String)
  Right(String)
  Other
}

pub fn is_paired(value: String) -> Bool {
  is_paired_acc(string.to_graphemes(value), [])
}

fn is_paired_acc(value: List(String), stack: List(String)) -> Bool {
  case value, stack {
    [], [] -> True
    [], _ -> False
    [first, ..rest], _ ->
      case to_direction(first) {
        Left(expected) -> is_paired_acc(rest, [expected, ..stack])
        Right(closing) -> close_bracket(closing, rest, stack)
        Other -> is_paired_acc(rest, stack)
      }
  }
}

fn close_bracket(
  closing: String,
  remaining: List(String),
  stack: List(String),
) -> Bool {
  case stack {
    [] -> False
    [expected, ..rest] ->
      expected == closing && is_paired_acc(remaining, rest)
  }
}

fn to_direction(char: String) -> Direction {
  case char {
    "{" -> Left("}")
    "[" -> Left("]")
    "(" -> Left(")")
    "}" -> Right("}")
    "]" -> Right("]")
    ")" -> Right(")")
    _ -> Other
  }
}