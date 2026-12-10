(** The enum [CollectionSourceInclusionConditionMetafieldStringRelation].

The relationship between the metafield value and the condition values.

{ul
 {- [`EQUALS]: The metafield value equals the specified value.}} *)

type t = Types.collection_source_inclusion_condition_metafield_string_relation

let to_string : t -> string = function `EQUALS -> "EQUALS" | `Unknown s -> s
let of_string : string -> t = function "EQUALS" -> `EQUALS | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map
         ~kind:"CollectionSourceInclusionConditionMetafieldStringRelation"
         ~dec:of_string ~enc:to_string Jsont.string))
