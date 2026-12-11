(** The object type [Shop].

The central configuration and settings hub for a Shopify store. Access business information, operational preferences, feature availability, and store-wide settings that control how the shop operates.

Includes core business details like the shop name, contact emails, billing address, and currency settings. The shop configuration determines customer account requirements, available sales channels, enabled features, payment settings, and policy documents. Also provides access to shop-level resources such as staff members, fulfillment services, navigation settings, and storefront access tokens. *)

open Graphql_select

type t = Types.shop

(** The date and time when the shop was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The three letter code for the currency that the shop sells in. *)
let currency_code : (Types.currency_code, t) Selection.t =
  Field.scalar "currencyCode" "CurrencyCode"
    Field.(non_null named)
    Currency_code.jsont

(** The shop owner's email address. Shopify will use this email address to communicate with the shop owner. *)
let email : (string, t) Selection.t =
  Field.scalar "email" "String" Field.(non_null named) Jsont.string

(** The shop's time zone as defined by the IANA. *)
let iana_timezone : (string, t) Selection.t =
  Field.scalar "ianaTimezone" "String" Field.(non_null named) Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The shop's .myshopify.com domain name. *)
let myshopify_domain : (string, t) Selection.t =
  Field.scalar "myshopifyDomain" "String" Field.(non_null named) Jsont.string

(** The shop's name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The shop's billing plan. *)
let plan (sel : ('a, Types.shop_plan) Selection.t) : ('a, t) Selection.t =
  Field.obj "plan" "ShopPlan" Field.(non_null named) sel

(** The primary domain of the shop's online store. *)
let primary_domain (sel : ('a, Types.domain) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "primaryDomain" "Domain" Field.(non_null named) sel

(** The date and time when the shop was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The URL of the shop's online store. *)
let url : (Types.url, t) Selection.t =
  Field.scalar "url" "URL" Field.(non_null named) Url.jsont

(** [lookup sel ids] is [sel] on the objects of type [Shop] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Shop" sel ids
