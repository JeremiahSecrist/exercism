import gleam/string
pub fn extract_error(problem: Result(a, a)) -> a {
  case problem {
    Error(x) -> x
    Ok(x) -> x
  }
}

pub fn remove_team_prefix(team: String) -> String {
  case team {
    "Team " <> x -> x
      y -> y
  }
}

pub fn split_region_and_team(combined: String) -> #(String, String) {
  case string.split(combined, on: ",Team ") {
    [region, team] -> #(region, team)
    _ -> #("", "")
  }
}
