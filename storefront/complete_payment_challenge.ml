(** The object type [CompletePaymentChallenge].

The action for the 3DS payment redirect. *)

open Graphql_select

type t = Types.complete_payment_challenge

(** The URL for the 3DS payment redirect. *)
let redirect_url : (Types.url option, t) Selection.t =
  Field.scalar "redirectUrl" "URL" Field.named Url.jsont
