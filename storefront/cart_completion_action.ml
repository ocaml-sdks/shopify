(** The union [CartCompletionAction].

The completion action to checkout a cart. *)

open Graphql_select

type t = Types.cart_completion_action

(** [on_complete_payment_challenge sel] is [sel] on the objects of type [CompletePaymentChallenge], and [None] on the others. *)
let on_complete_payment_challenge
    (sel : ('a, Types.complete_payment_challenge) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CompletePaymentChallenge" [ "CompletePaymentChallenge" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(complete_payment_challenge :
       ('a, Types.complete_payment_challenge) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "CompletePaymentChallenge" [ "CompletePaymentChallenge" ])
        complete_payment_challenge;
    ]
