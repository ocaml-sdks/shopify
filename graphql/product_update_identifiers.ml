(** The input object [ProductUpdateIdentifiers].

The input fields required to identify a product for update. *)

open Graphql_select

type t = Types.product_update_identifiers

(** [make ()] is the input object with the fields given.

{ul
 {- [id]: ID of product to update.}
 {- [handle]: Handle of product to update.}
 {- [custom_id]: Custom ID of product to update.}} *)
let make ?id ?handle ?custom_id () : t =
  Input.make
    [
      Input.opt "id" Id.jsont id;
      Input.opt "handle" Jsont.string handle;
      Input.opt "customId" Input.jsont
        (custom_id : Types.unique_metafield_value_input option);
    ]

(** [clear_id t] is [t] with [id] set to [null]. *)
let clear_id (t : t) : t = Input.clear "id" t

(** [clear_handle t] is [t] with [handle] set to [null]. *)
let clear_handle (t : t) : t = Input.clear "handle" t

(** [clear_custom_id t] is [t] with [customId] set to [null]. *)
let clear_custom_id (t : t) : t = Input.clear "customId" t
