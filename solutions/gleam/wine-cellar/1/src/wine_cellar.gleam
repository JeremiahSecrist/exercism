pub fn wines_of_color(wines: List(Wine), color: Color) -> List(Wine) {
  filter_by(wines, color, fn(wine) { wine.color })
}

pub fn wines_from_country(wines: List(Wine), country: String) -> List(Wine) {
  filter_by(wines, country, fn(wine) { wine.country })
}

pub fn filter(
  wines: List(Wine),
  color color: Color,
  country country: String,
) -> List(Wine) {
  wines
  |> wines_from_country(country)
  |> wines_of_color(color)
}

fn filter_by(
  wines: List(a),
  expected: b,
  select: fn(a) -> b,
) -> List(a) {
  filter_by_acc(wines, expected, select, [])
}

fn filter_by_acc(
  wines: List(a),
  expected: b,
  select: fn(a) -> b,
  result: List(a),
) -> List(a) {
  case wines {
    [wine, ..rest] ->
      case select(wine) == expected {
        True ->
          filter_by_acc(rest, expected, select, [wine, ..result])

        False ->
          filter_by_acc(rest, expected, select, result)
      }

    [] -> reverse(result)
  }
}

fn reverse(items: List(a)) -> List(a) {
  reverse_acc(items, [])
}

fn reverse_acc(items: List(a), result: List(a)) -> List(a) {
  case items {
    [item, ..rest] -> reverse_acc(rest, [item, ..result])
    [] -> result
  }
}

pub type Wine {
  Wine(name: String, year: Int, country: String, color: Color)
}

pub type Color {
  Red
  Rose
  White
}