(** The enum [MetafieldDefinitionConstraintStatus].

Metafield definition constraint criteria to filter metafield definitions by.

{ul
 {- [`CONSTRAINED_AND_UNCONSTRAINED]: Returns both constrained and unconstrained metafield definitions.}
 {- [`CONSTRAINED_ONLY]: Only returns metafield definitions that are constrained to a resource subtype.}
 {- [`UNCONSTRAINED_ONLY]: Only returns metafield definitions that are not constrained to a resource subtype.}} *)

type t = Types.metafield_definition_constraint_status

let to_string : t -> string = function
  | `CONSTRAINED_AND_UNCONSTRAINED -> "CONSTRAINED_AND_UNCONSTRAINED"
  | `CONSTRAINED_ONLY -> "CONSTRAINED_ONLY"
  | `UNCONSTRAINED_ONLY -> "UNCONSTRAINED_ONLY"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CONSTRAINED_AND_UNCONSTRAINED" -> `CONSTRAINED_AND_UNCONSTRAINED
  | "CONSTRAINED_ONLY" -> `CONSTRAINED_ONLY
  | "UNCONSTRAINED_ONLY" -> `UNCONSTRAINED_ONLY
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MetafieldDefinitionConstraintStatus" ~dec:of_string
         ~enc:to_string Jsont.string))
