(** The object type [CartLineCost].

Cost breakdown for a single line item in a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} cart}. Includes the per-unit price, the subtotal before line-level discounts, and the final total amount the buyer pays.

The {{:https://shopify.dev/docs/api/storefront/current/objects/CartLineCost#field-CartLineCost.fields.compareAtAmountPerQuantity} [compareAtAmountPerQuantity]} field shows the original price when the item is on sale, enabling the display of savings to customers. *)

open Graphql_select

type t = Types.cart_line_cost

(** The amount of the merchandise line. *)
let amount_per_quantity (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "amountPerQuantity" "MoneyV2" Field.(non_null named) sel

(** The compare at amount of the merchandise line. *)
let compare_at_amount_per_quantity (sel : ('a, Types.money_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "compareAtAmountPerQuantity" "MoneyV2" Field.named sel

(** The cost of the merchandise line before line-level discounts. *)
let subtotal_amount (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "subtotalAmount" "MoneyV2" Field.(non_null named) sel

(** The total cost of the merchandise line. *)
let total_amount (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "totalAmount" "MoneyV2" Field.(non_null named) sel
