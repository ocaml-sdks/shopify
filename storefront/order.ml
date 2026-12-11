(** The object type [Order].

An order is a customer’s completed request to purchase one or more products from a shop. An order is created when a customer completes the checkout process, during which time they provides an email address, billing address and payment information. *)

open Graphql_select

type t = Types.order

(** The address associated with the payment method. *)
let billing_address (sel : ('a, Types.mailing_address) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "billingAddress" "MailingAddress" Field.named sel

(** The reason for the order's cancellation. Returns [null] if the order wasn't canceled. *)
let cancel_reason : (Types.order_cancel_reason option, t) Selection.t =
  Field.scalar "cancelReason" "OrderCancelReason" Field.named
    Order_cancel_reason.jsont

(** The date and time when the order was canceled. Returns null if the order wasn't canceled. *)
let canceled_at : (Ptime.t option, t) Selection.t =
  Field.scalar "canceledAt" "DateTime" Field.named Scalar.date_time

(** The date and time when the order was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The code of the currency used for the payment. *)
let currency_code : (Types.currency_code, t) Selection.t =
  Field.scalar "currencyCode" "CurrencyCode"
    Field.(non_null named)
    Currency_code.jsont

(** The subtotal of line items and their discounts, excluding line items that have been removed. Does not contain order-level discounts, duties, shipping costs, or shipping discounts. Taxes aren't included unless the order is a taxes-included order. *)
let current_subtotal_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "currentSubtotalPrice" "MoneyV2" Field.(non_null named) sel

(** The total cost of duties for the order, including refunds. *)
let current_total_duties (sel : ('a, Types.money_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "currentTotalDuties" "MoneyV2" Field.named sel

(** The total amount of the order, including duties, taxes and discounts, minus amounts for line items that have been removed. *)
let current_total_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "currentTotalPrice" "MoneyV2" Field.(non_null named) sel

(** The total cost of shipping, excluding shipping lines that have been refunded or removed. Taxes aren't included unless the order is a taxes-included order. *)
let current_total_shipping_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "currentTotalShippingPrice" "MoneyV2" Field.(non_null named) sel

(** The total of all taxes applied to the order, excluding taxes for returned line items. *)
let current_total_tax (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "currentTotalTax" "MoneyV2" Field.(non_null named) sel

(** A list of the custom attributes added to the order. For example, whether an order is a customer's first. *)
let custom_attributes (sel : ('a, Types.attribute) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "customAttributes" "Attribute"
    Field.(non_null (list (non_null named)))
    sel

(** The locale code in which this specific order happened. *)
let customer_locale : (string option, t) Selection.t =
  Field.scalar "customerLocale" "String" Field.named Jsont.string

(** The unique URL that the customer can use to access the order. *)
let customer_url : (Types.url option, t) Selection.t =
  Field.scalar "customerUrl" "URL" Field.named Url.jsont

(** Discounts that have been applied on the order.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let discount_applications ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.discount_application_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "discountApplications" "DiscountApplicationConnection"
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

(** Whether the order has had any edits applied or not. *)
let edited : (bool, t) Selection.t =
  Field.scalar "edited" "Boolean" Field.(non_null named) Jsont.bool

(** The customer's email address. *)
let email : (string option, t) Selection.t =
  Field.scalar "email" "String" Field.named Jsont.string

(** The financial status of the order. *)
let financial_status : (Types.order_financial_status option, t) Selection.t =
  Field.scalar "financialStatus" "OrderFinancialStatus" Field.named
    Order_financial_status.jsont

(** The fulfillment status for the order. *)
let fulfillment_status : (Types.order_fulfillment_status, t) Selection.t =
  Field.scalar "fulfillmentStatus" "OrderFulfillmentStatus"
    Field.(non_null named)
    Order_fulfillment_status.jsont

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** List of the order’s line items.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let line_items ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.order_line_item_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "lineItems" "OrderLineItemConnection"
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

(** Unique identifier for the order that appears on the order. For example, {e #1000} or _Store1001. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** A unique numeric identifier for the order for use by shop owner and customer. *)
let order_number : (int, t) Selection.t =
  Field.scalar "orderNumber" "Int" Field.(non_null named) Scalar.small_int

(** The total cost of duties charged at checkout. *)
let original_total_duties (sel : ('a, Types.money_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "originalTotalDuties" "MoneyV2" Field.named sel

(** The total price of the order before any applied edits. *)
let original_total_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "originalTotalPrice" "MoneyV2" Field.(non_null named) sel

(** The customer's phone number for receiving SMS notifications. *)
let phone : (string option, t) Selection.t =
  Field.scalar "phone" "String" Field.named Jsont.string

(** The date and time when the order was imported. This value can be set to dates in the past when importing from other systems. If no value is provided, it will be auto-generated based on current date and time. *)
let processed_at : (Ptime.t, t) Selection.t =
  Field.scalar "processedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The address to where the order will be shipped. *)
let shipping_address (sel : ('a, Types.mailing_address) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "shippingAddress" "MailingAddress" Field.named sel

(** The discounts that have been allocated onto the shipping line by discount applications. *)
let shipping_discount_allocations
    (sel : ('a, Types.discount_allocation) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "shippingDiscountAllocations" "DiscountAllocation"
    Field.(non_null (list (non_null named)))
    sel

(** The unique URL for the order's status page. *)
let status_url : (Types.url, t) Selection.t =
  Field.scalar "statusUrl" "URL" Field.(non_null named) Url.jsont

(** Price of the order before shipping and taxes. *)
let subtotal_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "subtotalPrice" "MoneyV2" Field.named sel

include (
  struct
    let subtotal_price_v2 (sel : ('a, Types.money_v2) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "subtotalPriceV2" "MoneyV2" Field.named sel
  end :
    sig
      val subtotal_price_v2 :
        ('a, Types.money_v2) Selection.t -> ('a option, t) Selection.t
      [@@ocaml.deprecated "Use `subtotalPrice` instead."]
      (** Price of the order before duties, shipping and taxes. *)
    end)

(** List of the order’s successful fulfillments.

{ul
 {- [first]: Truncate the array result to this size.}} *)
let successful_fulfillments ?first (sel : ('a, Types.fulfillment) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "successfulFulfillments" "Fulfillment"
    Field.(list (non_null named))
    ~args:[ Field.opt "first" "Int" Scalar.small_int first ]
    sel

(** The sum of all the prices of all the items in the order, duties, taxes and discounts included (must be positive). *)
let total_price (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "totalPrice" "MoneyV2" Field.(non_null named) sel

include (
  struct
    let total_price_v2 (sel : ('a, Types.money_v2) Selection.t) :
        ('a, t) Selection.t =
      Field.obj "totalPriceV2" "MoneyV2" Field.(non_null named) sel
  end :
    sig
      val total_price_v2 :
        ('a, Types.money_v2) Selection.t -> ('a, t) Selection.t
      [@@ocaml.deprecated "Use `totalPrice` instead."]
      (** The sum of all the prices of all the items in the order, duties, taxes and discounts included (must be positive). *)
    end)

(** The total amount that has been refunded. *)
let total_refunded (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "totalRefunded" "MoneyV2" Field.(non_null named) sel

include (
  struct
    let total_refunded_v2 (sel : ('a, Types.money_v2) Selection.t) :
        ('a, t) Selection.t =
      Field.obj "totalRefundedV2" "MoneyV2" Field.(non_null named) sel
  end :
    sig
      val total_refunded_v2 :
        ('a, Types.money_v2) Selection.t -> ('a, t) Selection.t
      [@@ocaml.deprecated "Use `totalRefunded` instead."]
      (** The total amount that has been refunded. *)
    end)

(** The total cost of shipping. *)
let total_shipping_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "totalShippingPrice" "MoneyV2" Field.(non_null named) sel

include (
  struct
    let total_shipping_price_v2 (sel : ('a, Types.money_v2) Selection.t) :
        ('a, t) Selection.t =
      Field.obj "totalShippingPriceV2" "MoneyV2" Field.(non_null named) sel
  end :
    sig
      val total_shipping_price_v2 :
        ('a, Types.money_v2) Selection.t -> ('a, t) Selection.t
      [@@ocaml.deprecated "Use `totalShippingPrice` instead."]
      (** The total cost of shipping. *)
    end)

(** The total cost of taxes. *)
let total_tax (sel : ('a, Types.money_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "totalTax" "MoneyV2" Field.named sel

include (
  struct
    let total_tax_v2 (sel : ('a, Types.money_v2) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "totalTaxV2" "MoneyV2" Field.named sel
  end :
    sig
      val total_tax_v2 :
        ('a, Types.money_v2) Selection.t -> ('a option, t) Selection.t
      [@@ocaml.deprecated "Use `totalTax` instead."]
      (** The total cost of taxes. *)
    end)

(** [discount_applications] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let discount_applications_paged ?first ?after ?reverse
    (sel : ('a, Types.discount_application) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Order"
    (fun after ->
      discount_applications ?first ?after ?reverse (Connection.page sel))
    after

(** [line_items] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let line_items_paged ?first ?after ?reverse
    (sel : ('a, Types.order_line_item) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"Order"
    (fun after -> line_items ?first ?after ?reverse (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Order] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Order" sel ids
