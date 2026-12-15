(** The input object [CartInput].

The input fields for creating a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]}. Used by the {{:https://shopify.dev/docs/api/storefront/current/mutations/cartCreate} [cartCreate]} mutation.

Accepts merchandise lines, discount codes, gift card codes, and a note. You can also set custom attributes, metafields, buyer identity for international pricing, and delivery addresses. *)

open Graphql_select

type t = Types.cart_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_attributes]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [attributes]: An array of key-value pairs that contains additional information about the cart.

The input must not contain more than [250] values.}
 {- [lines]: A list of merchandise lines to add to the cart.

The input must not contain more than [250] values.}
 {- [discount_codes]: The case-insensitive discount codes that the customer added at checkout.

The input must not contain more than [250] values.}
 {- [gift_card_codes]: The case-insensitive gift card codes.

The input must not contain more than [250] values.}
 {- [note]: A note that's associated with the cart. For example, the note can be a personalized message to the buyer.}
 {- [buyer_identity]: The customer associated with the cart. Used to determine \[international pricing\] (https://shopify.dev/custom-storefronts/internationalization/international-pricing). Buyer identity should match the customer's shipping address.}
 {- [delivery]: The delivery-related fields for the cart.}
 {- [metafields]: The metafields to associate with this cart.

The input must not contain more than [250] values.}
 {- [source_name]: The source name of the channel to use for order attribution. The value must match the source name of a channel that the client, identified by the storefront access token, owns.}} *)
let make ?attributes ?lines ?discount_codes ?gift_card_codes ?note
    ?buyer_identity ?delivery ?metafields ?source_name () : t =
  Input.make
    [
      Input.opt "attributes" (Jsont.list Input.jsont)
        (attributes : Types.attribute_input list option);
      Input.opt "lines" (Jsont.list Input.jsont)
        (lines : Types.cart_line_input list option);
      Input.opt "discountCodes" (Jsont.list Jsont.string) discount_codes;
      Input.opt "giftCardCodes" (Jsont.list Jsont.string) gift_card_codes;
      Input.opt "note" Jsont.string note;
      Input.opt "buyerIdentity" Input.jsont
        (buyer_identity : Types.cart_buyer_identity_input option);
      Input.opt "delivery" Input.jsont
        (delivery : Types.cart_delivery_input option);
      Input.opt "metafields" (Jsont.list Input.jsont)
        (metafields : Types.cart_input_metafield_input list option);
      Input.opt "sourceName" Jsont.string source_name;
    ]

(** [clear_attributes t] is [t] with the field [attributes] set to [null], whatever [make] gave it. This is not the same as leaving [~attributes] out of [make]: see {!make}. *)
let clear_attributes (t : t) : t = Input.clear "attributes" t

(** [clear_lines t] is [t] with the field [lines] set to [null], whatever [make] gave it. This is not the same as leaving [~lines] out of [make]: see {!make}. *)
let clear_lines (t : t) : t = Input.clear "lines" t

(** [clear_discount_codes t] is [t] with the field [discountCodes] set to [null], whatever [make] gave it. This is not the same as leaving [~discount_codes] out of [make]: see {!make}. *)
let clear_discount_codes (t : t) : t = Input.clear "discountCodes" t

(** [clear_gift_card_codes t] is [t] with the field [giftCardCodes] set to [null], whatever [make] gave it. This is not the same as leaving [~gift_card_codes] out of [make]: see {!make}. *)
let clear_gift_card_codes (t : t) : t = Input.clear "giftCardCodes" t

(** [clear_note t] is [t] with the field [note] set to [null], whatever [make] gave it. This is not the same as leaving [~note] out of [make]: see {!make}. *)
let clear_note (t : t) : t = Input.clear "note" t

(** [clear_buyer_identity t] is [t] with the field [buyerIdentity] set to [null], whatever [make] gave it. This is not the same as leaving [~buyer_identity] out of [make]: see {!make}. *)
let clear_buyer_identity (t : t) : t = Input.clear "buyerIdentity" t

(** [clear_delivery t] is [t] with the field [delivery] set to [null], whatever [make] gave it. This is not the same as leaving [~delivery] out of [make]: see {!make}. *)
let clear_delivery (t : t) : t = Input.clear "delivery" t

(** [clear_metafields t] is [t] with the field [metafields] set to [null], whatever [make] gave it. This is not the same as leaving [~metafields] out of [make]: see {!make}. *)
let clear_metafields (t : t) : t = Input.clear "metafields" t

(** [clear_source_name t] is [t] with the field [sourceName] set to [null], whatever [make] gave it. This is not the same as leaving [~source_name] out of [make]: see {!make}. *)
let clear_source_name (t : t) : t = Input.clear "sourceName" t
