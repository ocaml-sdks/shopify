(** The enum [CollectionSourceInclusionConditionVariantCompareAtPriceRelation].

The relation for comparing variant compare at prices.

{ul
 {- [`EQUALS]: The variant compare at price equals the specified value.}
 {- [`NOT_EQUALS]: The variant compare at price does not equal the specified value.}
 {- [`GREATER_THAN]: The variant compare at price is greater than the specified value.}
 {- [`LESS_THAN]: The variant compare at price is less than the specified value.}
 {- [`IS_SET]: The variant has a compare at price set (indicating a price reduction).}
 {- [`IS_NOT_SET]: The variant does not have a compare at price set.}} *)

type t =
  Types.collection_source_inclusion_condition_variant_compare_at_price_relation

let to_string : t -> string = function
  | `EQUALS -> "EQUALS"
  | `NOT_EQUALS -> "NOT_EQUALS"
  | `GREATER_THAN -> "GREATER_THAN"
  | `LESS_THAN -> "LESS_THAN"
  | `IS_SET -> "IS_SET"
  | `IS_NOT_SET -> "IS_NOT_SET"
  | `Unknown s -> s

let of_string : string -> t = function
  | "EQUALS" -> `EQUALS
  | "NOT_EQUALS" -> `NOT_EQUALS
  | "GREATER_THAN" -> `GREATER_THAN
  | "LESS_THAN" -> `LESS_THAN
  | "IS_SET" -> `IS_SET
  | "IS_NOT_SET" -> `IS_NOT_SET
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map
         ~kind:"CollectionSourceInclusionConditionVariantCompareAtPriceRelation"
         ~dec:of_string ~enc:to_string Jsont.string))
