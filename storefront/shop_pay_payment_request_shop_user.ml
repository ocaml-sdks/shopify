(** The object type [ShopPayPaymentRequestShopUser].

Represents the Shop user that authorized a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_shop_user

(** The public ID of the Shop user. *)
let public_id : (string option, t) Selection.t =
  Field.scalar "publicId" "String" Field.named Jsont.string
