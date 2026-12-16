import gleam/int

type Minutes = Int
pub type Clock {
  Clock(
    hour: Int,
    minute: Int,
  )
}

const hour_max = 24
const minute_max = 60

// assert is okay here because inside the module never calls  a scenario that fails
fn modulo(value: Int, divisor: Int) -> Int {
  let assert Ok(value) = int.modulo(value, divisor)
  value
}

// there is likely a non recursive way to do this but it works
fn quotient(time: Int, limit: Int, counter: Int) -> Int {
  case time >= limit {
    True -> quotient(time - limit, limit, counter + 1)
    False -> counter
  }
}

// Opted to convert everything to minutes to remove many complex edge cases
fn clock_to_minutes(clock: Clock) -> Minutes {
  let Clock(h, m) = clock
  h * minute_max + m
}

// we also need to go back to clock format after
fn minutes_to_clock(minutes: Minutes) -> Clock {
  let minutes = modulo(minutes, hour_max * minute_max)
  let hour = quotient(minutes, minute_max, 0)
  let minute = modulo(minutes, minute_max)
  Clock(hour: hour, minute: minute)
}

pub fn create(hour hour: Int, minute minute: Int) -> Clock {
  Clock(hour: hour, minute: minute)
  |> clock_to_minutes()
  |> minutes_to_clock()
}

pub fn add(clock: Clock, minutes minutes: Int) -> Clock {
  let m = clock |> clock_to_minutes()
  m + minutes |> minutes_to_clock() 
}

pub fn subtract(clock: Clock, minutes minutes: Int) -> Clock {
  let m = clock |> clock_to_minutes()
  m - minutes |> minutes_to_clock() 
}

pub fn display(clock: Clock) -> String {
  let Clock(hour, minute) = clock
  let hour = case hour < 10 {
    True -> "0" <> int.to_string(hour)
    False -> int.to_string(hour)
  }
  let minute = case minute < 10 {
    True -> "0" <> int.to_string(minute)
    False -> int.to_string(minute)
  }
  hour <> ":" <> minute
}