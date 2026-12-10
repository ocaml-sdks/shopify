(** The enum [CollectionSourceExclusionConditionProductTypeRelation].

The relation for comparing product types in exclusion conditions.

{ul
 {- [`EQUALS]: The product type equals the specified value.}
 {- [`CONTAINS]: The product type contains the specified value.}} *)

type t = Types.collection_source_exclusion_condition_product_type_relation

let to_string : t -> string = function
  | `EQUALS -> "EQUALS"
  | `CONTAINS -> "CONTAINS"
  | `Unknown s -> s

let of_string : string -> t = function
  | "EQUALS" -> `EQUALS
  | "CONTAINS" -> `CONTAINS
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CollectionSourceExclusionConditionProductTypeRelation"
         ~dec:of_string ~enc:to_string Jsont.string))
