(** The object type [SearchQuerySuggestion].

A suggested search term returned by the {{:https://shopify.dev/docs/api/storefront/current/queries/predictiveSearch} [predictiveSearch]} query. Query suggestions help customers refine their searches by showing relevant terms as they type.

The {{:https://shopify.dev/docs/api/storefront/current/objects/SearchQuerySuggestion#field-SearchQuerySuggestion.fields.text} [text]} field provides the plain suggestion, while {{:https://shopify.dev/docs/api/storefront/current/objects/SearchQuerySuggestion#field-SearchQuerySuggestion.fields.styledText} [styledText]} includes HTML tags to highlight matching portions. Implements {{:https://shopify.dev/docs/api/storefront/current/interfaces/Trackable} [Trackable]} for analytics reporting on search traffic origins. *)

open Graphql_select

type t = Types.search_query_suggestion

(** The text of the search query suggestion with highlighted HTML tags. *)
let styled_text : (string, t) Selection.t =
  Field.scalar "styledText" "String" Field.(non_null named) Jsont.string

(** The text of the search query suggestion. *)
let text : (string, t) Selection.t =
  Field.scalar "text" "String" Field.(non_null named) Jsont.string

(** URL parameters to be added to a page URL to track the origin of on-site search traffic for {{:https://help.shopify.com/manual/reports-and-analytics/shopify-reports/report-types/default-reports/behaviour-reports} analytics reporting}. Returns a result when accessed through the {{:https://shopify.dev/docs/api/storefront/current/queries/search} search} or {{:https://shopify.dev/docs/api/storefront/current/queries/predictiveSearch} predictiveSearch} queries, otherwise returns null. *)
let tracking_parameters : (string option, t) Selection.t =
  Field.scalar "trackingParameters" "String" Field.named Jsont.string
