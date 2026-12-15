(** The input object [PriceRangeFilter].

A price range for filtering products in a collection. Used by the {{:https://shopify.dev/docs/api/storefront/current/input-objects/ProductFilter} [ProductFilter]} input's {{:https://shopify.dev/docs/api/storefront/current/input-objects/ProductFilter#fields-price} [price]} field.

Note: Omitting the {{:https://shopify.dev/docs/api/storefront/current/input-objects/PriceRangeFilter#fields-max} maximum} returns all products above the {{:https://shopify.dev/docs/api/storefront/current/input-objects/PriceRangeFilter#fields-min} minimum}. *)

open Graphql_select

type t = Types.price_range_filter

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_min]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [min]: The minimum price in the range. Defaults to zero.}
 {- [max]: The maximum price in the range. Empty indicates no max price.}} *)
let make ?min ?max () : t =
  Input.make
    [ Input.opt "min" Jsont.number min; Input.opt "max" Jsont.number max ]

(** [clear_min t] is [t] with the field [min] set to [null], whatever [make] gave it. This is not the same as leaving [~min] out of [make]: see {!make}. *)
let clear_min (t : t) : t = Input.clear "min" t

(** [clear_max t] is [t] with the field [max] set to [null], whatever [make] gave it. This is not the same as leaving [~max] out of [make]: see {!make}. *)
let clear_max (t : t) : t = Input.clear "max" t
