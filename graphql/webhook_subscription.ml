(** The object type [WebhookSubscription].

A webhook subscription is a persisted data object created by an app using the REST Admin API or GraphQL Admin API. It describes the topic that the app wants to receive, and a destination where Shopify should send webhooks of the specified topic. When an event for a given topic occurs, the webhook subscription sends a relevant payload to the destination. Learn more about the {{:https://shopify.dev/apps/webhooks} webhooks system}. *)

open Graphql_select

type t = Types.webhook_subscription

(** The date and time when the webhook subscription was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** A constraint specified using search syntax that ensures only webhooks that match the specified filter are emitted. See our {{:https://shopify.dev/docs/apps/build/webhooks/customize/filters} guide on filters} for more details. *)
let filter : (string option, t) Selection.t =
  Field.scalar "filter" "String" Field.named Jsont.string

(** The format in which the webhook subscription should send the data. *)
let format : (Types.webhook_subscription_format, t) Selection.t =
  Field.scalar "format" "WebhookSubscriptionFormat"
    Field.(non_null named)
    Webhook_subscription_format.jsont

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The list of fields to be included in the webhook subscription. Only the fields specified will be included in the webhook payload. If null, then all fields will be included. Learn more about {{:https://shopify.dev/docs/apps/build/webhooks/customize/modify-payloads} modifying webhook payloads}. *)
let include_fields : (string list, t) Selection.t =
  Field.scalar "includeFields" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** The list of namespaces for any metafields that should be included in the webhook subscription. *)
let metafield_namespaces : (string list, t) Selection.t =
  Field.scalar "metafieldNamespaces" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** A human-readable name for the webhook subscription. *)
let name : (string option, t) Selection.t =
  Field.scalar "name" "String" Field.named Jsont.string

(** The type of event that triggers the webhook. The topic determines when the webhook subscription sends a webhook, as well as what class of data object that webhook contains. *)
let topic : (Types.webhook_subscription_topic, t) Selection.t =
  Field.scalar "topic" "WebhookSubscriptionTopic"
    Field.(non_null named)
    Webhook_subscription_topic.jsont

(** The date and time when the webhook subscription was updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The URI to which the webhook subscription will send events. *)
let uri : (string, t) Selection.t =
  Field.scalar "uri" "String" Field.(non_null named) Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [WebhookSubscription] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"WebhookSubscription" sel ids
