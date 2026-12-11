(** The object type [SellingPlanGroup].

A selling method that defines how products can be sold through purchase options like subscriptions, pre-orders, or try-before-you-buy. Groups one or more {{:https://shopify.dev/docs/api/storefront/current/objects/SellingPlan} [SellingPlan]} objects that share the same selling method and options.

The [SellingPlanGroup] acts as a container for one or more individual [SellingPlan] objects, enabling merchants to offer multiple options (like weekly or monthly deliveries) under one, unified category on a product page. *)

open Graphql_select

type t = Types.selling_plan_group

(** A display friendly name for the app that created the selling plan group. *)
let app_name : (string option, t) Selection.t =
  Field.scalar "appName" "String" Field.named Jsont.string

(** The name of the selling plan group. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** Represents the selling plan options available in the drop-down list in the storefront. For example, 'Delivery every week' or 'Delivery every 2 weeks' specifies the delivery frequency options for the product. *)
let options (sel : ('a, Types.selling_plan_group_option) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "options" "SellingPlanGroupOption"
    Field.(non_null (list (non_null named)))
    sel

(** A list of selling plans in a selling plan group. A selling plan is a representation of how products and variants can be sold and purchased. For example, an individual selling plan could be '6 weeks of prepaid granola, delivered weekly'.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let selling_plans ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.selling_plan_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "sellingPlans" "SellingPlanConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
      ]
    sel
