(** The input object [ShopPayPaymentRequestInput].

The input fields represent a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_input

(** [make ()] is the input object with the fields given.

{ul
 {- [discount_codes]: The discount codes for the payment request.

The input must not contain more than [250] values.}
 {- [line_items]: The line items for the payment request.

The input must not contain more than [250] values.}
 {- [shipping_lines]: The shipping lines for the payment request.

The input must not contain more than [250] values.}
 {- [total]: The total amount for the payment request.}
 {- [subtotal]: The subtotal amount for the payment request.}
 {- [discounts]: The discounts for the payment request order.

The input must not contain more than [250] values.}
 {- [total_shipping_price]: The total shipping price for the payment request.}
 {- [total_tax]: The total tax for the payment request.}
 {- [selected_delivery_method_type]: The delivery method type for the payment request.}
 {- [locale]: The locale for the payment request.}
 {- [presentment_currency]: The presentment currency for the payment request.}
 {- [payment_method]: The encrypted payment method for the payment request.}} *)
let make ?discount_codes ?line_items ?shipping_lines
    ~(total : Types.money_input) ~(subtotal : Types.money_input) ?discounts
    ?total_shipping_price ?total_tax ?selected_delivery_method_type ~locale
    ~presentment_currency ?payment_method () : t =
  Input.make
    [
      Input.opt "discountCodes" (Jsont.list Jsont.string) discount_codes;
      Input.opt "lineItems" (Jsont.list Input.jsont)
        (line_items
          : Types.shop_pay_payment_request_line_item_input list option);
      Input.opt "shippingLines" (Jsont.list Input.jsont)
        (shipping_lines
          : Types.shop_pay_payment_request_shipping_line_input list option);
      Input.field "total" Input.jsont total;
      Input.field "subtotal" Input.jsont subtotal;
      Input.opt "discounts" (Jsont.list Input.jsont)
        (discounts : Types.shop_pay_payment_request_discount_input list option);
      Input.opt "totalShippingPrice" Input.jsont
        (total_shipping_price
          : Types.shop_pay_payment_request_total_shipping_price_input option);
      Input.opt "totalTax" Input.jsont (total_tax : Types.money_input option);
      Input.opt "selectedDeliveryMethodType"
        Shop_pay_payment_request_delivery_method_type.jsont
        selected_delivery_method_type;
      Input.field "locale" Jsont.string locale;
      Input.field "presentmentCurrency" Currency_code.jsont presentment_currency;
      Input.opt "paymentMethod" Jsont.string payment_method;
    ]

(** [clear_discount_codes t] is [t] with [discountCodes] set to [null]. *)
let clear_discount_codes (t : t) : t = Input.clear "discountCodes" t

(** [clear_line_items t] is [t] with [lineItems] set to [null]. *)
let clear_line_items (t : t) : t = Input.clear "lineItems" t

(** [clear_shipping_lines t] is [t] with [shippingLines] set to [null]. *)
let clear_shipping_lines (t : t) : t = Input.clear "shippingLines" t

(** [clear_discounts t] is [t] with [discounts] set to [null]. *)
let clear_discounts (t : t) : t = Input.clear "discounts" t

(** [clear_total_shipping_price t] is [t] with [totalShippingPrice] set to [null]. *)
let clear_total_shipping_price (t : t) : t = Input.clear "totalShippingPrice" t

(** [clear_total_tax t] is [t] with [totalTax] set to [null]. *)
let clear_total_tax (t : t) : t = Input.clear "totalTax" t

(** [clear_selected_delivery_method_type t] is [t] with [selectedDeliveryMethodType] set to [null]. *)
let clear_selected_delivery_method_type (t : t) : t =
  Input.clear "selectedDeliveryMethodType" t

(** [clear_payment_method t] is [t] with [paymentMethod] set to [null]. *)
let clear_payment_method (t : t) : t = Input.clear "paymentMethod" t
