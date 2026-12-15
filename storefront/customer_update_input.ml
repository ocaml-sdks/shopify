(** The input object [CustomerUpdateInput].

The input fields for updating a {{:https://shopify.dev/docs/api/storefront/current/objects/Customer} [Customer]}. Used by the {{:https://shopify.dev/docs/api/storefront/current/mutations/customerUpdate} [customerUpdate]} mutation.

Caution: Updating the password invalidates all existing access tokens, including the one used to perform the mutation. The response returns a new access token. Ensure your app handles the new token returned in the response to avoid logging the customer out. *)

open Graphql_select

type t = Types.customer_update_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_first_name]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_first_name t] is [t] with the field [firstName] set to [null], whatever [make] gave it. This is not the same as leaving [~first_name] out of [make]: see {!make}. *)
let clear_first_name (t : t) : t = Input.clear "firstName" t

(** [clear_last_name t] is [t] with the field [lastName] set to [null], whatever [make] gave it. This is not the same as leaving [~last_name] out of [make]: see {!make}. *)
let clear_last_name (t : t) : t = Input.clear "lastName" t

(** [clear_email t] is [t] with the field [email] set to [null], whatever [make] gave it. This is not the same as leaving [~email] out of [make]: see {!make}. *)
let clear_email (t : t) : t = Input.clear "email" t

(** [clear_phone t] is [t] with the field [phone] set to [null], whatever [make] gave it. This is not the same as leaving [~phone] out of [make]: see {!make}. *)
let clear_phone (t : t) : t = Input.clear "phone" t

(** [clear_password t] is [t] with the field [password] set to [null], whatever [make] gave it. This is not the same as leaving [~password] out of [make]: see {!make}. *)
let clear_password (t : t) : t = Input.clear "password" t

(** [clear_accepts_marketing t] is [t] with the field [acceptsMarketing] set to [null], whatever [make] gave it. This is not the same as leaving [~accepts_marketing] out of [make]: see {!make}. *)
let clear_accepts_marketing (t : t) : t = Input.clear "acceptsMarketing" t
