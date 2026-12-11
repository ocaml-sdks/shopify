(** The input object [MetafieldFilter].

Filters products in a collection by matching a specific metafield value. Used by the {{:https://shopify.dev/docs/api/storefront/current/input-objects/ProductFilter} [ProductFilter]} input's [productMetafield] and [variantMetafield] fields.

Supports the following metafield types: [number_integer], [number_decimal], [single_line_text_field], and [boolean]. *)

open Graphql_select

type t = Types.metafield_filter

(** [make ()] is the input object with the fields given.

{ul
 {- [namespace]: The namespace of the metafield to filter on.}
 {- [key]: The key of the metafield to filter on.}
 {- [value]: The value of the metafield.}} *)
let make ~namespace ~key ~value () : t =
  Input.make
    [
      Input.field "namespace" Jsont.string namespace;
      Input.field "key" Jsont.string key;
      Input.field "value" Jsont.string value;
    ]
