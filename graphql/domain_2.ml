(** The object type [Domain].

A unique string that represents the address of a Shopify store on the Internet. *)

open Graphql_select

type t = Types.domain

(** The host name of the domain. For example, [example.com]. *)
let host : (string, t) Selection.t =
  Field.scalar "host" "String" Field.(non_null named) Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Whether SSL is enabled. *)
let ssl_enabled : (bool, t) Selection.t =
  Field.scalar "sslEnabled" "Boolean" Field.(non_null named) Jsont.bool

(** The URL of the domain (for example, [https://example.com]). *)
let url : (Types.url, t) Selection.t =
  Field.scalar "url" "URL" Field.(non_null named) Url.jsont

(** [lookup sel ids] is [sel] on the objects of type [Domain] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Domain" sel ids
