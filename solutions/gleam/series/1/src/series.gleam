import gleam/string
import gleam/list
pub fn slices(input: String, size: Int) -> Result(List(String), Error) {
  let len = string.length(input)
  case size {
    s if input == "" 
      -> Error(EmptySeries)
    s if s < 0  
      -> Error(SliceLengthNegative)
    0           
      -> Error(SliceLengthZero)
    s if s > len  
      -> Error(SliceLengthTooLarge)
    _  
      -> Ok(
          input
          |> string.split("")
          |> list.window(by: size)
          |> list.map(fn(slice) {
            list.fold(slice, "", fn(acc, char) {
              acc <> char
            })
          })
        )
  }
}

pub type Error {
  SliceLengthTooLarge
  SliceLengthNegative
  SliceLengthZero
  EmptySeries
}
