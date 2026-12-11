(** The union [CartSubmitForCompletionResult].

The result of cart submit completion. *)

open Graphql_select

type t = Types.cart_submit_for_completion_result

(** [on_submit_already_accepted sel] is [sel] on the objects of type [SubmitAlreadyAccepted], and [None] on the others. *)
let on_submit_already_accepted
    (sel : ('a, Types.submit_already_accepted) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SubmitAlreadyAccepted" [ "SubmitAlreadyAccepted" ] sel

(** [on_submit_failed sel] is [sel] on the objects of type [SubmitFailed], and [None] on the others. *)
let on_submit_failed (sel : ('a, Types.submit_failed) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SubmitFailed" [ "SubmitFailed" ] sel

(** [on_submit_success sel] is [sel] on the objects of type [SubmitSuccess], and [None] on the others. *)
let on_submit_success (sel : ('a, Types.submit_success) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SubmitSuccess" [ "SubmitSuccess" ] sel

(** [on_submit_throttled sel] is [sel] on the objects of type [SubmitThrottled], and [None] on the others. *)
let on_submit_throttled (sel : ('a, Types.submit_throttled) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SubmitThrottled" [ "SubmitThrottled" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(submit_already_accepted :
       ('a, Types.submit_already_accepted) Selection.t option)
    ?(submit_failed : ('a, Types.submit_failed) Selection.t option)
    ?(submit_success : ('a, Types.submit_success) Selection.t option)
    ?(submit_throttled : ('a, Types.submit_throttled) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "SubmitAlreadyAccepted" [ "SubmitAlreadyAccepted" ])
        submit_already_accepted;
      Option.map (Field.case "SubmitFailed" [ "SubmitFailed" ]) submit_failed;
      Option.map (Field.case "SubmitSuccess" [ "SubmitSuccess" ]) submit_success;
      Option.map
        (Field.case "SubmitThrottled" [ "SubmitThrottled" ])
        submit_throttled;
    ]
