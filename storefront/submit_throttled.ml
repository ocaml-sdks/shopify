(** The object type [SubmitThrottled].

Cart submit for checkout completion is throttled. *)

open Graphql_select

type t = Types.submit_throttled

(** UTC date time string that indicates the time after which clients should make their next poll request. Any poll requests sent before this time will be ignored. Use this value to schedule the next poll request. *)
let poll_after : (Ptime.t, t) Selection.t =
  Field.scalar "pollAfter" "DateTime" Field.(non_null named) Scalar.date_time
