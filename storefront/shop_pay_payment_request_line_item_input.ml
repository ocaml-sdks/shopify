(** The input object [ShopPayPaymentRequestLineItemInput].

The input fields to create a line item for a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_line_item_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~quantity () |> clear_label]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [label]: The label of the line item.}
 {- [quantity]: The quantity of the line item.}
 {- [sku]: The SKU of the line item.}
 {- [requires_shipping]: Whether the line item requires shipping.}
 {- [image]: The image of the line item.}
 {- [original_line_price]: The original line price for the line item.}
 {- [final_line_price]: The final line price for the line item.}
 {- [line_discounts]: The line discounts for the line item.

The input must not contain more than [250] values.}
 {- [original_item_price]: The original item price for the line item.}
 {- [final_item_price]: The final item price for the line item.}
 {- [item_discounts]: The item discounts for the line item.

The input must not contain more than [250] values.}} *)
let make ?label ~quantity ?sku ?requires_shipping ?image ?original_line_price
    ?final_line_price ?line_discounts ?original_item_price ?final_item_price
    ?item_discounts () : t =
  Input.make
    [
      Input.opt "label" Jsont.string label;
      Input.field "quantity" Scalar.small_int quantity;
      Input.opt "sku" Jsont.string sku;
      Input.opt "requiresShipping" Jsont.bool requires_shipping;
      Input.opt "image" Input.jsont
        (image : Types.shop_pay_payment_request_image_input option);
      Input.opt "originalLinePrice" Input.jsont
        (original_line_price : Types.money_input option);
      Input.opt "finalLinePrice" Input.jsont
        (final_line_price : Types.money_input option);
      Input.opt "lineDiscounts" (Jsont.list Input.jsont)
        (line_discounts
          : Types.shop_pay_payment_request_discount_input list option);
      Input.opt "originalItemPrice" Input.jsont
        (original_item_price : Types.money_input option);
      Input.opt "finalItemPrice" Input.jsont
        (final_item_price : Types.money_input option);
      Input.opt "itemDiscounts" (Jsont.list Input.jsont)
        (item_discounts
          : Types.shop_pay_payment_request_discount_input list option);
    ]

(** [clear_label t] is [t] with the field [label] set to [null], whatever [make] gave it. This is not the same as leaving [~label] out of [make]: see {!make}. *)
let clear_label (t : t) : t = Input.clear "label" t

(** [clear_sku t] is [t] with the field [sku] set to [null], whatever [make] gave it. This is not the same as leaving [~sku] out of [make]: see {!make}. *)
let clear_sku (t : t) : t = Input.clear "sku" t

(** [clear_requires_shipping t] is [t] with the field [requiresShipping] set to [null], whatever [make] gave it. This is not the same as leaving [~requires_shipping] out of [make]: see {!make}. *)
let clear_requires_shipping (t : t) : t = Input.clear "requiresShipping" t

(** [clear_image t] is [t] with the field [image] set to [null], whatever [make] gave it. This is not the same as leaving [~image] out of [make]: see {!make}. *)
let clear_image (t : t) : t = Input.clear "image" t

(** [clear_original_line_price t] is [t] with the field [originalLinePrice] set to [null], whatever [make] gave it. This is not the same as leaving [~original_line_price] out of [make]: see {!make}. *)
let clear_original_line_price (t : t) : t = Input.clear "originalLinePrice" t

(** [clear_final_line_price t] is [t] with the field [finalLinePrice] set to [null], whatever [make] gave it. This is not the same as leaving [~final_line_price] out of [make]: see {!make}. *)
let clear_final_line_price (t : t) : t = Input.clear "finalLinePrice" t

(** [clear_line_discounts t] is [t] with the field [lineDiscounts] set to [null], whatever [make] gave it. This is not the same as leaving [~line_discounts] out of [make]: see {!make}. *)
let clear_line_discounts (t : t) : t = Input.clear "lineDiscounts" t

(** [clear_original_item_price t] is [t] with the field [originalItemPrice] set to [null], whatever [make] gave it. This is not the same as leaving [~original_item_price] out of [make]: see {!make}. *)
let clear_original_item_price (t : t) : t = Input.clear "originalItemPrice" t

(** [clear_final_item_price t] is [t] with the field [finalItemPrice] set to [null], whatever [make] gave it. This is not the same as leaving [~final_item_price] out of [make]: see {!make}. *)
let clear_final_item_price (t : t) : t = Input.clear "finalItemPrice" t

(** [clear_item_discounts t] is [t] with the field [itemDiscounts] set to [null], whatever [make] gave it. This is not the same as leaving [~item_discounts] out of [make]: see {!make}. *)
let clear_item_discounts (t : t) : t = Input.clear "itemDiscounts" t
