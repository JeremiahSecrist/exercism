import gleam/set.{type Set}
import gleam/list

pub fn new_collection(card: String) -> Set(String) {
  set.from_list([card])
}

pub fn add_card(collection: Set(String), card: String) -> #(Bool, Set(String)) {
  case set.contains(collection,card) {
    x -> #(x,set.insert(collection,card))
  }
}

pub fn trade_card(
  my_card: String,
  their_card: String,
  collection: Set(String),
) -> #(Bool, Set(String)) {
  let can_trade = set.contains(collection,my_card)
  let pre_owned = set.contains(collection,their_card)
  case can_trade, pre_owned {
    True, True -> #(False,collection |> set.delete(my_card))
    True, False -> #(True,collection |> set.insert(their_card) |> set.delete(my_card))
    False, True -> #(False,collection)
    False, False -> #(False,collection |> set.insert(their_card))
  }
}

pub fn boring_cards(collections: List(Set(String))) -> List(String) {
  case collections {
    [] -> []
    [first, ..rest] ->
      rest
      |> list.fold(first, set.intersection)
      |> set.to_list()
  }
}


pub fn total_cards(collections: List(Set(String))) -> Int {
  collections
  |> list.fold(set.new(), set.union)
  |> set.size()
}

pub fn shiny_cards(collection: Set(String)) -> Set(String) {
  collection |> set.filter(fn(x){
    case x {
      "Shiny " <> _ -> True
      _ -> False
    }
  })
}
