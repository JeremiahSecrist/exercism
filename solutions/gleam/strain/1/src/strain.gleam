import gleam/list
pub fn keep(list: List(t), predicate: fn(t) -> Bool) -> List(t) {
  keep_discard_acc(list,predicate,[],True)
}

pub fn discard(list: List(t), predicate: fn(t) -> Bool) -> List(t) {
  keep_discard_acc(list,predicate,[],False)
}

fn keep_discard_acc(list: List(t), predicate: fn(t) -> Bool, result: List(t), invert: Bool) -> List(t) {
  case list {
    [] -> result |> list.reverse
    [first, ..rest] -> {
      case predicate(first) == invert {
        True -> keep_discard_acc(rest, predicate, [first, ..result], invert)
        False -> keep_discard_acc(rest, predicate, result, invert)
      }
    }
  }
}
