(** The object type [ProductOptionValue].

A specific value for a {{:https://shopify.dev/docs/api/storefront/current/objects/ProductOption} [ProductOption]}, such as "Red" or "Blue" for a "Color" option. Option values combine across different options to create {{:https://shopify.dev/docs/api/storefront/current/objects/ProductVariant} [ProductVariant]} objects.

Each value can include a visual swatch that displays a color or image. The {{:https://shopify.dev/docs/api/storefront/current/objects/ProductOptionValue#field-ProductOptionValue.fields.firstSelectableVariant} [firstSelectableVariant]} field returns the variant that combines this option value with the lowest-position values for all other options. This is useful for building product selection interfaces.

Learn more about {{:https://shopify.dev/docs/apps/build/product-merchandising/products-and-collections} Shopify's product model}. *)

open Graphql_select

type t = Types.product_option_value

(** The product variant that combines this option value with the lowest-position option values for all other options.

This field will always return a variant, provided a variant including this option value exists. *)
let first_selectable_variant (sel : ('a, Types.product_variant) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "firstSelectableVariant" "ProductVariant" Field.named sel

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The name of the product option value. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The swatch of the product option value. *)
let swatch (sel : ('a, Types.product_option_value_swatch) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "swatch" "ProductOptionValueSwatch" Field.named sel

(** [lookup sel ids] is [sel] on the objects of type [ProductOptionValue] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProductOptionValue" sel ids
