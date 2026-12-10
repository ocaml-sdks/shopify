(** The input object [CollectionExclusionProductSelectionInput].

The input fields for selecting specific products to exclude from a collection. *)

open Graphql_select

type t = Types.collection_exclusion_product_selection_input

(** [make ()] is the input object with the fields given.

{ul
 {- [product_id]: The ID of the product to exclude from the collection.}} *)
let make ~product_id () : t =
  Input.make [ Input.field "productId" Id.jsont product_id ]
