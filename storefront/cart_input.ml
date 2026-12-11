(** The input object [CartInput].

The input fields for creating a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]}. Used by the {{:https://shopify.dev/docs/api/storefront/current/mutations/cartCreate} [cartCreate]} mutation.

Accepts merchandise lines, discount codes, gift card codes, and a note. You can also set custom attributes, metafields, buyer identity for international pricing, and delivery addresses. *)

open Graphql_select

type t = Types.cart_input

(** [make ()] is the input object with the fields given.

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

(** [clear_attributes t] is [t] with [attributes] set to [null]. *)
let clear_attributes (t : t) : t = Input.clear "attributes" t

(** [clear_lines t] is [t] with [lines] set to [null]. *)
let clear_lines (t : t) : t = Input.clear "lines" t

(** [clear_discount_codes t] is [t] with [discountCodes] set to [null]. *)
let clear_discount_codes (t : t) : t = Input.clear "discountCodes" t

(** [clear_gift_card_codes t] is [t] with [giftCardCodes] set to [null]. *)
let clear_gift_card_codes (t : t) : t = Input.clear "giftCardCodes" t

(** [clear_note t] is [t] with [note] set to [null]. *)
let clear_note (t : t) : t = Input.clear "note" t

(** [clear_buyer_identity t] is [t] with [buyerIdentity] set to [null]. *)
let clear_buyer_identity (t : t) : t = Input.clear "buyerIdentity" t

(** [clear_delivery t] is [t] with [delivery] set to [null]. *)
let clear_delivery (t : t) : t = Input.clear "delivery" t

(** [clear_metafields t] is [t] with [metafields] set to [null]. *)
let clear_metafields (t : t) : t = Input.clear "metafields" t

(** [clear_source_name t] is [t] with [sourceName] set to [null]. *)
let clear_source_name (t : t) : t = Input.clear "sourceName" t
