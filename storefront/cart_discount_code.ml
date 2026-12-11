(** The object type [CartDiscountCode].

A discount code applied to a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]}. Discount codes are case-insensitive and can be added using the {{:https://shopify.dev/docs/api/storefront/current/mutations/cartDiscountCodesUpdate} [cartDiscountCodesUpdate]} mutation.

The {{:https://shopify.dev/docs/api/storefront/current/objects/CartDiscountCode#field-CartDiscountCode.fields.applicable} [applicable]} field indicates whether the code applies to the cart's current contents, which might change as items are added or removed. *)

open Graphql_select

type t = Types.cart_discount_code

(** Whether the discount code is applicable to the cart's current contents. *)
let applicable : (bool, t) Selection.t =
  Field.scalar "applicable" "Boolean" Field.(non_null named) Jsont.bool

(** The code for the discount. *)
let code : (string, t) Selection.t =
  Field.scalar "code" "String" Field.(non_null named) Jsont.string
