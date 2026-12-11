(** The object type [CartSelectedDeliveryOptionsUpdatePayload].

Return type for [cartSelectedDeliveryOptionsUpdate] mutation. *)

open Graphql_select

type t = Types.cart_selected_delivery_options_update_payload

(** The updated cart. *)
let cart (sel : ('a, Types.cart) Selection.t) : ('a option, t) Selection.t =
  Field.obj "cart" "Cart" Field.named sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.cart_user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "CartUserError"
    Field.(non_null (list (non_null named)))
    sel

(** A list of warnings that occurred during the mutation. *)
let warnings (sel : ('a, Types.cart_warning) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "warnings" "CartWarning"
    Field.(non_null (list (non_null named)))
    sel
