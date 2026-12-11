(** The object type [FulfillmentTrackingInfo].

Tracking information associated with the fulfillment. *)

open Graphql_select

type t = Types.fulfillment_tracking_info

(** The tracking number of the fulfillment. *)
let number : (string option, t) Selection.t =
  Field.scalar "number" "String" Field.named Jsont.string

(** The URL to track the fulfillment. *)
let url : (Types.url option, t) Selection.t =
  Field.scalar "url" "URL" Field.named Url.jsont
