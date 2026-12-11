(** The object type [SellingPlanOption].

An option provided by a Selling Plan. *)

open Graphql_select

type t = Types.selling_plan_option

(** The name of the option (ie "Delivery every"). *)
let name : (string option, t) Selection.t =
  Field.scalar "name" "String" Field.named Jsont.string

(** The value of the option (ie "Month"). *)
let value : (string option, t) Selection.t =
  Field.scalar "value" "String" Field.named Jsont.string
