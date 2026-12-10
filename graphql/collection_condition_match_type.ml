(** The enum [CollectionConditionMatchType].

Specifies whether products must match any or all conditions to be included in the collection.

{ul
 {- [`ANY]: Products match if they satisfy one or more of the conditions.}
 {- [`ALL]: Products match only if they satisfy all of the conditions.}} *)

type t = Types.collection_condition_match_type

let to_string : t -> string = function
  | `ANY -> "ANY"
  | `ALL -> "ALL"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ANY" -> `ANY
  | "ALL" -> `ALL
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CollectionConditionMatchType" ~dec:of_string
         ~enc:to_string Jsont.string))
