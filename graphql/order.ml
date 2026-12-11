(** The object type [Order].

The [Order] object represents a customer's request to purchase one or more products from a store. Use the [Order] object to handle the complete purchase lifecycle from checkout to fulfillment.

Use the [Order] object when you need to:

{ul
{- Display order details on customer account pages or admin dashboards.}
{- Create orders for phone sales, wholesale customers, or subscription services.}
{- Update order information like shipping addresses, notes, or fulfillment status.}
{- Process returns, exchanges, and partial refunds.}
{- Generate invoices, receipts, and shipping labels.}}

The [Order] object serves as the central hub connecting customer information, product details, payment processing, and fulfillment data within the GraphQL Admin API schema.

Note: Only the last 60 days' worth of orders from a store are accessible from the [Order] object by default. If you want to access older records, then you need to {{:https://shopify.dev/docs/api/usage/access-scopes#orders-permissions} request access to all orders}. If your app is granted access, then you can add the [read_all_orders], [read_orders], and [write_orders] scopes.

Caution: Only use orders data if it's required for your app's functionality. Shopify will restrict {{:https://shopify.dev/docs/api/usage/access-scopes#requesting-specific-permissions} access to scopes} for apps that don't have a legitimate use for the associated data.

Learn more about {{:https://shopify.dev/docs/apps/build/orders-fulfillment} building apps for orders and fulfillment}. *)

open Graphql_select

type t = Types.order

(** The billing address associated with the payment method selected by the customer for an order. Returns [null] if no billing address was provided during checkout. *)
let billing_address (sel : ('a, Types.mailing_address) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "billingAddress" "MailingAddress" Field.named sel

(** The reason provided for an order cancellation. For example, a merchant might cancel an order if there's insufficient inventory. Returns [null] if the order hasn't been canceled. *)
let cancel_reason : (Types.order_cancel_reason option, t) Selection.t =
  Field.scalar "cancelReason" "OrderCancelReason" Field.named
    Order_cancel_reason.jsont

(** The date and time in {{:https://en.wikipedia.org/wiki/ISO_8601} ISO 8601 format} when an order was canceled. Returns [null] if the order hasn't been canceled. *)
let cancelled_at : (Ptime.t option, t) Selection.t =
  Field.scalar "cancelledAt" "DateTime" Field.named Scalar.date_time

(** Whether an order is closed. An order is considered closed if all its line items have been fulfilled or canceled, and all financial transactions are complete. *)
let closed : (bool, t) Selection.t =
  Field.scalar "closed" "Boolean" Field.(non_null named) Jsont.bool

(** The date and time {{:https://en.wikipedia.org/wiki/ISO_8601} ISO 8601 format} when an order was closed. Shopify automatically records this timestamp when all items have been fulfilled or canceled, and all financial transactions are complete. Returns [null] if the order isn't closed. *)
let closed_at : (Ptime.t option, t) Selection.t =
  Field.scalar "closedAt" "DateTime" Field.named Scalar.date_time

(** Whether inventory has been reserved for an order. Returns [true] if inventory quantities for an order's {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/LineItem} line items} have been reserved. Learn more about {{:https://shopify.dev/docs/apps/build/orders-fulfillment/inventory-management-apps/manage-quantities-states} managing inventory quantities and states}. *)
let confirmed : (bool, t) Selection.t =
  Field.scalar "confirmed" "Boolean" Field.(non_null named) Jsont.bool

(** The date and time in {{:https://en.wikipedia.org/wiki/ISO_8601} ISO 8601 format} when an order was created. This timestamp is set when the customer completes checkout and remains unchanged throughout an order's lifecycle. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The shop currency when the order was placed. For example, "USD" or "CAD". *)
let currency_code : (Types.currency_code, t) Selection.t =
  Field.scalar "currencyCode" "CurrencyCode"
    Field.(non_null named)
    Currency_code.jsont

(** The total price of the order, after returns, in shop and presentment currencies. This includes taxes and discounts. *)
let current_total_price_set (sel : ('a, Types.money_bag) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "currentTotalPriceSet" "MoneyBag" Field.(non_null named) sel

(** The customer associated with the order. Guest checkout orders can have an associated customer without customer authentication. Returns null if the order has no associated customer. Learn more about {{:https://help.shopify.com/manual/customers/customer-accounts} customer accounts}. *)
let customer (sel : ('a, Types.customer) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "customer" "Customer" Field.named sel

(** An order's financial status for display in the Shopify admin. *)
let display_financial_status :
    (Types.order_display_financial_status option, t) Selection.t =
  Field.scalar "displayFinancialStatus" "OrderDisplayFinancialStatus"
    Field.named Order_display_financial_status.jsont

(** The order's fulfillment status that displays in the Shopify admin to merchants. For example, an order might be unfulfilled or scheduled. For detailed processing, use the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/FulfillmentOrder} [FulfillmentOrder]} object. *)
let display_fulfillment_status :
    (Types.order_display_fulfillment_status, t) Selection.t =
  Field.scalar "displayFulfillmentStatus" "OrderDisplayFulfillmentStatus"
    Field.(non_null named)
    Order_display_fulfillment_status.jsont

(** The email address associated with the customer for this order. Used for sending order confirmations, shipping notifications, and other order-related communications. Returns [null] if no email address was provided during checkout. *)
let email : (string option, t) Selection.t =
  Field.scalar "email" "String" Field.named Jsont.string

(** A list of {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/FulfillmentOrder} fulfillment orders} for an order. Each fulfillment order groups {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order#field-Order.fields.lineItems} line items} that are fulfilled together, allowing an order to be processed in parts if needed.

{ul
 {- [displayable]: If false, all fulfillment orders will be returned. If true, fulfillment orders that are normally hidden from the merchant will be excluded. For example, fulfillment orders that were closed after being combined or moved are hidden.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | assigned_location_id | id | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | status | string | | updated_at | time | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let fulfillment_orders ?displayable ?first ?after ?last ?before ?reverse ?query
    (sel : ('a, Types.fulfillment_order_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "fulfillmentOrders" "FulfillmentOrderConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "displayable" "Boolean" Jsont.bool displayable;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** A list of shipments for the order. Fulfillments represent the physical shipment of products to customers.

{ul
 {- [first]: Truncate the array result to this size.}
 {- [query]: Optional query string to filter fulfillments by timestamps. Examples: [created_at:>='2024-05-07T08:37:00Z' updated_at:<'2025-05-07T08:37:00Z'], [created_at:'2024-05-07T08:37:00Z']}} *)
let fulfillments ?first ?query (sel : ('a, Types.fulfillment) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "fulfillments" "Fulfillment"
    Field.(non_null (list (non_null named)))
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** Whether the order has been paid in full. This field returns [true] when the total amount received equals or exceeds the order total. *)
let fully_paid : (bool, t) Selection.t =
  Field.scalar "fullyPaid" "Boolean" Field.(non_null named) Jsont.bool

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** A list of the order's line items. Line items represent the individual products and quantities that make up the order.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let line_items ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.line_item_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "lineItems" "LineItemConnection"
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
 {- [key]: The key for the metafield.}} *)
let metafield ?namespace ~key (sel : ('a, Types.metafield) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "metafield" "Metafield" Field.named
    ~args:
      [
        Field.opt "namespace" "String" Jsont.string namespace;
        Field.arg "key" "String!" Jsont.string key;
      ]
    sel

(** A list of {{:https://shopify.dev/docs/apps/build/custom-data} custom fields} that a merchant associates with a Shopify resource.

{ul
 {- [namespace]: The metafield namespace to filter by. If omitted, all metafields are returned.}
 {- [keys]: A list of metafields to retrieve, in the format [namespace.key]. If the namespace is omitted, then the app-reserved namespace is used. Each returned metafield's [key] field uses the same format as its entry in this list: [custom.material] returns [custom.material], and [material] returns [material]. App-reserved namespaces are returned in resolved form, such as [app--12345--foo.material] for [$app:foo.material]. Metafields are returned in the order of this list, and keys that don't match a metafield are left out. Can't be used with the [namespace] argument.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let metafields ?namespace ?keys ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.metafield_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "metafields" "MetafieldConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "namespace" "String" Jsont.string namespace;
        Field.opt "keys" "[String!]" (Jsont.list Jsont.string) keys;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
      ]
    sel

(** The unique identifier for the order that appears on the order page in the Shopify admin and the {b Order status} page. For example, "#1001", "EN1001", or "1001-A". This value isn't unique across multiple stores. Use this field to identify orders in the Shopify admin and for order tracking. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The note associated with the order. Contains additional information or instructions added by merchants or customers during the order process. Commonly used for special delivery instructions, gift messages, or internal processing notes. The maximum length is 5000 characters. *)
let note : (string option, t) Selection.t =
  Field.scalar "note" "String" Field.named Jsont.string

(** The order number used to generate the name using the store's configured order number prefix/suffix. This number isn't guaranteed to follow a consecutive integer sequence (e.g. 1, 2, 3..), nor is it guaranteed to be unique across multiple stores, or even for a single store. *)
let number : (int, t) Selection.t =
  Field.scalar "number" "Int" Field.(non_null named) Scalar.small_int

(** The phone number associated with the customer for this order. Useful for contacting customers about shipping updates, delivery notifications, or order issues. Returns [null] if no phone number was provided during checkout. *)
let phone : (string option, t) Selection.t =
  Field.scalar "phone" "String" Field.named Jsont.string

(** The currency used by the customer when placing the order. For example, "USD", "EUR", or "CAD". This may differ from the shop's base currency when serving international customers or using multi-currency pricing. *)
let presentment_currency_code : (Types.currency_code, t) Selection.t =
  Field.scalar "presentmentCurrencyCode" "CurrencyCode"
    Field.(non_null named)
    Currency_code.jsont

(** The date and time in {{:https://en.wikipedia.org/wiki/ISO_8601} ISO 8601 format} when the order was processed. This date and time might not match the date and time when the order was created. *)
let processed_at : (Ptime.t, t) Selection.t =
  Field.scalar "processedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Whether the order requires physical shipping to the customer. Returns [false] for digital-only orders (such as gift cards or downloadable products) and [true] for orders with physical products that need delivery. Use this to determine shipping workflows and logistics requirements. *)
let requires_shipping : (bool, t) Selection.t =
  Field.scalar "requiresShipping" "Boolean" Field.(non_null named) Jsont.bool

(** The shipping address where the order will be delivered. Contains the customer's delivery location for fulfillment and shipping label generation. Returns [null] for digital orders or orders that don't require shipping. *)
let shipping_address (sel : ('a, Types.mailing_address) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "shippingAddress" "MailingAddress" Field.named sel

(** A summary of all shipping costs on the order. Aggregates shipping charges, discounts, and taxes to provide a single view of delivery costs. *)
let shipping_line (sel : ('a, Types.shipping_line) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "shippingLine" "ShippingLine" Field.named sel

(** The sum of the prices for all line items after discounts and before returns, in shop and presentment currencies. If [taxesIncluded] is [true], then the subtotal also includes tax. *)
let subtotal_price_set (sel : ('a, Types.money_bag) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "subtotalPriceSet" "MoneyBag" Field.named sel

(** A comma separated list of tags associated with the order. Updating [tags] overwrites any existing tags that were previously added to the order. To add new tags without overwriting existing tags, use the {{:https://shopify.dev/api/admin-graphql/latest/mutations/tagsadd} tagsAdd} mutation. *)
let tags : (string list, t) Selection.t =
  Field.scalar "tags" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** A list of all tax lines applied to line items on the order, before returns. Tax line prices represent the total price for all tax lines with the same [rate] and [title]. *)
let tax_lines (sel : ('a, Types.tax_line) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "taxLines" "TaxLine" Field.(non_null (list (non_null named))) sel

(** Whether the order is a test. Test orders are made using the Shopify Bogus Gateway or a payment provider with test mode enabled. A test order can't be converted into a real order and vice versa. *)
let test : (bool, t) Selection.t =
  Field.scalar "test" "Boolean" Field.(non_null named) Jsont.bool

(** The total amount discounted on the order before returns, in shop and presentment currencies. This includes both order and line level discounts. *)
let total_discounts_set (sel : ('a, Types.money_bag) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "totalDiscountsSet" "MoneyBag" Field.named sel

(** The total amount not yet transacted for the order, in shop and presentment currencies. A positive value indicates a difference in the merchant's favor (payment from customer to merchant) and a negative value indicates a difference in the customer's favor (refund from merchant to customer). *)
let total_outstanding_set (sel : ('a, Types.money_bag) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "totalOutstandingSet" "MoneyBag" Field.(non_null named) sel

(** The total price of the order, before returns, in shop and presentment currencies. This includes taxes and discounts. *)
let total_price_set (sel : ('a, Types.money_bag) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "totalPriceSet" "MoneyBag" Field.(non_null named) sel

(** The total amount that was refunded, in shop and presentment currencies. *)
let total_refunded_set (sel : ('a, Types.money_bag) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "totalRefundedSet" "MoneyBag" Field.(non_null named) sel

(** The total shipping costs returned to the customer, in shop and presentment currencies. This includes fees and any related discounts that were refunded. *)
let total_shipping_price_set (sel : ('a, Types.money_bag) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "totalShippingPriceSet" "MoneyBag" Field.(non_null named) sel

(** The total tax amount before returns, in shop and presentment currencies. *)
let total_tax_set (sel : ('a, Types.money_bag) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "totalTaxSet" "MoneyBag" Field.named sel

(** Whether no payments have been made for the order. *)
let unpaid : (bool, t) Selection.t =
  Field.scalar "unpaid" "Boolean" Field.(non_null named) Jsont.bool

(** The date and time in {{:https://en.wikipedia.org/wiki/ISO_8601} ISO 8601 format} when the order was last modified. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [fulfillment_orders] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [displayable]: If false, all fulfillment orders will be returned. If true, fulfillment orders that are normally hidden from the merchant will be excluded. For example, fulfillment orders that were closed after being combined or moved are hidden.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | assigned_location_id | id | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | status | string | | updated_at | time | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let fulfillment_orders_paged ?displayable ?first ?after ?reverse ?query
    (sel : ('a, Types.fulfillment_order) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Order"
    (fun after ->
      fulfillment_orders ?displayable ?first ?after ?reverse ?query
        (Connection.page sel))
    after

(** [line_items] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let line_items_paged ?first ?after ?reverse
    (sel : ('a, Types.line_item) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Order"
    (fun after -> line_items ?first ?after ?reverse (Connection.page sel))
    after

(** [metafields] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [namespace]: The metafield namespace to filter by. If omitted, all metafields are returned.}
 {- [keys]: A list of metafields to retrieve, in the format [namespace.key]. If the namespace is omitted, then the app-reserved namespace is used. Each returned metafield's [key] field uses the same format as its entry in this list: [custom.material] returns [custom.material], and [material] returns [material]. App-reserved namespaces are returned in resolved form, such as [app--12345--foo.material] for [$app:foo.material]. Metafields are returned in the order of this list, and keys that don't match a metafield are left out. Can't be used with the [namespace] argument.}
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let metafields_paged ?namespace ?keys ?first ?after ?reverse
    (sel : ('a, Types.metafield) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Order"
    (fun after ->
      metafields ?namespace ?keys ?first ?after ?reverse (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Order] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Order" sel ids
