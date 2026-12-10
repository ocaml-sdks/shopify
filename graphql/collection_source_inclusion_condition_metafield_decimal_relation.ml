(** The enum [CollectionSourceInclusionConditionMetafieldDecimalRelation].

The relation for comparing decimal metafield values.

{ul
 {- [`EQUALS]: The metafield value equals the specified value.}
 {- [`GREATER_THAN]: The metafield value is greater than the specified value.}
 {- [`LESS_THAN]: The metafield value is less than the specified value.}} *)

type t = Types.collection_source_inclusion_condition_metafield_decimal_relation

let to_string : t -> string = function
  | `EQUALS -> "EQUALS"
  | `GREATER_THAN -> "GREATER_THAN"
  | `LESS_THAN -> "LESS_THAN"
  | `Unknown s -> s

let of_string : string -> t = function
  | "EQUALS" -> `EQUALS
  | "GREATER_THAN" -> `GREATER_THAN
  | "LESS_THAN" -> `LESS_THAN
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map
         ~kind:"CollectionSourceInclusionConditionMetafieldDecimalRelation"
         ~dec:of_string ~enc:to_string Jsont.string))
