import gleam/list

pub fn place_location_to_treasure_location(
  place_location: #(String, Int),
) -> #(Int, String) {
  #(place_location.1,place_location.0)
}

pub fn treasure_location_matches_place_location(
  place_location: #(String, Int),
  treasure_location: #(Int, String),
) -> Bool {
    place_location_to_treasure_location(place_location) == treasure_location 
}

pub fn count_place_treasures(
  place: #(String, #(String, Int)),
  treasures: List(#(String, #(Int, String))),
) -> Int {
  list.count(treasures,fn(t){
    t.1 == place_location_to_treasure_location(place.1)
  })
}

pub fn special_case_swap_possible(
  found_treasure: #(String, #(Int, String)),
  place: #(String, #(String, Int)),
  desired_treasure: #(String, #(Int, String)),
) -> Bool {
  let #(found, _) = found_treasure
  let #(location, _) = place
  let #(desired, _) = desired_treasure

  case found, location {
    "Brass Spyglass", "Abandoned Lighthouse"
      if desired != "Brass Spyglass" -> True
    "Amethyst Octopus", "Stormy Breakwater"
      if desired == "Crystal Crab" || desired == "Glass Starfish" -> True
    "Vintage Pirate Hat", "Harbor Managers Office"
      if desired == "Model Ship in Large Bottle"
        || desired == "Antique Glass Fishnet Float" -> True
    _, _-> False
  }
}
