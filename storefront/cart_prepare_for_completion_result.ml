(** The union [CartPrepareForCompletionResult].

The result of cart preparation. *)

open Graphql_select

type t = Types.cart_prepare_for_completion_result

(** [on_cart_status_not_ready sel] is [sel] on the objects of type [CartStatusNotReady], and [None] on the others. *)
let on_cart_status_not_ready
    (sel : ('a, Types.cart_status_not_ready) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CartStatusNotReady" [ "CartStatusNotReady" ] sel

(** [on_cart_status_ready sel] is [sel] on the objects of type [CartStatusReady], and [None] on the others. *)
let on_cart_status_ready (sel : ('a, Types.cart_status_ready) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CartStatusReady" [ "CartStatusReady" ] sel

(** [on_cart_throttled sel] is [sel] on the objects of type [CartThrottled], and [None] on the others. *)
let on_cart_throttled (sel : ('a, Types.cart_throttled) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CartThrottled" [ "CartThrottled" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(cart_status_not_ready :
       ('a, Types.cart_status_not_ready) Selection.t option)
    ?(cart_status_ready : ('a, Types.cart_status_ready) Selection.t option)
    ?(cart_throttled : ('a, Types.cart_throttled) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "CartStatusNotReady" [ "CartStatusNotReady" ])
        cart_status_not_ready;
      Option.map
        (Field.case "CartStatusReady" [ "CartStatusReady" ])
        cart_status_ready;
      Option.map (Field.case "CartThrottled" [ "CartThrottled" ]) cart_throttled;
    ]
