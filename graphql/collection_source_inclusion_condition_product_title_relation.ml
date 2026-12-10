(** The enum [CollectionSourceInclusionConditionProductTitleRelation].

The relationship between the product title and the condition values.

{ul
 {- [`EQUALS]: The product title equals the specified value.}
 {- [`NOT_EQUALS]: The product title does not equal the specified value.}
 {- [`CONTAINS]: The product title contains the specified value.}
 {- [`DOES_NOT_CONTAIN]: The product title does not contain the specified value.}
 {- [`STARTS_WITH]: The product title starts with the specified value.}
 {- [`ENDS_WITH]: The product title ends with the specified value.}} *)

type t = Types.collection_source_inclusion_condition_product_title_relation

let to_string : t -> string = function
  | `EQUALS -> "EQUALS"
  | `NOT_EQUALS -> "NOT_EQUALS"
  | `CONTAINS -> "CONTAINS"
  | `DOES_NOT_CONTAIN -> "DOES_NOT_CONTAIN"
  | `STARTS_WITH -> "STARTS_WITH"
  | `ENDS_WITH -> "ENDS_WITH"
  | `Unknown s -> s

let of_string : string -> t = function
  | "EQUALS" -> `EQUALS
  | "NOT_EQUALS" -> `NOT_EQUALS
  | "CONTAINS" -> `CONTAINS
  | "DOES_NOT_CONTAIN" -> `DOES_NOT_CONTAIN
  | "STARTS_WITH" -> `STARTS_WITH
  | "ENDS_WITH" -> `ENDS_WITH
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CollectionSourceInclusionConditionProductTitleRelation"
         ~dec:of_string ~enc:to_string Jsont.string))
