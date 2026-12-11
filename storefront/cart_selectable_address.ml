(** The object type [CartSelectableAddress].

A selectable delivery address for a cart. *)

open Graphql_select

type t = Types.cart_selectable_address

(** The delivery address. *)
let address (sel : ('a, Types.cart_address) Selection.t) : ('a, t) Selection.t =
  Field.obj "address" "CartAddress" Field.(non_null named) sel

(** A unique identifier for the address, specific to this cart. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** This delivery address will not be associated with the buyer after a successful checkout. *)
let one_time_use : (bool, t) Selection.t =
  Field.scalar "oneTimeUse" "Boolean" Field.(non_null named) Jsont.bool

(** Sets exactly one address as pre-selected for the buyer. *)
let selected : (bool, t) Selection.t =
  Field.scalar "selected" "Boolean" Field.(non_null named) Jsont.bool
