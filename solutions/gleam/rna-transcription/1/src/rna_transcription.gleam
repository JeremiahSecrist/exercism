import gleam/string

pub fn to_rna(dna: String) -> Result(String, Nil) {
  to_rna_acc(dna, "")
}

fn to_rna_acc(dna: String, acc: String) -> Result(String, Nil) {
  let convert = fn(x){
    to_rna_acc(string.drop_start(dna,1), x <> acc)
  }
  case string.first(dna) {
    Ok("G") -> convert("C")
    Ok("C") -> convert("G")
    Ok("T") -> convert("A")
    Ok("A") -> convert("U")
    Ok(_) -> Error(Nil)
    Error(_) -> Ok(string.reverse(acc))
  }
}