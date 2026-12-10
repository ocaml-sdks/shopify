(** The enum [CollectionSourceInclusionConditionProductVendorRelation].

The relation for comparing product vendors.

{ul
 {- [`EQUALS]: The product vendor equals the specified value.}
 {- [`NOT_EQUALS]: The product vendor does not equal the specified value.}
 {- [`STARTS_WITH]: The product vendor starts with the specified value.}
 {- [`ENDS_WITH]: The product vendor ends with the specified value.}
 {- [`CONTAINS]: The product vendor contains the specified value.}
 {- [`DOES_NOT_CONTAIN]: The product vendor does not contain the specified value.}} *)

type t = Types.collection_source_inclusion_condition_product_vendor_relation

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
      (Jsont.map ~kind:"CollectionSourceInclusionConditionProductVendorRelation"
         ~dec:of_string ~enc:to_string Jsont.string))
