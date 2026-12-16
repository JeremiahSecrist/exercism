import gleam/list

pub fn accumulate(list: List(a), fun: fn(a) -> b) -> List(b) {
  accumulate_acc(list,fun,[])
}

fn accumulate_acc(list: List(a), fun: fn(a) -> b, result: List(b)) -> List(b) {
  case list {
    [] -> list.reverse(result)
    [first, ..rest] -> accumulate_acc(rest,fun,[fun(first),..result])
  }
}