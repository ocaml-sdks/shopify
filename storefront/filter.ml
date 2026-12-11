(** The object type [Filter].

A filter option available on collection and search results pages. Each filter includes a type, display label, and selectable values that customers can use to narrow down products.

The {{:https://shopify.dev/docs/api/storefront/current/objects/FilterValue} [FilterValue]} objects contain an {{:https://shopify.dev/docs/api/storefront/current/objects/FilterValue#field-FilterValue.fields.input} [input]} field that you can combine to {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/products-collections/filter-products} build dynamic filtering queries}. Merchants {{:https://help.shopify.com/manual/online-store/search-and-discovery/filters} configure available filters} using the Shopify Search & Discovery app. *)

open Graphql_select

type t = Types.filter

(** A unique identifier. *)
let id : (string, t) Selection.t =
  Field.scalar "id" "String" Field.(non_null named) Jsont.string

(** A human-friendly string for this filter. *)
let label : (string, t) Selection.t =
  Field.scalar "label" "String" Field.(non_null named) Jsont.string

(** Describes how to present the filter values. Returns a value only for filters of type [LIST]. Returns null for other types. *)
let presentation : (Types.filter_presentation option, t) Selection.t =
  Field.scalar "presentation" "FilterPresentation" Field.named
    Filter_presentation.jsont

(** An enumeration that denotes the type of data this filter represents. *)
let type_ : (Types.filter_type, t) Selection.t =
  Field.scalar "type" "FilterType" Field.(non_null named) Filter_type.jsont

(** The list of values for this filter. *)
let values (sel : ('a, Types.filter_value) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "values" "FilterValue" Field.(non_null (list (non_null named))) sel
