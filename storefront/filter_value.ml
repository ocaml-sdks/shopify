(** The object type [FilterValue].

A selectable option within a {{:https://shopify.dev/docs/api/storefront/current/objects/Filter} [Filter]}, such as a specific color, size, or product type. Each value includes a count of matching results and a human-readable label for display.

The {{:https://shopify.dev/docs/api/storefront/current/objects/FilterValue#field-FilterValue.fields.input} [input]} field provides ready-to-use JSON for building dynamic filtering interfaces. You can combine the [input] values from multiple selected {{:https://shopify.dev/docs/api/storefront/current/objects/FilterValue} [FilterValue]} objects to construct filter queries. Visual representations are available through the {{:https://shopify.dev/docs/api/storefront/current/objects/FilterValue#field-FilterValue.fields.image} [image]} or {{:https://shopify.dev/docs/api/storefront/current/objects/FilterValue#field-FilterValue.fields.swatch} [swatch]} fields when the parent filter's presentation type supports them. *)

open Graphql_select

type t = Types.filter_value

(** The number of results that match this filter value. *)
let count : (int, t) Selection.t =
  Field.scalar "count" "Int" Field.(non_null named) Scalar.small_int

(** A unique identifier. *)
let id : (string, t) Selection.t =
  Field.scalar "id" "String" Field.(non_null named) Jsont.string

(** The visual representation when the filter's presentation is [IMAGE]. *)
let image (sel : ('a, Types.media_image) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "image" "MediaImage" Field.named sel

(** An input object that can be used to filter by this value on the parent field.

The value is provided as a helper for building dynamic filtering UI. For example, if you have a list of selected [FilterValue] objects, you can combine their respective [input] values to use in a subsequent query. *)
let input : (Jsont.json, t) Selection.t =
  Field.scalar "input" "JSON" Field.(non_null named) Jsont.json

(** A human-friendly string for this filter value. *)
let label : (string, t) Selection.t =
  Field.scalar "label" "String" Field.(non_null named) Jsont.string

(** The visual representation when the filter's presentation is [SWATCH]. *)
let swatch (sel : ('a, Types.swatch) Selection.t) : ('a option, t) Selection.t =
  Field.obj "swatch" "Swatch" Field.named sel
