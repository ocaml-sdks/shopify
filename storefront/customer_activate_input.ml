(** The input object [CustomerActivateInput].

The input fields to activate a customer. *)

open Graphql_select

type t = Types.customer_activate_input

(** [make ()] is the input object with the fields given.

{ul
 {- [activation_token]: The activation token required to activate the customer.}
 {- [password]: New password that will be set during activation.}} *)
let make ~activation_token ~password () : t =
  Input.make
    [
      Input.field "activationToken" Jsont.string activation_token;
      Input.field "password" Jsont.string password;
    ]
