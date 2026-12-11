(** The object type [ProductPriceRange].

The minimum and maximum prices across all variants of a {{:https://shopify.dev/docs/api/storefront/current/objects/Product} [Product]}. *)

open Graphql_select

type t = Types.product_price_range

(** The highest variant's price. *)
let max_variant_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "maxVariantPrice" "MoneyV2" Field.(non_null named) sel

(** The lowest variant's price. *)
let min_variant_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "minVariantPrice" "MoneyV2" Field.(non_null named) sel
