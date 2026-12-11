(** The object type [Count].

Details for count of elements. *)

open Graphql_select

type t = Types.count

(** Count of elements. *)
let count : (int, t) Selection.t =
  Field.scalar "count" "Int" Field.(non_null named) Scalar.small_int

(** Precision of count, how exact is the value. *)
let precision : (Types.count_precision, t) Selection.t =
  Field.scalar "precision" "CountPrecision"
    Field.(non_null named)
    Count_precision.jsont
