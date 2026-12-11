(** The input object [CustomerResetInput].

The input fields to reset a customer's password. *)

open Graphql_select

type t = Types.customer_reset_input

(** [make ()] is the input object with the fields given.

{ul
 {- [reset_token]: The reset token required to reset the customer’s password.}
 {- [password]: New password that will be set as part of the reset password process.}} *)
let make ~reset_token ~password () : t =
  Input.make
    [
      Input.field "resetToken" Jsont.string reset_token;
      Input.field "password" Jsont.string password;
    ]
