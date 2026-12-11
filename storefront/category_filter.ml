(** The input object [CategoryFilter].

A filter used to view a subset of products in a collection matching a specific category value. *)

open Graphql_select

type t = Types.category_filter

(** [make ()] is the input object with the fields given.

{ul
 {- [id]: The id of the category to filter on.}} *)
let make ~id () : t = Input.make [ Input.field "id" Jsont.string id ]
