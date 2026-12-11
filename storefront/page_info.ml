(** The object type [PageInfo].

Returns information about pagination in a connection, in accordance with the {{:https://relay.dev/graphql/connections.htm#sec-undefined.PageInfo} Relay specification}. For more information, please read our {{:https://shopify.dev/api/usage/pagination-graphql} GraphQL Pagination Usage Guide}. *)

open Graphql_select

type t = Types.page_info

(** The cursor corresponding to the last node in edges. *)
let end_cursor : (string option, t) Selection.t =
  Field.scalar "endCursor" "String" Field.named Jsont.string

(** Whether there are more pages to fetch following the current page. *)
let has_next_page : (bool, t) Selection.t =
  Field.scalar "hasNextPage" "Boolean" Field.(non_null named) Jsont.bool

(** Whether there are any pages prior to the current page. *)
let has_previous_page : (bool, t) Selection.t =
  Field.scalar "hasPreviousPage" "Boolean" Field.(non_null named) Jsont.bool

(** The cursor corresponding to the first node in edges. *)
let start_cursor : (string option, t) Selection.t =
  Field.scalar "startCursor" "String" Field.named Jsont.string
