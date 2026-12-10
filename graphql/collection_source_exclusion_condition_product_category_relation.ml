(** The enum [CollectionSourceExclusionConditionProductCategoryRelation].

The relation for comparing product categories in exclusion conditions.

{ul
 {- [`EQUALS]: The product category equals the specified value.}} *)

type t = Types.collection_source_exclusion_condition_product_category_relation

let to_string : t -> string = function `EQUALS -> "EQUALS" | `Unknown s -> s
let of_string : string -> t = function "EQUALS" -> `EQUALS | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map
         ~kind:"CollectionSourceExclusionConditionProductCategoryRelation"
         ~dec:of_string ~enc:to_string Jsont.string))
