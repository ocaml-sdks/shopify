(** The object type [ShopPlan].

The shop's billing plan and subscription details. Indicates the plan tier (such as Basic, Advanced, or Plus), whether the shop has a Shopify Plus subscription, and if it's a dev store for testing. *)

open Graphql_select

type t = Types.shop_plan

(** Whether the shop is a partner development shop for testing purposes. *)
let partner_development : (bool, t) Selection.t =
  Field.scalar "partnerDevelopment" "Boolean" Field.(non_null named) Jsont.bool

(** The public display name of the shop's billing plan. Possible values are: Advanced, Agentic, Agentic Enterprise, Basic, Development, Grow, Inactive, Lite, Other, Paused, Plus, Plus Trial, Retail, Shop Component, Shop Component Plus, Staff Business, Starter, and Trial. *)
let public_display_name : (string, t) Selection.t =
  Field.scalar "publicDisplayName" "String" Field.(non_null named) Jsont.string

(** Whether the shop has a Shopify Plus subscription. *)
let shopify_plus : (bool, t) Selection.t =
  Field.scalar "shopifyPlus" "Boolean" Field.(non_null named) Jsont.bool
