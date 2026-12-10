import gleam/list
pub type Nucleotide {
  Adenine
  Cytosine
  Guanine
  Thymine
}

pub fn encode_nucleotide(nucleotide: Nucleotide) -> Int {
  case nucleotide {
    Adenine -> 0
    Cytosine -> 1
    Guanine -> 2
    Thymine -> 3
  }
}

pub fn encode_nucleotide_bits(nucleotide: Nucleotide) -> BitArray {
  case nucleotide {
    Adenine -> <<0b00:2>>
    Cytosine -> <<0b01:2>>
    Guanine -> <<0b10:2>>
    Thymine -> <<0b11:2>>
  }
}

pub fn decode_nucleotide(nucleotide: Int) -> Result(Nucleotide, Nil) {
 case nucleotide {
    0 -> Ok(Adenine)
    1 -> Ok(Cytosine)
    2 -> Ok(Guanine)
    3 -> Ok(Thymine)
    _ -> Error(Nil)
 }
}

pub fn decode_nucleotide_bits(nucleotide: BitArray) -> Result(Nucleotide, Nil) {
 case nucleotide {
    <<0b00:2>> -> Ok(Adenine)
    <<0b01:2>> -> Ok(Cytosine)
    <<0b10:2>> -> Ok(Guanine)
    <<0b11:2>> -> Ok(Thymine)
    _ -> Error(Nil)
 }
}
pub fn encode(dna: List(Nucleotide)) -> BitArray {
  encode_acc(dna,<<>>)
}

fn encode_acc(dna: List(Nucleotide), result: BitArray) -> BitArray {
  case dna {
    [] -> result
    [first,..rest] -> encode_acc(rest,<<result:bits, encode_nucleotide_bits(first):bits>>)
  }
}
pub fn decode(dna: BitArray) -> Result(List(Nucleotide), Nil) {
  decode_acc(dna,Ok([]))
}

fn decode_acc(
  dna: BitArray,
  result: Result(List(Nucleotide), Nil),
) -> Result(List(Nucleotide), Nil) {
  let assert Ok(r) = result

  case dna {
    <<>> -> Ok(list.reverse(r))
    <<first:bits-size(2), rest:bits>> ->
      case decode_nucleotide_bits(first) {
        Ok(nucleotide) ->
          decode_acc(rest, Ok([nucleotide, ..r]))
        Error(_) -> Error(Nil)
      }
    _ -> Error(Nil)
  }
}
