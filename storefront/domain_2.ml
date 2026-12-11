(** The object type [Domain].

A web address associated with a shop. The {{:https://shopify.dev/docs/api/storefront/current/objects/Shop} [Shop]} object's {{:https://shopify.dev/docs/api/storefront/current/objects/Shop#field-Shop.fields.primaryDomain} [primaryDomain]} field returns this to identify the shop's online store URL. *)

open Graphql_select

type t = Types.domain

(** The host name of the domain (eg: [example.com]). *)
let host : (string, t) Selection.t =
  Field.scalar "host" "String" Field.(non_null named) Jsont.string

(** Whether SSL is enabled or not. *)
let ssl_enabled : (bool, t) Selection.t =
  Field.scalar "sslEnabled" "Boolean" Field.(non_null named) Jsont.bool

(** The URL of the domain (eg: [https://example.com]). *)
let url : (Types.url, t) Selection.t =
  Field.scalar "url" "URL" Field.(non_null named) Url.jsont
