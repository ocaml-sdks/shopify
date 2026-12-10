(** The enum [CollectionSourceInclusionConditionVariantPriceRelation].

The relation for comparing variant prices.

{ul
 {- [`EQUALS]: The variant price equals the specified value.}
 {- [`NOT_EQUALS]: The variant price does not equal the specified value.}
 {- [`GREATER_THAN]: The variant price is greater than the specified value.}
 {- [`LESS_THAN]: The variant price is less than the specified value.}} *)

type t = Types.collection_source_inclusion_condition_variant_price_relation

let to_string : t -> string = function
  | `EQUALS -> "EQUALS"
  | `NOT_EQUALS -> "NOT_EQUALS"
  | `GREATER_THAN -> "GREATER_THAN"
  | `LESS_THAN -> "LESS_THAN"
  | `Unknown s -> s

let of_string : string -> t = function
  | "EQUALS" -> `EQUALS
  | "NOT_EQUALS" -> `NOT_EQUALS
  | "GREATER_THAN" -> `GREATER_THAN
  | "LESS_THAN" -> `LESS_THAN
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CollectionSourceInclusionConditionVariantPriceRelation"
         ~dec:of_string ~enc:to_string Jsont.string))
