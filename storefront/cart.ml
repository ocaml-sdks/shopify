(** The object type [Cart].

A cart represents the merchandise that a buyer intends to purchase, and the estimated cost associated with the cart, throughout a customer's session.

Use the {{:https://shopify.dev/docs/api/storefront/current/objects/Cart#field-checkoutUrl} [checkoutUrl]} field to direct buyers to Shopify's web checkout to complete their purchase.

Learn more about {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/cart/manage} interacting with carts}. *)

open Graphql_select

type t = Types.cart

(** The gift cards that have been applied to the cart. *)
let applied_gift_cards (sel : ('a, Types.applied_gift_card) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "appliedGiftCards" "AppliedGiftCard"
    Field.(non_null (list (non_null named)))
    sel

(** An attribute associated with the cart.

{ul
 {- [key]: The key of the attribute.}} *)
let attribute ~key (sel : ('a, Types.attribute) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "attribute" "Attribute" Field.named
    ~args:[ Field.arg "key" "String!" Jsont.string key ]
    sel

(** The attributes associated with the cart. Attributes are represented as key-value pairs. *)
let attributes (sel : ('a, Types.attribute) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "attributes" "Attribute"
    Field.(non_null (list (non_null named)))
    sel

(** Information about the buyer that's interacting with the cart. *)
let buyer_identity (sel : ('a, Types.cart_buyer_identity) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "buyerIdentity" "CartBuyerIdentity" Field.(non_null named) sel

(** The URL of the checkout for the cart. *)
let checkout_url : (Types.url, t) Selection.t =
  Field.scalar "checkoutUrl" "URL" Field.(non_null named) Url.jsont

(** The estimated costs that the buyer will pay at checkout. The costs are subject to change and changes will be reflected at checkout. The [cost] field uses the [buyerIdentity] field to determine {{:https://shopify.dev/custom-storefronts/internationalization/international-pricing} international pricing}. *)
let cost (sel : ('a, Types.cart_cost) Selection.t) : ('a, t) Selection.t =
  Field.obj "cost" "CartCost" Field.(non_null named) sel

(** The date and time when the cart was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The delivery properties of the cart. *)
let delivery (sel : ('a, Types.cart_delivery) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "delivery" "CartDelivery" Field.(non_null named) sel

(** The delivery groups available for the cart, including its local pickup groups. A shipping group's address is based on the buyer identity default delivery address preference or the default address of the logged-in customer.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [with_carrier_rates]: Whether to include {{:https://help.shopify.com/en/manual/shipping/setting-up-and-managing-your-shipping/enabling-shipping-carriers} carrier-calculated delivery rates} in the response.

By default, only static shipping rates are returned. This argument requires mandatory usage of the {{:https://shopify.dev/docs/api/storefront#directives} [@defer] directive}.

For more information, refer to {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/defer#fetching-carrier-calculated-rates-for-the-cart-using-defer} fetching carrier-calculated rates for the cart using [@defer]}.}} *)
let delivery_groups ?first ?after ?last ?before ?reverse ?with_carrier_rates
    (sel : ('a, Types.cart_delivery_group_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "deliveryGroups" "CartDeliveryGroupConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "withCarrierRates" "Boolean" Jsont.bool with_carrier_rates;
      ]
    sel

include (
  struct
    let discount_allocations
        (sel : ('a, Types.cart_discount_allocation) Selection.t) :
        ('a list, t) Selection.t =
      Field.obj "discountAllocations" "CartDiscountAllocation"
        Field.(non_null (list (non_null named)))
        sel
  end :
    sig
      val discount_allocations :
        ('a, Types.cart_discount_allocation) Selection.t ->
        ('a list, t) Selection.t
      [@@ocaml.deprecated
        "Use `cart.lines[].discountAllocations(lineLevelOnly: false)` and \
         `cart.deliveryGroups[].discountAllocations` instead."]
      (** The discounts that have been applied to the entire cart. *)
    end)

(** The discount applications applied to the cart. *)
let discount_applications
    (sel : ('a, Types.base_cart_discount_application) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "discountApplications" "BaseCartDiscountApplication"
    Field.(non_null (list (non_null named)))
    sel

(** The case-insensitive discount codes that the customer added at checkout. *)
let discount_codes (sel : ('a, Types.cart_discount_code) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "discountCodes" "CartDiscountCode"
    Field.(non_null (list (non_null named)))
    sel

include (
  struct
    let estimated_cost (sel : ('a, Types.cart_estimated_cost) Selection.t) :
        ('a, t) Selection.t =
      Field.obj "estimatedCost" "CartEstimatedCost" Field.(non_null named) sel
  end :
    sig
      val estimated_cost :
        ('a, Types.cart_estimated_cost) Selection.t -> ('a, t) Selection.t
      [@@ocaml.deprecated "Use `cost` instead."]
      (** The estimated costs that the buyer will pay at checkout. The estimated costs are subject to change and changes will be reflected at checkout. The [estimatedCost] field uses the [buyerIdentity] field to determine {{:https://shopify.dev/custom-storefronts/internationalization/international-pricing} international pricing}. *)
    end)

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** A list of lines containing information about the items the customer intends to purchase.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let lines ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.base_cart_line_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "lines" "BaseCartLineConnection"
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

(** A note that's associated with the cart. For example, the note can be a personalized message to the buyer. *)
let note : (string option, t) Selection.t =
  Field.scalar "note" "String" Field.named Jsont.string

(** The total number of items in the cart. *)
let total_quantity : (int, t) Selection.t =
  Field.scalar "totalQuantity" "Int" Field.(non_null named) Scalar.small_int

(** The date and time when the cart was updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [delivery_groups] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [with_carrier_rates]: Whether to include {{:https://help.shopify.com/en/manual/shipping/setting-up-and-managing-your-shipping/enabling-shipping-carriers} carrier-calculated delivery rates} in the response.

By default, only static shipping rates are returned. This argument requires mandatory usage of the {{:https://shopify.dev/docs/api/storefront#directives} [@defer] directive}.

For more information, refer to {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/defer#fetching-carrier-calculated-rates-for-the-cart-using-defer} fetching carrier-calculated rates for the cart using [@defer]}.}} *)
let delivery_groups_paged ?first ?after ?reverse ?with_carrier_rates
    (sel : ('a, Types.cart_delivery_group) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Cart"
    (fun after ->
      delivery_groups ?first ?after ?reverse ?with_carrier_rates
        (Connection.page sel))
    after

(** [lines] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let lines_paged ?first ?after ?reverse
    (sel : ('a, Types.base_cart_line) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"Cart"
    (fun after -> lines ?first ?after ?reverse (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Cart] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Cart" sel ids
