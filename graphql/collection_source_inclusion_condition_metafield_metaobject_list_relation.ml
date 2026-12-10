(** The enum [CollectionSourceInclusionConditionMetafieldMetaobjectListRelation].

The relationship between the metaobject value and the condition values.

{ul
 {- [`INCLUDES]: Matches if the supplied metaobject value is equal to one or more of the values in the metafield's metaobject list.}} *)

type t =
  Types.collection_source_inclusion_condition_metafield_metaobject_list_relation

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
         ~kind:
           "CollectionSourceInclusionConditionMetafieldMetaobjectListRelation"
         ~dec:of_string ~enc:to_string Jsont.string))
