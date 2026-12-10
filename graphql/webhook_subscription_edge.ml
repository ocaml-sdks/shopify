(** The object type [WebhookSubscriptionEdge].

An auto-generated type which holds one WebhookSubscription and a cursor during pagination. *)

open Graphql_select

type t = Types.webhook_subscription_edge

(** The position of each node in an array, used in {{:https://shopify.dev/api/usage/pagination-graphql} pagination}. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of WebhookSubscriptionEdge. *)
let node (sel : ('a, Types.webhook_subscription) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "node" "WebhookSubscription" Field.(non_null named) sel
