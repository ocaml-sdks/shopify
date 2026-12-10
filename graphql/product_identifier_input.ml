(** The input object [ProductIdentifierInput].

The input fields for identifying a product. *)

open Graphql_select

type t = Types.product_identifier_input

(** [make ()] is the input object with the fields given.

{ul
 {- [id]: The ID of the product.}
 {- [custom_id]: The {{:https://shopify.dev/docs/apps/build/custom-data/metafields/working-with-custom-ids} custom ID} of the product.}
 {- [handle]: The handle of the product.}} *)
let make ?id ?custom_id ?handle () : t =
  Input.make
    [
      Input.opt "id" Id.jsont id;
      Input.opt "customId" Input.jsont
        (custom_id : Types.unique_metafield_value_input option);
      Input.opt "handle" Jsont.string handle;
    ]

(** [clear_id t] is [t] with [id] set to [null]. *)
let clear_id (t : t) : t = Input.clear "id" t

(** [clear_custom_id t] is [t] with [customId] set to [null]. *)
let clear_custom_id (t : t) : t = Input.clear "customId" t

(** [clear_handle t] is [t] with [handle] set to [null]. *)
let clear_handle (t : t) : t = Input.clear "handle" t
