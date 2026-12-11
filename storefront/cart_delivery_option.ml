(** The object type [CartDeliveryOption].

A shipping or delivery choice available to customers during checkout. Each option includes a title, estimated cost, and delivery method type such as shipping or local pickup.

Returned by the {{:https://shopify.dev/docs/api/storefront/current/objects/CartDeliveryGroup} [CartDeliveryGroup]} object's {{:https://shopify.dev/docs/api/storefront/current/objects/CartDeliveryGroup#field-CartDeliveryGroup.fields.deliveryOptions} [deliveryOptions]} field and {{:https://shopify.dev/docs/api/storefront/current/objects/CartDeliveryGroup#field-CartDeliveryGroup.fields.selectedDeliveryOption} [selectedDeliveryOption]} field. *)

open Graphql_select

type t = Types.cart_delivery_option

(** The code of the delivery option. *)
let code : (string option, t) Selection.t =
  Field.scalar "code" "String" Field.named Jsont.string

(** The method for the delivery option. *)
let delivery_method_type : (Types.delivery_method_type, t) Selection.t =
  Field.scalar "deliveryMethodType" "DeliveryMethodType"
    Field.(non_null named)
    Delivery_method_type.jsont

(** The description of the delivery option. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The estimated cost for the delivery option. *)
let estimated_cost (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "estimatedCost" "MoneyV2" Field.(non_null named) sel

(** The unique identifier of the delivery option. *)
let handle : (string, t) Selection.t =
  Field.scalar "handle" "String" Field.(non_null named) Jsont.string

(** The title of the delivery option. *)
let title : (string option, t) Selection.t =
  Field.scalar "title" "String" Field.named Jsont.string
