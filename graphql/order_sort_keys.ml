(** The enum [OrderSortKeys].

The set of valid sort keys for the Order query.

{ul
 {- [`CREATED_AT]: Sorts by the date and time the order was created.}
 {- [`CURRENT_TOTAL_PRICE]: Sorts by the current total price of an order in the shop currency, including any returns/refunds/removals.}
 {- [`CUSTOMER_NAME]: Sorts by the customer's name.}
 {- [`DESTINATION]: Sort by shipping address to analyze regional sales patterns or plan logistics.}
 {- [`FINANCIAL_STATUS]: Sorts by the financial status of the order.}
 {- [`FULFILLMENT_STATUS]: Sorts by the order's fulfillment status.}
 {- [`ID]: Sort by the [id] value.}
 {- [`ORDER_NUMBER]: Sorts by the order number.}
 {- [`PO_NUMBER]: Sort by the purchase order number to match external procurement systems or track recent orders.}
 {- [`PROCESSED_AT]: Sorts by the date and time the order was processed.}
 {- [`RELEVANCE]: Sort by relevance to the search terms when the [query] parameter is specified on the connection. Don't use this sort key when no search query is specified.}
 {- [`TOTAL_ITEMS_QUANTITY]: Sort by the total quantity of all line items to identify large purchases or analyze inventory demand patterns.}
 {- [`TOTAL_PRICE]: Sorts by the total sold price of an order in the shop currency, excluding any returns/refunds/removals.}
 {- [`UPDATED_AT]: Sorts by the date and time the order was last updated.}} *)

type t = Types.order_sort_keys

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `CURRENT_TOTAL_PRICE -> "CURRENT_TOTAL_PRICE"
  | `CUSTOMER_NAME -> "CUSTOMER_NAME"
  | `DESTINATION -> "DESTINATION"
  | `FINANCIAL_STATUS -> "FINANCIAL_STATUS"
  | `FULFILLMENT_STATUS -> "FULFILLMENT_STATUS"
  | `ID -> "ID"
  | `ORDER_NUMBER -> "ORDER_NUMBER"
  | `PO_NUMBER -> "PO_NUMBER"
  | `PROCESSED_AT -> "PROCESSED_AT"
  | `RELEVANCE -> "RELEVANCE"
  | `TOTAL_ITEMS_QUANTITY -> "TOTAL_ITEMS_QUANTITY"
  | `TOTAL_PRICE -> "TOTAL_PRICE"
  | `UPDATED_AT -> "UPDATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | "CURRENT_TOTAL_PRICE" -> `CURRENT_TOTAL_PRICE
  | "CUSTOMER_NAME" -> `CUSTOMER_NAME
  | "DESTINATION" -> `DESTINATION
  | "FINANCIAL_STATUS" -> `FINANCIAL_STATUS
  | "FULFILLMENT_STATUS" -> `FULFILLMENT_STATUS
  | "ID" -> `ID
  | "ORDER_NUMBER" -> `ORDER_NUMBER
  | "PO_NUMBER" -> `PO_NUMBER
  | "PROCESSED_AT" -> `PROCESSED_AT
  | "RELEVANCE" -> `RELEVANCE
  | "TOTAL_ITEMS_QUANTITY" -> `TOTAL_ITEMS_QUANTITY
  | "TOTAL_PRICE" -> `TOTAL_PRICE
  | "UPDATED_AT" -> `UPDATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrderSortKeys" ~dec:of_string ~enc:to_string
         Jsont.string))
