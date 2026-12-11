(** The input object [CustomerCreateInput].

The input fields for creating a new {{:https://shopify.dev/docs/api/storefront/current/objects/Customer} [Customer]} account. Used by the {{:https://shopify.dev/docs/api/storefront/current/mutations/customerCreate} [customerCreate]} mutation.

For legacy customer accounts only and requires an email address and password. Optionally accepts the customer's name, phone number, and email marketing consent.

Caution: The password is used for customer authentication. Ensure it's transmitted securely and never logged or stored in plain text. *)

open Graphql_select

type t = Types.customer_create_input

(** [make ()] is the input object with the fields given.

{ul
 {- [first_name]: The customer’s first name.}
 {- [last_name]: The customer’s last name.}
 {- [email]: The customer’s email.}
 {- [phone]: A unique phone number for the customer.

Formatted using E.164 standard. For example, {e +16135551111}.}
 {- [password]: The login password used by the customer.}
 {- [accepts_marketing]: Indicates whether the customer has consented to be sent marketing material via email.}} *)
let make ?first_name ?last_name ~email ?phone ~password ?accepts_marketing () :
    t =
  Input.make
    [
      Input.opt "firstName" Jsont.string first_name;
      Input.opt "lastName" Jsont.string last_name;
      Input.field "email" Jsont.string email;
      Input.opt "phone" Jsont.string phone;
      Input.field "password" Jsont.string password;
      Input.opt "acceptsMarketing" Jsont.bool accepts_marketing;
    ]

(** [clear_first_name t] is [t] with [firstName] set to [null]. *)
let clear_first_name (t : t) : t = Input.clear "firstName" t

(** [clear_last_name t] is [t] with [lastName] set to [null]. *)
let clear_last_name (t : t) : t = Input.clear "lastName" t

(** [clear_phone t] is [t] with [phone] set to [null]. *)
let clear_phone (t : t) : t = Input.clear "phone" t

(** [clear_accepts_marketing t] is [t] with [acceptsMarketing] set to [null]. *)
let clear_accepts_marketing (t : t) : t = Input.clear "acceptsMarketing" t
