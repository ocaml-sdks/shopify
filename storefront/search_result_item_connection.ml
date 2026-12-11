(** The object type [SearchResultItemConnection].

An auto-generated type for paginating through multiple SearchResultItems. *)

open Graphql_select

type t = Types.search_result_item_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.search_result_item_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "SearchResultItemEdge"
    Field.(non_null (list (non_null named)))
    sel

(** A list of available filters. *)
let product_filters (sel : ('a, Types.filter) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "productFilters" "Filter"
    Field.(non_null (list (non_null named)))
    sel

(** The total number of results, up to a maximum of 1,000. If a search matches more than 1,000 results, then it returns 1,000, and pagination returns up to the first 1,000 results. *)
let total_count : (int, t) Selection.t =
  Field.scalar "totalCount" "Int" Field.(non_null named) Scalar.small_int
