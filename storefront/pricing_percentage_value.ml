(** The object type [PricingPercentageValue].

A percentage discount value applied to cart items or orders. Returned as part of the {{:https://shopify.dev/docs/api/storefront/current/unions/PricingValue} [PricingValue]} union on {{:https://shopify.dev/docs/api/storefront/current/interfaces/DiscountApplication} discount applications}, where it represents discounts calculated as a percentage off rather than a {{:https://shopify.dev/docs/api/storefront/current/objects/MoneyV2} fixed amount}. *)

open Graphql_select

type t = Types.pricing_percentage_value

(** The percentage value of the object. *)
let percentage : (float, t) Selection.t =
  Field.scalar "percentage" "Float" Field.(non_null named) Jsont.number
