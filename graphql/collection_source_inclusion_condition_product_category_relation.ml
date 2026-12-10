(** The enum [CollectionSourceInclusionConditionProductCategoryRelation].

The relation for comparing product category IDs.

{ul
 {- [`EQUALS]: The product category ID equals the specified value.}
 {- [`NOT_EQUALS]: The product category ID does not equal the specified value.}} *)

type t = Types.collection_source_inclusion_condition_product_category_relation

let to_string : t -> string = function
  | `EQUALS -> "EQUALS"
  | `NOT_EQUALS -> "NOT_EQUALS"
  | `Unknown s -> s

let of_string : string -> t = function
  | "EQUALS" -> `EQUALS
  | "NOT_EQUALS" -> `NOT_EQUALS
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map
         ~kind:"CollectionSourceInclusionConditionProductCategoryRelation"
         ~dec:of_string ~enc:to_string Jsont.string))
