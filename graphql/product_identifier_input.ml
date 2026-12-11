(** The input object [ProductIdentifierInput], which takes exactly one of its fields (@oneOf): a function for each builds it.

The input fields for identifying a product. *)

open Graphql_select

type t = Types.product_identifier_input

(** [id v] is the input object whose one field is [id], set to [v].

The ID of the product. *)
let id (v : _ Id.t) : t = Input.make [ Input.field "id" Id.jsont v ]

(** [custom_id v] is the input object whose one field is [customId], set to [v].

The {{:https://shopify.dev/docs/apps/build/custom-data/metafields/working-with-custom-ids} custom ID} of the product. *)
let custom_id (v : Types.unique_metafield_value_input) : t =
  Input.make [ Input.field "customId" Input.jsont v ]

(** [handle v] is the input object whose one field is [handle], set to [v].

The handle of the product. *)
let handle (v : string) : t = Input.make [ Input.field "handle" Jsont.string v ]
