(** The input object [ShopPayPaymentRequestInput].

The input fields represent a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~total ~subtotal ~locale ~presentment_currency () |> clear_discount_codes]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_discount_codes t] is [t] with the field [discountCodes] set to [null], whatever [make] gave it. This is not the same as leaving [~discount_codes] out of [make]: see {!make}. *)
let clear_discount_codes (t : t) : t = Input.clear "discountCodes" t

(** [clear_line_items t] is [t] with the field [lineItems] set to [null], whatever [make] gave it. This is not the same as leaving [~line_items] out of [make]: see {!make}. *)
let clear_line_items (t : t) : t = Input.clear "lineItems" t

(** [clear_shipping_lines t] is [t] with the field [shippingLines] set to [null], whatever [make] gave it. This is not the same as leaving [~shipping_lines] out of [make]: see {!make}. *)
let clear_shipping_lines (t : t) : t = Input.clear "shippingLines" t

(** [clear_discounts t] is [t] with the field [discounts] set to [null], whatever [make] gave it. This is not the same as leaving [~discounts] out of [make]: see {!make}. *)
let clear_discounts (t : t) : t = Input.clear "discounts" t

(** [clear_total_shipping_price t] is [t] with the field [totalShippingPrice] set to [null], whatever [make] gave it. This is not the same as leaving [~total_shipping_price] out of [make]: see {!make}. *)
let clear_total_shipping_price (t : t) : t = Input.clear "totalShippingPrice" t

(** [clear_total_tax t] is [t] with the field [totalTax] set to [null], whatever [make] gave it. This is not the same as leaving [~total_tax] out of [make]: see {!make}. *)
let clear_total_tax (t : t) : t = Input.clear "totalTax" t

(** [clear_selected_delivery_method_type t] is [t] with the field [selectedDeliveryMethodType] set to [null], whatever [make] gave it. This is not the same as leaving [~selected_delivery_method_type] out of [make]: see {!make}. *)
let clear_selected_delivery_method_type (t : t) : t =
  Input.clear "selectedDeliveryMethodType" t

(** [clear_payment_method t] is [t] with the field [paymentMethod] set to [null], whatever [make] gave it. This is not the same as leaving [~payment_method] out of [make]: see {!make}. *)
let clear_payment_method (t : t) : t = Input.clear "paymentMethod" t
