(** The input object [CustomerUpdateInput].

The input fields for updating a {{:https://shopify.dev/docs/api/storefront/current/objects/Customer} [Customer]}. Used by the {{:https://shopify.dev/docs/api/storefront/current/mutations/customerUpdate} [customerUpdate]} mutation.

Caution: Updating the password invalidates all existing access tokens, including the one used to perform the mutation. The response returns a new access token. Ensure your app handles the new token returned in the response to avoid logging the customer out. *)

open Graphql_select

type t = Types.customer_update_input

(** [make ()] is the input object with the fields given.

{ul
 {- [first_name]: The customer’s first name.}
 {- [last_name]: The customer’s last name.}
 {- [email]: The customer’s email.}
 {- [phone]: A unique phone number for the customer.

Formatted using E.164 standard. For example, {e +16135551111}. To remove the phone number, specify [null].}
 {- [password]: The login password used by the customer.}
 {- [accepts_marketing]: Indicates whether the customer has consented to be sent marketing material via email.}} *)
let make ?first_name ?last_name ?email ?phone ?password ?accepts_marketing () :
    t =
  Input.make
    [
      Input.opt "firstName" Jsont.string first_name;
      Input.opt "lastName" Jsont.string last_name;
      Input.opt "email" Jsont.string email;
      Input.opt "phone" Jsont.string phone;
      Input.opt "password" Jsont.string password;
      Input.opt "acceptsMarketing" Jsont.bool accepts_marketing;
    ]

(** [clear_first_name t] is [t] with [firstName] set to [null]. *)
let clear_first_name (t : t) : t = Input.clear "firstName" t

(** [clear_last_name t] is [t] with [lastName] set to [null]. *)
let clear_last_name (t : t) : t = Input.clear "lastName" t

(** [clear_email t] is [t] with [email] set to [null]. *)
let clear_email (t : t) : t = Input.clear "email" t

(** [clear_phone t] is [t] with [phone] set to [null]. *)
let clear_phone (t : t) : t = Input.clear "phone" t

(** [clear_password t] is [t] with [password] set to [null]. *)
let clear_password (t : t) : t = Input.clear "password" t

(** [clear_accepts_marketing t] is [t] with [acceptsMarketing] set to [null]. *)
let clear_accepts_marketing (t : t) : t = Input.clear "acceptsMarketing" t
