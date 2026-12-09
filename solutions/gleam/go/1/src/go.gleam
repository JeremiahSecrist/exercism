import gleam/result

pub type Player {
  Black
  White
}

pub type Game {
  Game(
    white_captured_stones: Int,
    black_captured_stones: Int,
    player: Player,
    error: String,
  )
}

fn set_error(game: Game, error: String) -> Game {
  case game {
    Game(white, black, player, _) ->
      Game(white, black, player, error)
  }
}

fn change_player(game: Game) -> Game {
  case game {
    Game(white, black, player, error) ->
      Game(
        white,
        black,
        case player {
          Black -> White
          White -> Black
        },
        error,
      )
  }
}
pub fn apply_rules(
  game: Game,
  rule1: fn(Game) -> Result(Game, String),
  rule2: fn(Game) -> Game,
  rule3: fn(Game) -> Result(Game, String),
  rule4: fn(Game) -> Result(Game, String),
) -> Game {
  let result = {
    use g <- result.try(rule1(game))
    let g2 = rule2(g)
    use g3 <- result.try(rule3(g2))
    rule4(g3)
  }

  case result {
    Ok(g) -> change_player(g)
    Error(error) -> set_error(game, error)
  }
}