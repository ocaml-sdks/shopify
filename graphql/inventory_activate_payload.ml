(** The object type [InventoryActivatePayload].

Return type for [inventoryActivate] mutation. *)

open Graphql_select

type t = Types.inventory_activate_payload

(** The inventory level that was activated. *)
let inventory_level (sel : ('a, Types.inventory_level) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "inventoryLevel" "InventoryLevel" Field.named sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel
