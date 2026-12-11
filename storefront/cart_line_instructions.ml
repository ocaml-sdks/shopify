(** The object type [CartLineInstructions].

Represents instructions for a cart line item. *)

open Graphql_select

type t = Types.cart_line_instructions

(** Whether the line item can be removed from the cart. *)
let can_remove : (bool, t) Selection.t =
  Field.scalar "canRemove" "Boolean" Field.(non_null named) Jsont.bool

(** Whether the line item quantity can be updated. *)
let can_update_quantity : (bool, t) Selection.t =
  Field.scalar "canUpdateQuantity" "Boolean" Field.(non_null named) Jsont.bool
