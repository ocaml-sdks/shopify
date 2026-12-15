(** The input object [CollectionInclusionProductSelectionInput].

The input fields for selecting specific products to include in a collection. *)

open Graphql_select

type t = Types.collection_inclusion_product_selection_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~product_id () |> clear_variant_ids]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [product_id]: The ID of the product to include in the collection.}
 {- [variant_ids]: The IDs of the product variants to include in the collection.}} *)
let make ~product_id ?variant_ids () : t =
  Input.make
    [
      Input.field "productId" Id.jsont product_id;
      Input.opt "variantIds" (Jsont.list Id.jsont) variant_ids;
    ]

(** [clear_variant_ids t] is [t] with the field [variantIds] set to [null], whatever [make] gave it. This is not the same as leaving [~variant_ids] out of [make]: see {!make}. *)
let clear_variant_ids (t : t) : t = Input.clear "variantIds" t
