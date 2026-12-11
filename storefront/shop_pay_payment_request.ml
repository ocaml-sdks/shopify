(** The object type [ShopPayPaymentRequest].

Represents a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request

include (
  struct
    let delivery_methods
        (sel : ('a, Types.shop_pay_payment_request_delivery_method) Selection.t)
        : ('a list, t) Selection.t =
      Field.obj "deliveryMethods" "ShopPayPaymentRequestDeliveryMethod"
        Field.(non_null (list (non_null named)))
        sel
  end :
    sig
      val delivery_methods :
        ('a, Types.shop_pay_payment_request_delivery_method) Selection.t ->
        ('a list, t) Selection.t
      [@@ocaml.deprecated
        "This field is deprecated and will be removed in a future version."]
      (** The delivery methods for the payment request. *)
    end)

(** The discount codes for the payment request. *)
let discount_codes : (string list, t) Selection.t =
  Field.scalar "discountCodes" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** The discounts for the payment request order. *)
let discounts (sel : ('a, Types.shop_pay_payment_request_discount) Selection.t)
    : ('a list option, t) Selection.t =
  Field.obj "discounts" "ShopPayPaymentRequestDiscount"
    Field.(list (non_null named))
    sel

(** The line items for the payment request. *)
let line_items
    (sel : ('a, Types.shop_pay_payment_request_line_item) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "lineItems" "ShopPayPaymentRequestLineItem"
    Field.(non_null (list (non_null named)))
    sel

(** The locale for the payment request. *)
let locale : (string, t) Selection.t =
  Field.scalar "locale" "String" Field.(non_null named) Jsont.string

(** The presentment currency for the payment request. *)
let presentment_currency : (Types.currency_code, t) Selection.t =
  Field.scalar "presentmentCurrency" "CurrencyCode"
    Field.(non_null named)
    Currency_code.jsont

(** The delivery method type for the payment request. *)
let selected_delivery_method_type :
    (Types.shop_pay_payment_request_delivery_method_type, t) Selection.t =
  Field.scalar "selectedDeliveryMethodType"
    "ShopPayPaymentRequestDeliveryMethodType"
    Field.(non_null named)
    Shop_pay_payment_request_delivery_method_type.jsont

(** The shipping address for the payment request. *)
let shipping_address
    (sel : ('a, Types.shop_pay_payment_request_contact_field) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "shippingAddress" "ShopPayPaymentRequestContactField" Field.named
    sel

(** The shipping lines for the payment request. *)
let shipping_lines
    (sel : ('a, Types.shop_pay_payment_request_shipping_line) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "shippingLines" "ShopPayPaymentRequestShippingLine"
    Field.(non_null (list (non_null named)))
    sel

(** The subtotal amount for the payment request. *)
let subtotal (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "subtotal" "MoneyV2" Field.(non_null named) sel

(** The total amount for the payment request. *)
let total (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "total" "MoneyV2" Field.(non_null named) sel

(** The total shipping price for the payment request. *)
let total_shipping_price
    (sel :
      ('a, Types.shop_pay_payment_request_total_shipping_price) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "totalShippingPrice" "ShopPayPaymentRequestTotalShippingPrice"
    Field.named sel

(** The total tax for the payment request. *)
let total_tax (sel : ('a, Types.money_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "totalTax" "MoneyV2" Field.named sel
