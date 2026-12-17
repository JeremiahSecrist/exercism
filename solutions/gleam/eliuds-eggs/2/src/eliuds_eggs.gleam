pub fn egg_count(number: Int) -> Int {
  egg_count_acc(<<number:size(number/2)>>,0)
}

fn egg_count_acc(number: BitArray, result: Int) -> Int {
  case number {
    <<1:1, rest:bits>> -> egg_count_acc(rest, result + 1)
    <<0:1, rest:bits>> -> egg_count_acc(rest, result)
    _ -> result
  }
}