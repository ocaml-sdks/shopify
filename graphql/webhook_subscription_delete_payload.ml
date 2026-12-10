(** The object type [WebhookSubscriptionDeletePayload].

Return type for [webhookSubscriptionDelete] mutation. *)

open Graphql_select

type t = Types.webhook_subscription_delete_payload

(** The ID of the deleted webhook subscription. *)
let deleted_webhook_subscription_id : (Types.any Id.t option, t) Selection.t =
  Field.scalar "deletedWebhookSubscriptionId" "ID" Field.named Id.jsont

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel
