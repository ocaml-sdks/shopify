(** The enum [CollectionSourceInclusionConditionMetafieldStringListRelation].

The relationship between the metafield value and the condition values.

{ul
 {- [`INCLUDES]: The metafield value includes the specified value.}} *)

type t =
  Types.collection_source_inclusion_condition_metafield_string_list_relation

let to_string : t -> string = function
  | `INCLUDES -> "INCLUDES"
  | `Unknown s -> s

let of_string : string -> t = function
  | "INCLUDES" -> `INCLUDES
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map
         ~kind:"CollectionSourceInclusionConditionMetafieldStringListRelation"
         ~dec:of_string ~enc:to_string Jsont.string))
