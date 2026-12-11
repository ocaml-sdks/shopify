(** The object type [ShopPayPaymentRequestImage].

Represents an image for a Shop Pay payment request line item. *)

open Graphql_select

type t = Types.shop_pay_payment_request_image

(** The alt text of the image. *)
let alt : (string option, t) Selection.t =
  Field.scalar "alt" "String" Field.named Jsont.string

(** The source URL of the image. *)
let url : (string, t) Selection.t =
  Field.scalar "url" "String" Field.(non_null named) Jsont.string
