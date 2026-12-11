(** The object type [CustomerAddressDeletePayload].

Return type for [customerAddressDelete] mutation. *)

open Graphql_select

type t = Types.customer_address_delete_payload

(** The list of errors that occurred from executing the mutation. *)
let customer_user_errors (sel : ('a, Types.customer_user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "customerUserErrors" "CustomerUserError"
    Field.(non_null (list (non_null named)))
    sel

(** ID of the deleted customer address. *)
let deleted_customer_address_id : (string option, t) Selection.t =
  Field.scalar "deletedCustomerAddressId" "String" Field.named Jsont.string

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
