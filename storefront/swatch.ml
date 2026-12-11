(** The object type [Swatch].

A visual representation for filter values, containing a color, an image, or both. The {{:https://shopify.dev/docs/api/storefront/current/objects/FilterValue} [FilterValue]} object's {{:https://shopify.dev/docs/api/storefront/current/objects/FilterValue#field-FilterValue.fields.swatch} [swatch]} field returns this when the filter's presentation is set to [SWATCH]. *)

open Graphql_select

type t = Types.swatch

(** The swatch color. *)
let color : (Types.color option, t) Selection.t =
  Field.scalar "color" "Color" Field.named Color.jsont

(** The swatch image. *)
let image (sel : ('a, Types.media_image) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "image" "MediaImage" Field.named sel
