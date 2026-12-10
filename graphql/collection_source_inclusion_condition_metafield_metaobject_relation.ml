(** The enum [CollectionSourceInclusionConditionMetafieldMetaobjectRelation].

The relation for comparing metaobject metafield values.

{ul
 {- [`EQUALS]: The metaobject value equals the condition value.}} *)

type t =
  Types.collection_source_inclusion_condition_metafield_metaobject_relation

let to_string : t -> string = function `EQUALS -> "EQUALS" | `Unknown s -> s
let of_string : string -> t = function "EQUALS" -> `EQUALS | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map
         ~kind:"CollectionSourceInclusionConditionMetafieldMetaobjectRelation"
         ~dec:of_string ~enc:to_string Jsont.string))
