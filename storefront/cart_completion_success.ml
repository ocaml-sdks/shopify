(** The object type [CartCompletionSuccess].

A successful completion to checkout a cart and a created order. *)

open Graphql_select

type t = Types.cart_completion_success

(** The date and time when the job completed. *)
let completed_at : (Ptime.t option, t) Selection.t =
  Field.scalar "completedAt" "DateTime" Field.named Scalar.date_time

(** The ID of the cart completion attempt. *)
let id : (string, t) Selection.t =
  Field.scalar "id" "String" Field.(non_null named) Jsont.string

(** The ID of the order that's created in Shopify. *)
let order_id : (Types.any Id.t, t) Selection.t =
  Field.scalar "orderId" "ID" Field.(non_null named) Id.jsont

(** The URL of the order confirmation in Shopify. *)
let order_url : (Types.url, t) Selection.t =
  Field.scalar "orderUrl" "URL" Field.(non_null named) Url.jsont
