(** The object type [FulfillmentTrackingInfoUpdatePayload].

Return type for [fulfillmentTrackingInfoUpdate] mutation. *)

open Graphql_select

type t = Types.fulfillment_tracking_info_update_payload

(** The updated fulfillment with tracking information. *)
let fulfillment (sel : ('a, Types.fulfillment) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "fulfillment" "Fulfillment" Field.named sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel
