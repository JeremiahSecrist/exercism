import gleam/option.{type Option, None, Some}

pub type Player {
  Player(name: Option(String), level: Int, health: Int, mana: Option(Int))
}

pub fn introduce(player: Player) -> String {
  case player {
    Player(name: None, ..) -> "Mighty Magician"
    Player(name: Some(n), ..) -> n
  }
}

pub fn revive(player: Player) -> Option(Player) {
  let Player(name:, level:, health:, mana:) = player
  case health {
    health if health > 0 -> None
    _ if level >= 10 ->
      Some(Player(name, level, 100, Some(100)))
    _ ->
      Some(Player(name, level, 100, mana))
  }
}

pub fn cast_spell(player: Player, cost: Int) -> #(Player, Int) {
  let Player(name:, level:, health:, mana:) = player
  case mana {
    Some(mna) if mna < cost ->
      #(player, 0)
    Some(mna) if mna >= cost * 2 ->
      #(Player(name, level, health, Some(mna - cost)), cost * 2)
    Some(mna) ->
      #(Player(name, level, health, Some(mna - cost)), cost)
    None if health < cost ->
      #(Player(name, level, 0, None), 0)
    None ->
      #(Player(name, level, health - cost, None), 0)
  }
}
