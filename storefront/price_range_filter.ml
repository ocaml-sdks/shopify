(** The input object [PriceRangeFilter].

A price range for filtering products in a collection. Used by the {{:https://shopify.dev/docs/api/storefront/current/input-objects/ProductFilter} [ProductFilter]} input's {{:https://shopify.dev/docs/api/storefront/current/input-objects/ProductFilter#fields-price} [price]} field.

Note: Omitting the {{:https://shopify.dev/docs/api/storefront/current/input-objects/PriceRangeFilter#fields-max} maximum} returns all products above the {{:https://shopify.dev/docs/api/storefront/current/input-objects/PriceRangeFilter#fields-min} minimum}. *)

open Graphql_select

type t = Types.price_range_filter

(** [make ()] is the input object with the fields given.

{ul
 {- [min]: The minimum price in the range. Defaults to zero.}
 {- [max]: The maximum price in the range. Empty indicates no max price.}} *)
let make ?min ?max () : t =
  Input.make
    [ Input.opt "min" Jsont.number min; Input.opt "max" Jsont.number max ]

(** [clear_min t] is [t] with [min] set to [null]. *)
let clear_min (t : t) : t = Input.clear "min" t

(** [clear_max t] is [t] with [max] set to [null]. *)
let clear_max (t : t) : t = Input.clear "max" t
