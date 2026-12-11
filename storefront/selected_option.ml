(** The object type [SelectedOption].

A name/value pair representing a product option selection on a variant. The {{:https://shopify.dev/docs/api/storefront/current/objects/ProductVariant} [ProductVariant]} object's {{:https://shopify.dev/docs/api/storefront/current/objects/ProductVariant#field-ProductVariant.fields.selectedOptions} [selectedOptions]} field returns this to indicate which options define that variant, such as "Size: Large" or "Color: Red". *)

open Graphql_select

type t = Types.selected_option

(** The product option’s name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The product option’s value. *)
let value : (string, t) Selection.t =
  Field.scalar "value" "String" Field.(non_null named) Jsont.string
