(** The object type [ProductVariantComponent].

An individual product variant included in a {{:https://shopify.dev/docs/apps/build/product-merchandising/bundles} fixed bundle}. Fixed bundles group multiple products together and sell them as a single unit, with the bundle's inventory determined by its components.

Access components through the [ProductVariant] object's {{:https://shopify.dev/docs/api/storefront/current/objects/ProductVariant#field-ProductVariant.fields.components} [components]} field. *)

open Graphql_select

type t = Types.product_variant_component

(** The product variant object that the component belongs to. *)
let product_variant (sel : ('a, Types.product_variant) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "productVariant" "ProductVariant" Field.(non_null named) sel

(** The quantity of component present in the bundle. *)
let quantity : (int, t) Selection.t =
  Field.scalar "quantity" "Int" Field.(non_null named) Scalar.small_int
