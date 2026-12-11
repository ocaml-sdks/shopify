(** The union [CartCompletionAttemptResult].

The result of a cart completion attempt. *)

open Graphql_select

type t = Types.cart_completion_attempt_result

(** [on_cart_completion_action_required sel] is [sel] on the objects of type [CartCompletionActionRequired], and [None] on the others. *)
let on_cart_completion_action_required
    (sel : ('a, Types.cart_completion_action_required) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CartCompletionActionRequired" [ "CartCompletionActionRequired" ] sel

(** [on_cart_completion_failed sel] is [sel] on the objects of type [CartCompletionFailed], and [None] on the others. *)
let on_cart_completion_failed
    (sel : ('a, Types.cart_completion_failed) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CartCompletionFailed" [ "CartCompletionFailed" ] sel

(** [on_cart_completion_processing sel] is [sel] on the objects of type [CartCompletionProcessing], and [None] on the others. *)
let on_cart_completion_processing
    (sel : ('a, Types.cart_completion_processing) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CartCompletionProcessing" [ "CartCompletionProcessing" ] sel

(** [on_cart_completion_success sel] is [sel] on the objects of type [CartCompletionSuccess], and [None] on the others. *)
let on_cart_completion_success
    (sel : ('a, Types.cart_completion_success) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CartCompletionSuccess" [ "CartCompletionSuccess" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(cart_completion_action_required :
       ('a, Types.cart_completion_action_required) Selection.t option)
    ?(cart_completion_failed :
       ('a, Types.cart_completion_failed) Selection.t option)
    ?(cart_completion_processing :
       ('a, Types.cart_completion_processing) Selection.t option)
    ?(cart_completion_success :
       ('a, Types.cart_completion_success) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "CartCompletionActionRequired"
           [ "CartCompletionActionRequired" ])
        cart_completion_action_required;
      Option.map
        (Field.case "CartCompletionFailed" [ "CartCompletionFailed" ])
        cart_completion_failed;
      Option.map
        (Field.case "CartCompletionProcessing" [ "CartCompletionProcessing" ])
        cart_completion_processing;
      Option.map
        (Field.case "CartCompletionSuccess" [ "CartCompletionSuccess" ])
        cart_completion_success;
    ]
