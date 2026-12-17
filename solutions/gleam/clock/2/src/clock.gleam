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

fn modulo(value: Int, divisor: Int) -> Int {
  let remainder = value % divisor
  case remainder < 0 {
    True -> remainder + divisor
    False -> remainder
  }
}

fn clock_to_minutes(clock: Clock) -> Minutes {
  clock.hour * minute_max + clock.minute
}

fn minutes_to_clock(minutes: Minutes) -> Clock {
  minutes
  |> modulo(hour_max * minute_max)
  |> fn(m) {
    Clock(
      hour: m / minute_max,
      minute: m % minute_max,
    )
  }
}

pub fn create(hour hour: Int, minute minute: Int) -> Clock {
  Clock(hour: hour, minute: minute)
  |> clock_to_minutes()
  |> minutes_to_clock()
}

pub fn add(clock: Clock, minutes minutes: Int) -> Clock {
  clock |> clock_to_minutes() |> fn(m){ m + minutes } |> minutes_to_clock() 
}

pub fn subtract(clock: Clock, minutes minutes: Int) -> Clock {
  clock |> clock_to_minutes() |> fn(m){ m - minutes } |> minutes_to_clock() 
}

pub fn display(clock: Clock) -> String {
  let pad = fn(x){  
    case x < 10 {
      True -> "0" <> int.to_string(x)
      False -> int.to_string(x)
    }
  }
  let hour = pad(clock.hour)
  let minute = pad(clock.minute)
  hour <> ":" <> minute
}