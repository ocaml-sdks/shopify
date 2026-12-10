(** The object type [Count].

A numeric count with precision information indicating whether the count is exact or an estimate. *)

open Graphql_select

type t = Types.count

(** The count of elements. *)
let count : (int, t) Selection.t =
  Field.scalar "count" "Int" Field.(non_null named) Scalar.small_int

(** The count's precision, or the exactness of the value. *)
let precision : (Types.count_precision, t) Selection.t =
  Field.scalar "precision" "CountPrecision"
    Field.(non_null named)
    Count_precision.jsont
