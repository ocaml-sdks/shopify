(** The object type [Customer].

Information about a customer of the shop, such as the customer's contact details, purchase history, and marketing preferences.

Tracks the customer's total spending through the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Customer#field-amountSpent} [amountSpent]} field and provides access to associated data such as payment methods and subscription contracts.

Caution: Only use this data if it's required for your app's functionality. Shopify will restrict {{:https://shopify.dev/api/usage/access-scopes} access to scopes} for apps that don't have a legitimate use for the associated data. *)

open Graphql_select

type t = Types.customer

(** The addresses associated with the customer.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let addresses_v2 ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.mailing_address_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "addressesV2" "MailingAddressConnection"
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

(** The total amount that the customer has spent on orders in their lifetime. *)
let amount_spent (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "amountSpent" "MoneyV2" Field.(non_null named) sel

(** The date and time when the customer was added to the store. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The default address associated with the customer. *)
let default_address (sel : ('a, Types.mailing_address) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "defaultAddress" "MailingAddress" Field.named sel

(** The customer's default email address. *)
let default_email_address (sel : ('a, Types.customer_email_address) Selection.t)
    : ('a option, t) Selection.t =
  Field.obj "defaultEmailAddress" "CustomerEmailAddress" Field.named sel

(** The customer's default phone number. *)
let default_phone_number (sel : ('a, Types.customer_phone_number) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "defaultPhoneNumber" "CustomerPhoneNumber" Field.named sel

(** The full name of the customer, based on the values for first_name and last_name. If the first_name and last_name are not available, then this falls back to the customer's email address, and if that is not available, the customer's phone number. An app that isn't approved to read the customer's email address or phone number gets the customer's ID instead of that fallback. *)
let display_name : (string, t) Selection.t =
  Field.scalar "displayName" "String" Field.(non_null named) Jsont.string

(** The customer's first name. *)
let first_name : (string option, t) Selection.t =
  Field.scalar "firstName" "String" Field.named Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The customer's last name. *)
let last_name : (string option, t) Selection.t =
  Field.scalar "lastName" "String" Field.named Jsont.string

(** The customer's last order. *)
let last_order (sel : ('a, Types.order) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "lastOrder" "Order" Field.named sel

(** The customer's locale. *)
let locale : (string, t) Selection.t =
  Field.scalar "locale" "String" Field.(non_null named) Jsont.string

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

(** A note about the customer. *)
let note : (string option, t) Selection.t =
  Field.scalar "note" "String" Field.named Jsont.string

(** The number of orders that the customer has made at the store in their lifetime. *)
let number_of_orders : (Types.unsigned_int64, t) Selection.t =
  Field.scalar "numberOfOrders" "UnsignedInt64"
    Field.(non_null named)
    Unsigned_int64.jsont

(** A list of the customer's orders.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [last]: The last [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [before]: The elements that come before the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | cart_token | string | Filter by the cart token's unique value to track abandoned cart conversions or troubleshoot checkout issues. The token references the cart that's associated with an order. | | | - [cart_token:abc123] | | channel | string | Filter by the order attribution {{:https://shopify.dev/api/admin-graphql/latest/objects/OrderAttribution#field-OrderAttribution.fields.handle} [handle]} ([Order.attribution.handle]) field. The legacy channel information {{:https://shopify.dev/api/admin-graphql/latest/objects/ChannelInformation#field-ChannelInformation.fields.channelDefinition.handle} [handle]} ([ChannelInformation.channelDefinition.handle]) field is deprecated but remains supported during the deprecation period. | | | - [channel:web]<br/> - [channel:web,pos] | | channel_id | id | Filter by the channel {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.id} [id]} field. | | | - [channel_id:123] | | chargeback_status | string | Filter by the order's chargeback status. A chargeback occurs when a customer questions the legitimacy of a charge with their financial institution. | - [accepted]<br/> - [charge_refunded]<br/> - [lost]<br/> - [needs_response]<br/> - [prevented]<br/> - [under_review]<br/> - [won] | | - [chargeback_status:accepted] | | checkout_token | string | Filter by the checkout token's unique value to analyze conversion funnels or resolve payment issues. The checkout token's value references the checkout that's associated with an order. | | | - [checkout_token:abc123] | | confirmation_number | string | Filter by the randomly generated alpha-numeric identifier for an order that can be displayed to the customer instead of the sequential order name. This value isn't guaranteed to be unique. | | | - [confirmation_number:ABC123] | | created_at | time | Filter by the date and time when the order was created in Shopify's system. | | | - [created_at:'2020-10-21T23:39:20Z']<br/> - [created_at:<now]<br/> - [created_at:<=2024] | | credit_card_last4 | string | Filter by the last four digits of the payment card that was used to pay for the order. This filter matches only the last four digits of the card for heightened security. | | | - [credit_card_last4:1234] | | current_total_price | float | Filter by the current total price of the order in the shop currency, including any returns/refunds/removals. This filter supports both exact values and ranges. | | | - [current_total_price:10]<br/> - [current_total_price:>=5.00 current_total_price:<=20.99] | | customer_id | id | Filter orders by the customer {{:https://shopify.dev/api/admin-graphql/latest/objects/Customer#field-Customer.fields.id} [id]} field. | | | - [customer_id:123] | | delivery_method | string | Filter by the delivery {{:https://shopify.dev/api/admin-graphql/2024-07/objects/DeliveryMethod#field-DeliveryMethod.fields.methodType} [methodType]} field. | - [shipping]<br/> - [pick-up]<br/> - [retail]<br/> - [local]<br/> - [pickup-point]<br/> - [none] | | - [delivery_method:shipping] | | discount_code | string | Filter by the case-insensitive discount code that was applied to the order at checkout. Limited to the first discount code used on an order. Maximum characters: 255. | | | - [discount_code:ABC123] | | email | string | Filter by the email address that's associated with the order to provide customer support or analyze purchasing patterns. | | | - [email:example@shopify.com] | | financial_status | string | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-Order.fields.displayFinancialStatus} [displayFinancialStatus]} field. | - [paid]<br/> - [pending]<br/> - [authorized]<br/> - [partially_paid]<br/> - [partially_refunded]<br/> - [refunded]<br/> - [voided]<br/> - [expired] | | - [financial_status:authorized] | | fraud_protection_level | string | Filter by the level of fraud protection that's applied to the order. Use this filter to manage risk or handle disputes. | - [fully_protected]<br/> - [partially_protected]<br/> - [not_protected]<br/> - [pending]<br/> - [not_eligible]<br/> - [not_available] | | - [fraud_protection_level:fully_protected] | | fulfillment_location_id | id | Filter by the fulfillment location {{:https://shopify.dev/api/admin-graphql/latest/objects/Fulfillment#field-Fulfillment.fields.location.id} [id]} ([Fulfillment.location.id]) field. | | | - [fulfillment_location_id:123] | | fulfillment_status | string | Filter by the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order#field-Order.fields.displayFulfillmentStatus} [displayFulfillmentStatus]} field to prioritize shipments or monitor order processing. | - [unshipped]<br/> - [shipped]<br/> - [fulfilled]<br/> - [partial]<br/> - [scheduled]<br/> - [on_hold]<br/> - [unfulfilled]<br/> - [request_declined] | | - [fulfillment_status:fulfilled] | | gateway | string | Filter by the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order#field-Order.fields.paymentGatewayNames} [paymentGatewayNames]} field. Use this filter to find orders that were processed through specific payment providers like Shopify Payments, PayPal, or other custom payment gateways. | | | - [gateway:shopify_payments] | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | location_id | id | Filter by the location {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Location#field-Location.fields.id} [id]} that's associated with the order to view and manage orders for specific locations. For POS orders, locations must be defined in the Shopify admin under {b Settings} > {b Locations}. If no ID is provided, then the primary location of the shop is returned. | | | - [location_id:123] | | metafields.\{namespace\}.\{key\} | mixed | Filters resources by metafield value. Format: [metafields.{namespace}.{key}:{value}]. Learn more about {{:https://shopify.dev/apps/build/custom-data/metafields/query-by-metafield-value} querying by metafield value}. | | | - [metafields.custom.on_sale:true]<br/> - [metafields.product.material:"gid://shopify/Metaobject/43458085"] | | name | string | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-name} [name]} field. | | | - [name:1001-A] | | payment_id | string | Filter by the payment ID that's associated with the order to reconcile financial records or troubleshoot payment issues. | | | - [payment_id:abc123] | | payment_provider_id | id | Filter by the ID of the payment provider that's associated with the order to manage payment methods or troubleshoot transactions. | | | - [payment_provider_id:123] | | po_number | string | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/order#field-Order.fields.poNumber} [poNumber]} field. | | | - [po_number:P01001] | | processed_at | time | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/order#field-Order.fields.processedAt} [processedAt]} field. | | | - [processed_at:'2021-01-01T00:00:00Z'] | | reference_location_id | id | Filter by the ID of a location that's associated with the order, such as locations from fulfillments, refunds, or the shop's primary location. | | | - [reference_location_id:123] | | requested_order_edit_status | string | Filter by the order's {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-Order.fields.displayRequestedEditStatus} [displayRequestedEditStatus]} to track which orders have buyer-initiated requested order edits pending merchant action. | - [none]<br/> - [requested]<br/> - [resolved]<br/> - [declined] | | - [requested_order_edit_status:requested] | | return_status | string | Filter by the order's {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-Order.fields.returnStatus} [returnStatus]} to monitor returns processing and track which orders have active returns. | - [return_requested]<br/> - [in_progress]<br/> - [inspection_complete]<br/> - [returned]<br/> - [return_failed]<br/> - [no_return] | | - [return_status:in_progress] | | risk_level | string | Filter by the order risk assessment {{:https://shopify.dev/api/admin-graphql/latest/objects/OrderRiskAssessment#field-OrderRiskAssessment.fields.riskLevel} [riskLevel]} field. | - [high]<br/> - [medium]<br/> - [low]<br/> - [none]<br/> - [pending] | | - [risk_level:high] | | sales_channel | string | Filter by the {{:https://shopify.dev/docs/apps/build/sales-channels} sales channel} where the order was made to analyze performance or manage fulfillment processes. | | | - [sales_channel: some_sales_channel] | | sku | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-ProductVariant.fields.sku} [sku]} field. {{:https://help.shopify.com/manual/products/details/sku} Learn more about SKUs}. | | | - [sku:ABC123] | | source_identifier | string | Filter by the ID of the order placed on the originating platform, such as a unique POS or third-party identifier. This value doesn't correspond to the Shopify ID that's generated from a completed draft order. | | | - [source_identifier:1234-12-1000] | | source_name | string | Filter by the platform where the order was placed to distinguish between web orders, POS sales, draft orders, or third-party channels. Use this filter to analyze sales performance across different ordering methods. | | | - [source_name:web]<br/> - [source_name:shopify_draft_order] | | status | string | Filter by the order's status to manage workflows or analyze the order lifecycle. | - [open]<br/> - [closed]<br/> - [cancelled]<br/> - [not_closed] | | - [status:open] | | subtotal_line_items_quantity | string | Filter by the total number of items across all line items in an order. This filter supports both exact values and ranges, and is useful for identifying bulk orders or analyzing purchase volume patterns. | | | - [subtotal_line_items_quantity:10]<br/> - [subtotal_line_items_quantity:5..20] | | tag | string | Filter objects by the [tag] field. | | | - [tag:my_tag] | | tag_not | string | Filter by objects that don’t have the specified tag. | | | - [tag_not:my_tag] | | test | boolean | Filter by test orders. Test orders are made using the {{:https://help.shopify.com/manual/checkout-settings/test-orders/payments-test-mode#bogus-gateway} Shopify Bogus Gateway} or a payment provider with test mode enabled. | | | - [test:true] | | total_weight | string | Filter by the order weight. This filter supports both exact values and ranges, and is to be used to filter orders by the total weight of all items (excluding packaging). It takes a unit of measurement as a suffix. It accepts the following units: g, kg, lb, oz. | | | - [total_weight:10.5kg]<br/> - [total_weight:>=5g total_weight:<=20g]<br/> - [total_weight:.5 lb] | | updated_at | time | Filter by the date and time when the order was last updated in Shopify's system. | | | - [updated_at:'2020-10-21T23:39:20Z']<br/> - [updated_at:<now]<br/> - [updated_at:<=2024] | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let orders ?first ?after ?last ?before ?reverse ?sort_key ?query
    (sel : ('a, Types.order_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "orders" "OrderConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "OrderSortKeys" Order_sort_keys.jsont sort_key;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** The state of the customer's account with the shop.

With legacy customer accounts, the state follows the account invite and activation. With customer accounts, signing in changes the state to [ENABLED]. *)
let state : (Types.customer_state, t) Selection.t =
  Field.scalar "state" "CustomerState"
    Field.(non_null named)
    Customer_state.jsont

(** A comma separated list of tags that have been added to the customer. *)
let tags : (string list, t) Selection.t =
  Field.scalar "tags" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** Whether the customer is exempt from being charged taxes on their orders. *)
let tax_exempt : (bool, t) Selection.t =
  Field.scalar "taxExempt" "Boolean" Field.(non_null named) Jsont.bool

(** The date and time when the customer was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Whether the customer has verified their email address. Defaults to [true] if the customer is created through the Shopify admin or API. *)
let verified_email : (bool, t) Selection.t =
  Field.scalar "verifiedEmail" "Boolean" Field.(non_null named) Jsont.bool

(** [addresses_v2] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let addresses_v2_paged ?first ?after ?reverse
    (sel : ('a, Types.mailing_address) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"Customer"
    (fun after -> addresses_v2 ?first ?after ?reverse (Connection.page sel))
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
  Page.field ~typename:"Customer"
    (fun after ->
      metafields ?namespace ?keys ?first ?after ?reverse (Connection.page sel))
    after

(** [orders] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: The first [n] elements from the {{:https://shopify.dev/api/usage/pagination-graphql} paginated list}.}
 {- [after]: The elements that come after the specified {{:https://shopify.dev/api/usage/pagination-graphql} cursor}.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list using a key. If your query is slow or returns an error, then {{:https://shopify.dev/api/usage/pagination-graphql#search-performance-considerations} try specifying a sort key that matches the field used in the search}.}
 {- [query]: A filter made up of terms, connectives, modifiers, and comparators. | name | type | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | ---- | | default | string | Filter by a case-insensitive search of multiple fields in a document. | | | - [query=Bob Norman]<br/> - [query=title:green hoodie] | | cart_token | string | Filter by the cart token's unique value to track abandoned cart conversions or troubleshoot checkout issues. The token references the cart that's associated with an order. | | | - [cart_token:abc123] | | channel | string | Filter by the order attribution {{:https://shopify.dev/api/admin-graphql/latest/objects/OrderAttribution#field-OrderAttribution.fields.handle} [handle]} ([Order.attribution.handle]) field. The legacy channel information {{:https://shopify.dev/api/admin-graphql/latest/objects/ChannelInformation#field-ChannelInformation.fields.channelDefinition.handle} [handle]} ([ChannelInformation.channelDefinition.handle]) field is deprecated but remains supported during the deprecation period. | | | - [channel:web]<br/> - [channel:web,pos] | | channel_id | id | Filter by the channel {{:https://shopify.dev/api/admin-graphql/latest/objects/Channel#field-Channel.fields.id} [id]} field. | | | - [channel_id:123] | | chargeback_status | string | Filter by the order's chargeback status. A chargeback occurs when a customer questions the legitimacy of a charge with their financial institution. | - [accepted]<br/> - [charge_refunded]<br/> - [lost]<br/> - [needs_response]<br/> - [prevented]<br/> - [under_review]<br/> - [won] | | - [chargeback_status:accepted] | | checkout_token | string | Filter by the checkout token's unique value to analyze conversion funnels or resolve payment issues. The checkout token's value references the checkout that's associated with an order. | | | - [checkout_token:abc123] | | confirmation_number | string | Filter by the randomly generated alpha-numeric identifier for an order that can be displayed to the customer instead of the sequential order name. This value isn't guaranteed to be unique. | | | - [confirmation_number:ABC123] | | created_at | time | Filter by the date and time when the order was created in Shopify's system. | | | - [created_at:'2020-10-21T23:39:20Z']<br/> - [created_at:<now]<br/> - [created_at:<=2024] | | credit_card_last4 | string | Filter by the last four digits of the payment card that was used to pay for the order. This filter matches only the last four digits of the card for heightened security. | | | - [credit_card_last4:1234] | | current_total_price | float | Filter by the current total price of the order in the shop currency, including any returns/refunds/removals. This filter supports both exact values and ranges. | | | - [current_total_price:10]<br/> - [current_total_price:>=5.00 current_total_price:<=20.99] | | customer_id | id | Filter orders by the customer {{:https://shopify.dev/api/admin-graphql/latest/objects/Customer#field-Customer.fields.id} [id]} field. | | | - [customer_id:123] | | delivery_method | string | Filter by the delivery {{:https://shopify.dev/api/admin-graphql/2024-07/objects/DeliveryMethod#field-DeliveryMethod.fields.methodType} [methodType]} field. | - [shipping]<br/> - [pick-up]<br/> - [retail]<br/> - [local]<br/> - [pickup-point]<br/> - [none] | | - [delivery_method:shipping] | | discount_code | string | Filter by the case-insensitive discount code that was applied to the order at checkout. Limited to the first discount code used on an order. Maximum characters: 255. | | | - [discount_code:ABC123] | | email | string | Filter by the email address that's associated with the order to provide customer support or analyze purchasing patterns. | | | - [email:example@shopify.com] | | financial_status | string | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-Order.fields.displayFinancialStatus} [displayFinancialStatus]} field. | - [paid]<br/> - [pending]<br/> - [authorized]<br/> - [partially_paid]<br/> - [partially_refunded]<br/> - [refunded]<br/> - [voided]<br/> - [expired] | | - [financial_status:authorized] | | fraud_protection_level | string | Filter by the level of fraud protection that's applied to the order. Use this filter to manage risk or handle disputes. | - [fully_protected]<br/> - [partially_protected]<br/> - [not_protected]<br/> - [pending]<br/> - [not_eligible]<br/> - [not_available] | | - [fraud_protection_level:fully_protected] | | fulfillment_location_id | id | Filter by the fulfillment location {{:https://shopify.dev/api/admin-graphql/latest/objects/Fulfillment#field-Fulfillment.fields.location.id} [id]} ([Fulfillment.location.id]) field. | | | - [fulfillment_location_id:123] | | fulfillment_status | string | Filter by the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order#field-Order.fields.displayFulfillmentStatus} [displayFulfillmentStatus]} field to prioritize shipments or monitor order processing. | - [unshipped]<br/> - [shipped]<br/> - [fulfilled]<br/> - [partial]<br/> - [scheduled]<br/> - [on_hold]<br/> - [unfulfilled]<br/> - [request_declined] | | - [fulfillment_status:fulfilled] | | gateway | string | Filter by the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Order#field-Order.fields.paymentGatewayNames} [paymentGatewayNames]} field. Use this filter to find orders that were processed through specific payment providers like Shopify Payments, PayPal, or other custom payment gateways. | | | - [gateway:shopify_payments] | | id | id | Filter by [id] range. | | | - [id:1234]<br/> - [id:>=1234]<br/> - [id:<=1234] | | location_id | id | Filter by the location {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/Location#field-Location.fields.id} [id]} that's associated with the order to view and manage orders for specific locations. For POS orders, locations must be defined in the Shopify admin under {b Settings} > {b Locations}. If no ID is provided, then the primary location of the shop is returned. | | | - [location_id:123] | | metafields.\{namespace\}.\{key\} | mixed | Filters resources by metafield value. Format: [metafields.{namespace}.{key}:{value}]. Learn more about {{:https://shopify.dev/apps/build/custom-data/metafields/query-by-metafield-value} querying by metafield value}. | | | - [metafields.custom.on_sale:true]<br/> - [metafields.product.material:"gid://shopify/Metaobject/43458085"] | | name | string | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-name} [name]} field. | | | - [name:1001-A] | | payment_id | string | Filter by the payment ID that's associated with the order to reconcile financial records or troubleshoot payment issues. | | | - [payment_id:abc123] | | payment_provider_id | id | Filter by the ID of the payment provider that's associated with the order to manage payment methods or troubleshoot transactions. | | | - [payment_provider_id:123] | | po_number | string | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/order#field-Order.fields.poNumber} [poNumber]} field. | | | - [po_number:P01001] | | processed_at | time | Filter by the order {{:https://shopify.dev/api/admin-graphql/latest/objects/order#field-Order.fields.processedAt} [processedAt]} field. | | | - [processed_at:'2021-01-01T00:00:00Z'] | | reference_location_id | id | Filter by the ID of a location that's associated with the order, such as locations from fulfillments, refunds, or the shop's primary location. | | | - [reference_location_id:123] | | requested_order_edit_status | string | Filter by the order's {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-Order.fields.displayRequestedEditStatus} [displayRequestedEditStatus]} to track which orders have buyer-initiated requested order edits pending merchant action. | - [none]<br/> - [requested]<br/> - [resolved]<br/> - [declined] | | - [requested_order_edit_status:requested] | | return_status | string | Filter by the order's {{:https://shopify.dev/api/admin-graphql/latest/objects/Order#field-Order.fields.returnStatus} [returnStatus]} to monitor returns processing and track which orders have active returns. | - [return_requested]<br/> - [in_progress]<br/> - [inspection_complete]<br/> - [returned]<br/> - [return_failed]<br/> - [no_return] | | - [return_status:in_progress] | | risk_level | string | Filter by the order risk assessment {{:https://shopify.dev/api/admin-graphql/latest/objects/OrderRiskAssessment#field-OrderRiskAssessment.fields.riskLevel} [riskLevel]} field. | - [high]<br/> - [medium]<br/> - [low]<br/> - [none]<br/> - [pending] | | - [risk_level:high] | | sales_channel | string | Filter by the {{:https://shopify.dev/docs/apps/build/sales-channels} sales channel} where the order was made to analyze performance or manage fulfillment processes. | | | - [sales_channel: some_sales_channel] | | sku | string | Filter by the product variant {{:https://shopify.dev/api/admin-graphql/latest/objects/ProductVariant#field-ProductVariant.fields.sku} [sku]} field. {{:https://help.shopify.com/manual/products/details/sku} Learn more about SKUs}. | | | - [sku:ABC123] | | source_identifier | string | Filter by the ID of the order placed on the originating platform, such as a unique POS or third-party identifier. This value doesn't correspond to the Shopify ID that's generated from a completed draft order. | | | - [source_identifier:1234-12-1000] | | source_name | string | Filter by the platform where the order was placed to distinguish between web orders, POS sales, draft orders, or third-party channels. Use this filter to analyze sales performance across different ordering methods. | | | - [source_name:web]<br/> - [source_name:shopify_draft_order] | | status | string | Filter by the order's status to manage workflows or analyze the order lifecycle. | - [open]<br/> - [closed]<br/> - [cancelled]<br/> - [not_closed] | | - [status:open] | | subtotal_line_items_quantity | string | Filter by the total number of items across all line items in an order. This filter supports both exact values and ranges, and is useful for identifying bulk orders or analyzing purchase volume patterns. | | | - [subtotal_line_items_quantity:10]<br/> - [subtotal_line_items_quantity:5..20] | | tag | string | Filter objects by the [tag] field. | | | - [tag:my_tag] | | tag_not | string | Filter by objects that don’t have the specified tag. | | | - [tag_not:my_tag] | | test | boolean | Filter by test orders. Test orders are made using the {{:https://help.shopify.com/manual/checkout-settings/test-orders/payments-test-mode#bogus-gateway} Shopify Bogus Gateway} or a payment provider with test mode enabled. | | | - [test:true] | | total_weight | string | Filter by the order weight. This filter supports both exact values and ranges, and is to be used to filter orders by the total weight of all items (excluding packaging). It takes a unit of measurement as a suffix. It accepts the following units: g, kg, lb, oz. | | | - [total_weight:10.5kg]<br/> - [total_weight:>=5g total_weight:<=20g]<br/> - [total_weight:.5 lb] | | updated_at | time | Filter by the date and time when the order was last updated in Shopify's system. | | | - [updated_at:'2020-10-21T23:39:20Z']<br/> - [updated_at:<now]<br/> - [updated_at:<=2024] | You can apply one or more filters to a query. Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let orders_paged ?first ?after ?reverse ?sort_key ?query
    (sel : ('a, Types.order) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Customer"
    (fun after ->
      orders ?first ?after ?reverse ?sort_key ?query (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Customer] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Customer" sel ids
