(** The object type [FulfillmentCreatePayload].

Return type for [fulfillmentCreate] mutation. *)

open Graphql_select

type t = Types.fulfillment_create_payload

(** The created fulfillment. *)
let fulfillment (sel : ('a, Types.fulfillment) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "fulfillment" "Fulfillment" Field.named sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel
