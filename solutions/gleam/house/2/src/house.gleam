import gleam/string
import gleam/list

type Phrase {
  Phrase(
    verb: String, // milked tossed etc
    noun: String, // cat dog
  )
}

const phrases: List(Phrase) = [
  Phrase(verb:  "", noun: "horse and the hound and the horn"),
  Phrase(verb: "belonged to", noun: "farmer sowing his corn"),
  Phrase(verb: "kept", noun: "rooster that crowed in the morn"),
  Phrase(verb: "woke", noun: "priest all shaven and shorn"),
  Phrase(verb: "married", noun: "man all tattered and torn"),
  Phrase(verb: "kissed", noun: "maiden all forlorn"),
  Phrase(verb: "milked", noun: "cow with the crumpled horn"),
  Phrase(verb: "tossed", noun: "dog"),
  Phrase(verb: "worried", noun: "cat"),
  Phrase(verb: "killed", noun: "rat"),
  Phrase(verb: "ate", noun: "malt"),
  Phrase(verb: "lay in", noun: "house that Jack built"),
]

fn build_rhyme_paragraph(phrases: List(Phrase), result: String) -> String {
  case phrases {
    [] -> "This is the " <> result <> "."
    [first, ..rest] ->
      build_rhyme_paragraph(
        rest,
        result <> "\nthat " <> first.verb <> " the " <> first.noun,
      )
  }
}

fn build_rhyme_full(phrases: List(Phrase), result: String) -> String {
  case phrases {
    [] -> build_rhyme_paragraph([], result)
    [first, ..rest] ->
      build_rhyme_full(rest, first.noun)
      <> "\n\n"
      <> build_rhyme_paragraph(phrases, result)
  }
}

pub fn recite(start_verse start_verse: Int, end_verse end_verse: Int) -> String {
  build_rhyme_full(phrases, "")
  |> string.split(on: "\n\n")
  |> list.drop(start_verse - 1)
  |> list.take(end_verse - start_verse + 1) 
  |> list.map(
    fn(x){
        x 
        |> string.replace(each: "\n", with: " ")
      }
    )
  |> string.join(with: "\n")
}
