import gleam/list
import gleam/int

pub fn today(days: List(Int)) -> Int {
  case days {
    [] -> 0
    [first, .._rest] -> first
  }
}

pub fn increment_day_count(days: List(Int)) -> List(Int) {
  case days {
    [] -> [1]
    [first, ..rest] -> [first + 1, ..rest]
    days -> days
  }
}

pub fn has_day_without_birds(days: List(Int)) -> Bool {
  days |> list.contains(0) 
}

pub fn total(days: List(Int)) -> Int {
  days |> list.fold(0,int.add)
}

pub fn busy_days(days: List(Int)) -> Int {
  days |> list.count(fn(d){d >= 5})
}
