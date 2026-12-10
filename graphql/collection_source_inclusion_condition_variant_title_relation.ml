(** The enum [CollectionSourceInclusionConditionVariantTitleRelation].

The relation for comparing variant titles.

{ul
 {- [`EQUALS]: The variant title equals the specified value.}
 {- [`NOT_EQUALS]: The variant title does not equal the specified value.}
 {- [`STARTS_WITH]: The variant title starts with the specified value.}
 {- [`ENDS_WITH]: The variant title ends with the specified value.}
 {- [`CONTAINS]: The variant title contains the specified value.}
 {- [`DOES_NOT_CONTAIN]: The variant title does not contain the specified value.}} *)

type t = Types.collection_source_inclusion_condition_variant_title_relation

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
      (Jsont.map ~kind:"CollectionSourceInclusionConditionVariantTitleRelation"
         ~dec:of_string ~enc:to_string Jsont.string))
