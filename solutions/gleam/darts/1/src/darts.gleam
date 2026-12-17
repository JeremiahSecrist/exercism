pub fn score(x: Float, y: Float) -> Int {
  let in_circle = fn (x,y,r) {
    r *. r >=. {x *. x +. y *. y}
  }
  let outer_radius = in_circle(x,y,10.0)
  let middle_radius = in_circle(x,y,5.0)
  let inner_radius = in_circle(x,y,1.0)
  case True {
    True if inner_radius -> 10
    True if middle_radius -> 5
    True if outer_radius -> 1
    True -> 0
  }
}
