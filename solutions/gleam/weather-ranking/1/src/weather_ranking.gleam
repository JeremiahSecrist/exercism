import gleam/order.{type Order}
import gleam/list

pub type City {
  City(name: String, temperature: Temperature)
}

pub type Temperature {
  Celsius(Float)
  Fahrenheit(Float)
}

pub fn fahrenheit_to_celsius(f: Float) -> Float {
  {f -. 32.0} /. 1.8
}

pub fn compare_temperature(left: Temperature, right: Temperature) -> Order {
  let to_celsius = fn(temp: Temperature) -> Float {
    case temp {
      Celsius(c) -> c
      Fahrenheit(f) -> fahrenheit_to_celsius(f)
    }
  }
  let left = to_celsius(left)
  let right = to_celsius(right)
  case left >. right, left <. right {
    True, _ -> order.Gt
    _, True -> order.Lt
    _, _ -> order.Eq
  }
}

pub fn sort_cities_by_temperature(cities: List(City)) -> List(City) {
  let inner_compare = fn(first:City, second:City) -> Order {
    compare_temperature(first.temperature, second.temperature)
  }
  list.sort(cities,inner_compare)
}
