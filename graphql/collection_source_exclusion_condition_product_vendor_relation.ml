(** The enum [CollectionSourceExclusionConditionProductVendorRelation].

The relation for comparing product vendors in exclusion conditions.

{ul
 {- [`EQUALS]: The product vendor equals the specified value.}
 {- [`CONTAINS]: The product vendor contains the specified value.}} *)

type t = Types.collection_source_exclusion_condition_product_vendor_relation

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
      (Jsont.map ~kind:"CollectionSourceExclusionConditionProductVendorRelation"
         ~dec:of_string ~enc:to_string Jsont.string))
