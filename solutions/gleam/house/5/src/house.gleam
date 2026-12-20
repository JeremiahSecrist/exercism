import gleam/string
import gleam/list

type Phrase {
  Phrase(
    verb: String,
    noun: String,
  )
}

const phrases: List(Phrase) = [
  Phrase(verb: "", noun: "horse and the hound and the horn"),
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

fn build_rhyme_paragraph(
  phrases: List(Phrase),
  result: String,
) -> String {
  case phrases {
    [] -> result
    [first, ..rest] ->
      build_rhyme_paragraph(
        rest,
        result <> " that " <> first.verb <> " the " <> first.noun,
      )
  }
}

fn build_verse(phrases: List(Phrase)) -> String {
  case phrases {
    [] -> ""
    [first, ..rest] ->
      "This is the "
      <> build_rhyme_paragraph(rest, first.noun)
      <> "."
  }
}

fn build_verses(
  phrases: List(Phrase),
  current: Int,
  end: Int,
  result: List(String),
) -> String {
  case current > end {
    True -> 
      list.reverse(result)
      |> string.join(with: "\n")
    False -> {
      let verse_phrases =
        phrases
        |> list.drop(list.length(phrases) - current)

      build_verses(
        phrases,
        current + 1,
        end,
        [build_verse(verse_phrases), ..result],
      )
    }
  }
}

pub fn recite(
  start_verse start_verse: Int,
  end_verse end_verse: Int,
) -> String {
  build_verses(phrases, start_verse, end_verse, [])
}