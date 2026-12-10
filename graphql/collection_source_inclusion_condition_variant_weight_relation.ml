(** The enum [CollectionSourceInclusionConditionVariantWeightRelation].

The relation for comparing variant weights.

{ul
 {- [`EQUALS]: The variant weight equals the specified value.}
 {- [`NOT_EQUALS]: The variant weight does not equal the specified value.}
 {- [`GREATER_THAN]: The variant weight is greater than the specified value.}
 {- [`LESS_THAN]: The variant weight is less than the specified value.}} *)

type t = Types.collection_source_inclusion_condition_variant_weight_relation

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
      (Jsont.map ~kind:"CollectionSourceInclusionConditionVariantWeightRelation"
         ~dec:of_string ~enc:to_string Jsont.string))
