(** The object type [WebhookSubscriptionConnection].

An auto-generated type for paginating through multiple WebhookSubscriptions. *)

open Graphql_select

type t = Types.webhook_subscription_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** The connection between the node and its parent. Each edge contains a minimum of the edge's cursor and the node. *)
let edges (sel : ('a, Types.webhook_subscription_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "WebhookSubscriptionEdge"
    Field.(non_null (list (non_null named)))
    sel
