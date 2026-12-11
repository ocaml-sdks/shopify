(** The object type [ProductOptionValueSwatch].

A visual representation for a {{:https://shopify.dev/docs/api/storefront/current/objects/ProductOptionValue} [ProductOptionValue]}, such as a color or image. Swatches help customers visualize options like "Red" or "Blue" without relying solely on text labels. *)

open Graphql_select

type t = Types.product_option_value_swatch

(** The swatch color. *)
let color : (Types.color option, t) Selection.t =
  Field.scalar "color" "Color" Field.named Color.jsont

(** The swatch image. *)
let image (sel : ('a, Types.media) Selection.t) : ('a option, t) Selection.t =
  Field.obj "image" "Media" Field.named sel
