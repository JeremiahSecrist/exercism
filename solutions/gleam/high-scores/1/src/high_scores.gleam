pub fn scores(high_scores: List(Int)) -> List(Int) {
  high_scores
}

pub fn latest(high_scores: List(Int)) -> Result(Int, Nil) {
  case high_scores {
    [] -> Error(Nil)
    [first] -> Ok(first)
    [first, ..rest] -> latest(rest)
  }
}

pub fn personal_best(high_scores: List(Int)) -> Result(Int, Nil) {
    case high_scores {
    [] -> Error(Nil)
    [first] -> Ok(first)
    [first, second, ..rest] if first > second -> personal_best([first, ..rest])
    [first, second, ..rest] -> personal_best([second, ..rest])
  }
}

pub fn personal_top_three(high_scores: List(Int)) -> List(Int) {
  case high_scores {
    [a, b, c, ..rest] if a < b ->
      personal_top_three([b, a, c, ..rest])
    [a, b, c, ..rest] if b < c ->
      personal_top_three([a, c, b, ..rest])
    [a, b, c, next, ..rest] if next >= c ->
      personal_top_three([a, b, next, ..rest])
    [a, b, c, _, ..rest] ->
      personal_top_three([a, b, c, ..rest])
    [a, b, c] -> [a, b, c]
    [a, b] if a < b -> [b, a]
    [a, b] -> [a, b]
    other -> other
  }
}

