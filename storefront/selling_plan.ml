(** The object type [SellingPlan].

Represents deferred or recurring purchase options for {{:https://shopify.dev/docs/api/storefront/current/objects/Product} products} and {{:https://shopify.dev/docs/api/storefront/current/objects/ProductVariant} product variants}, such as subscriptions, pre-orders, or try-before-you-buy. Each selling plan belongs to a {{:https://shopify.dev/docs/api/storefront/current/objects/SellingPlanGroup} [SellingPlanGroup]} and defines billing, pricing, inventory, and delivery policies. *)

open Graphql_select

type t = Types.selling_plan

(** The billing policy for the selling plan. *)
let billing_policy (sel : ('a, Types.selling_plan_billing_policy) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "billingPolicy" "SellingPlanBillingPolicy" Field.named sel

(** The initial payment due for the purchase. *)
let checkout_charge (sel : ('a, Types.selling_plan_checkout_charge) Selection.t)
    : ('a, t) Selection.t =
  Field.obj "checkoutCharge" "SellingPlanCheckoutCharge"
    Field.(non_null named)
    sel

(** The delivery policy for the selling plan. *)
let delivery_policy (sel : ('a, Types.selling_plan_delivery_policy) Selection.t)
    : ('a option, t) Selection.t =
  Field.obj "deliveryPolicy" "SellingPlanDeliveryPolicy" Field.named sel

(** The description of the selling plan. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** A {{:https://shopify.dev/docs/apps/build/custom-data} custom field}, including its [namespace] and [key], that's associated with a Shopify resource for the purposes of adding and storing additional information.

{ul
 {- [namespace]: The container the metafield belongs to. If omitted, the app-reserved namespace will be used.}
 {- [key]: The identifier for the metafield.}} *)
let metafield ?namespace ~key (sel : ('a, Types.metafield) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "metafield" "Metafield" Field.named
    ~args:
      [
        Field.opt "namespace" "String" Jsont.string namespace;
        Field.arg "key" "String!" Jsont.string key;
      ]
    sel

(** A list of {{:/docs/apps/build/custom-data} custom fields} that a merchant associates with a Shopify resource.

{ul
 {- [identifiers]: The list of metafields to retrieve by namespace and key.

The input must not contain more than [250] values.}} *)
let metafields ~(identifiers : Types.has_metafields_identifier list)
    (sel : ('a, Types.metafield) Selection.t) : ('a option list, t) Selection.t
    =
  Field.obj "metafields" "Metafield"
    Field.(non_null (list named))
    ~args:
      [
        Field.arg "identifiers" "[HasMetafieldsIdentifier!]!"
          (Jsont.list Input.jsont) identifiers;
      ]
    sel

(** The name of the selling plan. For example, '6 weeks of prepaid granola, delivered weekly'. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The selling plan options available in the drop-down list in the storefront. For example, 'Delivery every week' or 'Delivery every 2 weeks' specifies the delivery frequency options for the product. Individual selling plans contribute their options to the associated selling plan group. For example, a selling plan group might have an option called [option1: Delivery every]. One selling plan in that group could contribute [option1: 2 weeks] with the pricing for that option, and another selling plan could contribute [option1: 4 weeks], with different pricing. *)
let options (sel : ('a, Types.selling_plan_option) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "options" "SellingPlanOption"
    Field.(non_null (list (non_null named)))
    sel

(** The price adjustments that a selling plan makes when a variant is purchased with a selling plan. *)
let price_adjustments
    (sel : ('a, Types.selling_plan_price_adjustment) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "priceAdjustments" "SellingPlanPriceAdjustment"
    Field.(non_null (list (non_null named)))
    sel

(** Whether purchasing the selling plan will result in multiple deliveries. *)
let recurring_deliveries : (bool, t) Selection.t =
  Field.scalar "recurringDeliveries" "Boolean" Field.(non_null named) Jsont.bool
