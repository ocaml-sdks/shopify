(** The object type [CustomerAddressUpdatePayload].

Return type for [customerAddressUpdate] mutation. *)

open Graphql_select

type t = Types.customer_address_update_payload

(** The customer’s updated mailing address. *)
let customer_address (sel : ('a, Types.mailing_address) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "customerAddress" "MailingAddress" Field.named sel

(** The list of errors that occurred from executing the mutation. *)
let customer_user_errors (sel : ('a, Types.customer_user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "customerUserErrors" "CustomerUserError"
    Field.(non_null (list (non_null named)))
    sel

include (
  struct
    let user_errors (sel : ('a, Types.user_error) Selection.t) :
        ('a list, t) Selection.t =
      Field.obj "userErrors" "UserError"
        Field.(non_null (list (non_null named)))
        sel
  end :
    sig
      val user_errors :
        ('a, Types.user_error) Selection.t -> ('a list, t) Selection.t
      [@@ocaml.deprecated "Use `customerUserErrors` instead."]
      (** The list of errors that occurred from executing the mutation. *)
    end)
