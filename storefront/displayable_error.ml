(** The interface [DisplayableError].

Represents an error in the input of a mutation. *)

open Graphql_select

type t = Types.displayable_error

(** The path to the input field that caused the error. *)
let field : (string list option, t) Selection.t =
  Field.scalar "field" "String" Field.(list (non_null named)) Jsont.string

(** The error message. *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string

(** [on_cart_user_error sel] is [sel] on the objects of type [CartUserError], and [None] on the others. *)
let on_cart_user_error (sel : ('a, Types.cart_user_error) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CartUserError" [ "CartUserError" ] sel

(** [on_customer_user_error sel] is [sel] on the objects of type [CustomerUserError], and [None] on the others. *)
let on_customer_user_error (sel : ('a, Types.customer_user_error) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CustomerUserError" [ "CustomerUserError" ] sel

(** [on_metafield_delete_user_error sel] is [sel] on the objects of type [MetafieldDeleteUserError], and [None] on the others. *)
let on_metafield_delete_user_error
    (sel : ('a, Types.metafield_delete_user_error) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MetafieldDeleteUserError" [ "MetafieldDeleteUserError" ] sel

(** [on_metafields_set_user_error sel] is [sel] on the objects of type [MetafieldsSetUserError], and [None] on the others. *)
let on_metafields_set_user_error
    (sel : ('a, Types.metafields_set_user_error) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MetafieldsSetUserError" [ "MetafieldsSetUserError" ] sel

(** [on_user_error sel] is [sel] on the objects of type [UserError], and [None] on the others. *)
let on_user_error (sel : ('a, Types.user_error) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UserError" [ "UserError" ] sel

(** [on_user_errors_shop_pay_payment_request_session_user_errors sel] is [sel] on the objects of type [UserErrorsShopPayPaymentRequestSessionUserErrors], and [None] on the others. *)
let on_user_errors_shop_pay_payment_request_session_user_errors
    (sel :
      ( 'a,
        Types.user_errors_shop_pay_payment_request_session_user_errors )
      Selection.t) : ('a option, t) Selection.t =
  Field.on "UserErrorsShopPayPaymentRequestSessionUserErrors"
    [ "UserErrorsShopPayPaymentRequestSessionUserErrors" ]
    sel
