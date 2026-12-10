(** The enum [CollectionSourceInclusionConditionProductTypeRelation].

The relation for comparing product types.

{ul
 {- [`EQUALS]: The product type equals the specified value.}
 {- [`NOT_EQUALS]: The product type does not equal the specified value.}
 {- [`STARTS_WITH]: The product type starts with the specified value.}
 {- [`ENDS_WITH]: The product type ends with the specified value.}
 {- [`CONTAINS]: The product type contains the specified value.}
 {- [`DOES_NOT_CONTAIN]: The product type does not contain the specified value.}} *)

type t = Types.collection_source_inclusion_condition_product_type_relation

let to_string : t -> string = function
  | `EQUALS -> "EQUALS"
  | `NOT_EQUALS -> "NOT_EQUALS"
  | `STARTS_WITH -> "STARTS_WITH"
  | `ENDS_WITH -> "ENDS_WITH"
  | `CONTAINS -> "CONTAINS"
  | `DOES_NOT_CONTAIN -> "DOES_NOT_CONTAIN"
  | `Unknown s -> s

let of_string : string -> t = function
  | "EQUALS" -> `EQUALS
  | "NOT_EQUALS" -> `NOT_EQUALS
  | "STARTS_WITH" -> `STARTS_WITH
  | "ENDS_WITH" -> `ENDS_WITH
  | "CONTAINS" -> `CONTAINS
  | "DOES_NOT_CONTAIN" -> `DOES_NOT_CONTAIN
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CollectionSourceInclusionConditionProductTypeRelation"
         ~dec:of_string ~enc:to_string Jsont.string))
