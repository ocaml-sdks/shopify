(** The object type [ShopPolicyWithDefault].

A policy for the store that comes with a default value, such as a subscription policy. If the merchant hasn't configured a policy for their store, then the policy will return the default value. Otherwise, the policy will return the merchant-configured value. *)

open Graphql_select

type t = Types.shop_policy_with_default

(** The text of the policy. Maximum size: 64KB. *)
let body : (string, t) Selection.t =
  Field.scalar "body" "String" Field.(non_null named) Jsont.string

(** The handle of the policy. *)
let handle : (string, t) Selection.t =
  Field.scalar "handle" "String" Field.(non_null named) Jsont.string

(** The unique ID of the policy. A default policy doesn't have an ID. *)
let id : (t Id.t option, t) Selection.t =
  Field.scalar "id" "ID" Field.named Id.jsont

(** The title of the policy. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** Public URL to the policy. *)
let url : (Types.url, t) Selection.t =
  Field.scalar "url" "URL" Field.(non_null named) Url.jsont
