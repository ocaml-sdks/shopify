(** The object type [UrlRedirectConnection].

An auto-generated type for paginating through multiple UrlRedirects. *)

open Graphql_select

type t = Types.url_redirect_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.url_redirect_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "UrlRedirectEdge"
    Field.(non_null (list (non_null named)))
    sel
