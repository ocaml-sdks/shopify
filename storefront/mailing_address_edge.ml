(** The object type [MailingAddressEdge].

An auto-generated type which holds one MailingAddress and a cursor during pagination. *)

open Graphql_select

type t = Types.mailing_address_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of MailingAddressEdge. *)
let node (sel : ('a, Types.mailing_address) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "MailingAddress" Field.(non_null named) sel
