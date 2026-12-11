(** The object type [ShopPayPaymentRequestSession].

Represents a Shop Pay payment request session. *)

open Graphql_select

type t = Types.shop_pay_payment_request_session

(** The checkout URL of the Shop Pay payment request session. *)
let checkout_url : (Types.url, t) Selection.t =
  Field.scalar "checkoutUrl" "URL" Field.(non_null named) Url.jsont

include (
  struct
    let payment_request (sel : ('a, Types.shop_pay_payment_request) Selection.t)
        : ('a option, t) Selection.t =
      Field.obj "paymentRequest" "ShopPayPaymentRequest" Field.named sel
  end :
    sig
      val payment_request :
        ('a, Types.shop_pay_payment_request) Selection.t ->
        ('a option, t) Selection.t
      [@@ocaml.deprecated
        "This field is deprecated and will be removed in a future version."]
      (** The payment request associated with the Shop Pay payment request session. *)
    end)

(** The source identifier of the Shop Pay payment request session. *)
let source_identifier : (string, t) Selection.t =
  Field.scalar "sourceIdentifier" "String" Field.(non_null named) Jsont.string

(** The token of the Shop Pay payment request session. *)
let token : (string, t) Selection.t =
  Field.scalar "token" "String" Field.(non_null named) Jsont.string
