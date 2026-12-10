(** The object type [InventorySetQuantitiesPayload].

Return type for [inventorySetQuantities] mutation. *)

open Graphql_select

type t = Types.inventory_set_quantities_payload

(** The group of changes made by the operation. *)
let inventory_adjustment_group
    (sel : ('a, Types.inventory_adjustment_group) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "inventoryAdjustmentGroup" "InventoryAdjustmentGroup" Field.named
    sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors
    (sel : ('a, Types.inventory_set_quantities_user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "InventorySetQuantitiesUserError"
    Field.(non_null (list (non_null named)))
    sel
