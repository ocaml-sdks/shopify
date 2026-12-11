(** The object type [CartWarning].

A non-blocking issue that occurred during a cart mutation. Unlike errors, warnings don't prevent the mutation from completing but indicate potential problems that may affect the buyer's experience.

Each warning includes a code identifying the issue type, a human-readable message, and a target ID pointing to the affected resource. *)

open Graphql_select

type t = Types.cart_warning

(** The code of the warning. *)
let code : (Types.cart_warning_code, t) Selection.t =
  Field.scalar "code" "CartWarningCode"
    Field.(non_null named)
    Cart_warning_code.jsont

(** The message text of the warning. *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string

(** The target of the warning. *)
let target : (Types.any Id.t, t) Selection.t =
  Field.scalar "target" "ID" Field.(non_null named) Id.jsont
