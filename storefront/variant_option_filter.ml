(** The input object [VariantOptionFilter].

The input fields for a filter used to view a subset of products in a collection matching a specific variant option. *)

open Graphql_select

type t = Types.variant_option_filter

(** [make ()] is the input object with the fields given.

{ul
 {- [name]: The name of the variant option to filter on.}
 {- [value]: The value of the variant option to filter on.}} *)
let make ~name ~value () : t =
  Input.make
    [
      Input.field "name" Jsont.string name;
      Input.field "value" Jsont.string value;
    ]
