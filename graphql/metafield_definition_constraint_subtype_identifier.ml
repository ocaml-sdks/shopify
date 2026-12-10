(** The input object [MetafieldDefinitionConstraintSubtypeIdentifier].

The input fields used to identify a subtype of a resource for the purposes of metafield definition constraints. *)

open Graphql_select

type t = Types.metafield_definition_constraint_subtype_identifier

(** [make ()] is the input object with the fields given.

{ul
 {- [key]: The category of the resource subtype.}
 {- [value]: The specific subtype value within the identified subtype category.}} *)
let make ~key ~value () : t =
  Input.make
    [
      Input.field "key" Jsont.string key; Input.field "value" Jsont.string value;
    ]
