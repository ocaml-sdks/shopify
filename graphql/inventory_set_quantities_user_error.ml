(** The object type [InventorySetQuantitiesUserError].

An error that occurs during the execution of [InventorySetQuantities]. *)

open Graphql_select

type t = Types.inventory_set_quantities_user_error

(** The error code. *)
let code :
    (Types.inventory_set_quantities_user_error_code option, t) Selection.t =
  Field.scalar "code" "InventorySetQuantitiesUserErrorCode" Field.named
    Inventory_set_quantities_user_error_code.jsont

(** The path to the input field that caused the error. *)
let field : (string list option, t) Selection.t =
  Field.scalar "field" "String" Field.(list (non_null named)) Jsont.string

(** The error message. *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string
