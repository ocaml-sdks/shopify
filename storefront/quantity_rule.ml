(** The object type [QuantityRule].

The quantity rule for the product variant in a given context. *)

open Graphql_select

type t = Types.quantity_rule

(** The value that specifies the quantity increment between minimum and maximum of the rule. Only quantities divisible by this value will be considered valid.

The increment must be lower than or equal to the minimum and the maximum, and both minimum and maximum must be divisible by this value. *)
let increment : (int, t) Selection.t =
  Field.scalar "increment" "Int" Field.(non_null named) Scalar.small_int

(** An optional value that defines the highest allowed quantity purchased by the customer. If defined, maximum must be lower than or equal to the minimum and must be a multiple of the increment. *)
let maximum : (int option, t) Selection.t =
  Field.scalar "maximum" "Int" Field.named Scalar.small_int

(** The value that defines the lowest allowed quantity purchased by the customer. The minimum must be a multiple of the quantity rule's increment. *)
let minimum : (int, t) Selection.t =
  Field.scalar "minimum" "Int" Field.(non_null named) Scalar.small_int
