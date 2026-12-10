(** The object type [FulfillmentOrderSupportedAction].

One of the actions that the fulfillment order supports in its current state. *)

open Graphql_select

type t = Types.fulfillment_order_supported_action

(** The action value. *)
let action : (Types.fulfillment_order_action, t) Selection.t =
  Field.scalar "action" "FulfillmentOrderAction"
    Field.(non_null named)
    Fulfillment_order_action.jsont

(** The external URL to be used to initiate the fulfillment process outside Shopify. Applicable only when the [action] value is [EXTERNAL]. *)
let external_url : (Types.url option, t) Selection.t =
  Field.scalar "externalUrl" "URL" Field.named Url.jsont
