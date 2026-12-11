(** The object type [ShopPayPaymentRequestLineItem].

Represents a line item for a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_line_item

(** The final item price for the line item. *)
let final_item_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "finalItemPrice" "MoneyV2" Field.(non_null named) sel

(** The final line price for the line item. *)
let final_line_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "finalLinePrice" "MoneyV2" Field.(non_null named) sel

(** The image of the line item. *)
let image (sel : ('a, Types.shop_pay_payment_request_image) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "image" "ShopPayPaymentRequestImage" Field.named sel

(** The item discounts for the line item. *)
let item_discounts
    (sel : ('a, Types.shop_pay_payment_request_discount) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "itemDiscounts" "ShopPayPaymentRequestDiscount"
    Field.(list (non_null named))
    sel

(** The label of the line item. *)
let label : (string, t) Selection.t =
  Field.scalar "label" "String" Field.(non_null named) Jsont.string

(** The line discounts for the line item. *)
let line_discounts
    (sel : ('a, Types.shop_pay_payment_request_discount) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "lineDiscounts" "ShopPayPaymentRequestDiscount"
    Field.(list (non_null named))
    sel

(** The original item price for the line item. *)
let original_item_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "originalItemPrice" "MoneyV2" Field.named sel

(** The original line price for the line item. *)
let original_line_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "originalLinePrice" "MoneyV2" Field.named sel

(** The quantity of the line item. *)
let quantity : (int, t) Selection.t =
  Field.scalar "quantity" "Int" Field.(non_null named) Scalar.small_int

(** Whether the line item requires shipping. *)
let requires_shipping : (bool option, t) Selection.t =
  Field.scalar "requiresShipping" "Boolean" Field.named Jsont.bool

(** The SKU of the line item. *)
let sku : (string option, t) Selection.t =
  Field.scalar "sku" "String" Field.named Jsont.string
