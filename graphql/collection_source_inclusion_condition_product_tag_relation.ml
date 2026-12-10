(** The enum [CollectionSourceInclusionConditionProductTagRelation].

The relationship between the product tag and the condition values.

{ul
 {- [`TAGGED_WITH]: The product is tagged with the specified value.}
 {- [`NOT_TAGGED_WITH]: The product is not tagged with the specified value.}} *)

type t = Types.collection_source_inclusion_condition_product_tag_relation

let to_string : t -> string = function
  | `TAGGED_WITH -> "TAGGED_WITH"
  | `NOT_TAGGED_WITH -> "NOT_TAGGED_WITH"
  | `Unknown s -> s

let of_string : string -> t = function
  | "TAGGED_WITH" -> `TAGGED_WITH
  | "NOT_TAGGED_WITH" -> `NOT_TAGGED_WITH
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CollectionSourceInclusionConditionProductTagRelation"
         ~dec:of_string ~enc:to_string Jsont.string))
