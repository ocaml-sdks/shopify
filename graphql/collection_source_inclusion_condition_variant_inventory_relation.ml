(** The enum [CollectionSourceInclusionConditionVariantInventoryRelation].

The relation for comparing variant inventory quantities.

{ul
 {- [`EQUALS]: The variant inventory equals the specified value.}
 {- [`GREATER_THAN]: The variant inventory is greater than the specified value.}
 {- [`LESS_THAN]: The variant inventory is less than the specified value.}} *)

type t = Types.collection_source_inclusion_condition_variant_inventory_relation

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
         ~kind:"CollectionSourceInclusionConditionVariantInventoryRelation"
         ~dec:of_string ~enc:to_string Jsont.string))
