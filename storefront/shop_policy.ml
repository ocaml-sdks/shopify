(** The object type [ShopPolicy].

Policy that a merchant has configured for their store, such as their refund or privacy policy. *)

open Graphql_select

type t = Types.shop_policy

(** Policy text, maximum size of 64kb. *)
let body : (string, t) Selection.t =
  Field.scalar "body" "String" Field.(non_null named) Jsont.string

(** Policy’s handle. *)
let handle : (string, t) Selection.t =
  Field.scalar "handle" "String" Field.(non_null named) Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Policy’s title. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** Public URL to the policy. *)
let url : (Types.url, t) Selection.t =
  Field.scalar "url" "URL" Field.(non_null named) Url.jsont

(** [lookup sel ids] is [sel] on the objects of type [ShopPolicy] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ShopPolicy" sel ids
