(** The object type [WebhookSubscriptionCreatePayload].

Return type for [webhookSubscriptionCreate] mutation. *)

open Graphql_select

type t = Types.webhook_subscription_create_payload

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel

(** The webhook subscription that was created. *)
let webhook_subscription (sel : ('a, Types.webhook_subscription) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "webhookSubscription" "WebhookSubscription" Field.named sel
