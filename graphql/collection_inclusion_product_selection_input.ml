(** The input object [CollectionInclusionProductSelectionInput].

The input fields for selecting specific products to include in a collection. *)

open Graphql_select

type t = Types.collection_inclusion_product_selection_input

(** [make ()] is the input object with the fields given.

{ul
 {- [product_id]: The ID of the product to include in the collection.}
 {- [variant_ids]: The IDs of the product variants to include in the collection.}} *)
let make ~product_id ?variant_ids () : t =
  Input.make
    [
      Input.field "productId" Id.jsont product_id;
      Input.opt "variantIds" (Jsont.list Id.jsont) variant_ids;
    ]

(** [clear_variant_ids t] is [t] with [variantIds] set to [null]. *)
let clear_variant_ids (t : t) : t = Input.clear "variantIds" t
