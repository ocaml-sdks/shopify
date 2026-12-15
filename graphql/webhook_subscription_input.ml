(** The input object [WebhookSubscriptionInput].

The input fields for a webhook subscription. *)

open Graphql_select

type t = Types.webhook_subscription_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_format]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [format]: The format in which the webhook subscription should send the data.}
 {- [include_fields]: The list of fields to be included in the webhook subscription. Only the fields specified will be included in the webhook payload. If null, then all fields will be included. Learn more about {{:https://shopify.dev/docs/apps/build/webhooks/customize/modify_payloads} modifying webhook payloads}.}
 {- [filter]: A constraint specified using search syntax that ensures only webhooks that match the specified filter are emitted. See our {{:https://shopify.dev/docs/apps/build/webhooks/customize/filters} guide on filters} for more details.}
 {- [metafield_namespaces]: The list of namespaces for any metafields that should be included in the webhook subscription.}
 {- [metafields]: A list of identifiers specifying metafields to include in the webhook payload.}
 {- [name]: A human-readable name for the webhook subscription.}
 {- [uri]: The URI where the webhook subscription should send events. Supports an HTTPS URL, a Google Pub/Sub URI (pubsub://\{project-id\}:\{topic-id\}) or an Amazon EventBridge event source ARN.}} *)
let make ?format ?include_fields ?filter ?metafield_namespaces ?metafields ?name
    ?uri () : t =
  Input.make
    [
      Input.opt "format" Webhook_subscription_format.jsont format;
      Input.opt "includeFields" (Jsont.list Jsont.string) include_fields;
      Input.opt "filter" Jsont.string filter;
      Input.opt "metafieldNamespaces" (Jsont.list Jsont.string)
        metafield_namespaces;
      Input.opt "metafields" (Jsont.list Input.jsont)
        (metafields
          : Types.has_metafields_metafield_identifier_input list option);
      Input.opt "name" Jsont.string name;
      Input.opt "uri" Jsont.string uri;
    ]

(** [clear_format t] is [t] with the field [format] set to [null], whatever [make] gave it. This is not the same as leaving [~format] out of [make]: see {!make}. *)
let clear_format (t : t) : t = Input.clear "format" t

(** [clear_include_fields t] is [t] with the field [includeFields] set to [null], whatever [make] gave it. This is not the same as leaving [~include_fields] out of [make]: see {!make}. *)
let clear_include_fields (t : t) : t = Input.clear "includeFields" t

(** [clear_filter t] is [t] with the field [filter] set to [null], whatever [make] gave it. This is not the same as leaving [~filter] out of [make]: see {!make}. *)
let clear_filter (t : t) : t = Input.clear "filter" t

(** [clear_metafield_namespaces t] is [t] with the field [metafieldNamespaces] set to [null], whatever [make] gave it. This is not the same as leaving [~metafield_namespaces] out of [make]: see {!make}. *)
let clear_metafield_namespaces (t : t) : t = Input.clear "metafieldNamespaces" t

(** [clear_metafields t] is [t] with the field [metafields] set to [null], whatever [make] gave it. This is not the same as leaving [~metafields] out of [make]: see {!make}. *)
let clear_metafields (t : t) : t = Input.clear "metafields" t

(** [clear_name t] is [t] with the field [name] set to [null], whatever [make] gave it. This is not the same as leaving [~name] out of [make]: see {!make}. *)
let clear_name (t : t) : t = Input.clear "name" t

(** [clear_uri t] is [t] with the field [uri] set to [null], whatever [make] gave it. This is not the same as leaving [~uri] out of [make]: see {!make}. *)
let clear_uri (t : t) : t = Input.clear "uri" t
