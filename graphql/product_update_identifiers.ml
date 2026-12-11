(** The input object [ProductUpdateIdentifiers], which takes exactly one of its fields (@oneOf): a function for each builds it.

The input fields required to identify a product for update. *)

open Graphql_select

type t = Types.product_update_identifiers

(** [id v] is the input object whose one field is [id], set to [v].

ID of product to update. *)
let id (v : _ Id.t) : t = Input.make [ Input.field "id" Id.jsont v ]

(** [handle v] is the input object whose one field is [handle], set to [v].

Handle of product to update. *)
let handle (v : string) : t = Input.make [ Input.field "handle" Jsont.string v ]

(** [custom_id v] is the input object whose one field is [customId], set to [v].

Custom ID of product to update. *)
let custom_id (v : Types.unique_metafield_value_input) : t =
  Input.make [ Input.field "customId" Input.jsont v ]
