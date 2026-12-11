(** The object type [CustomerRecoverPayload].

Return type for [customerRecover] mutation. *)

open Graphql_select

type t = Types.customer_recover_payload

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
