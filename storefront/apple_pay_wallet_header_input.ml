(** The input object [ApplePayWalletHeaderInput].

The input fields for submitting wallet payment method information for checkout. *)

open Graphql_select

type t = Types.apple_pay_wallet_header_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~ephemeral_public_key ~public_key_hash ~transaction_id () |> clear_application_data]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [application_data]: The application data for the Apple Pay wallet.}
 {- [ephemeral_public_key]: The ephemeral public key for the Apple Pay wallet.}
 {- [public_key_hash]: The public key hash for the Apple Pay wallet.}
 {- [transaction_id]: The transaction ID for the Apple Pay wallet.}} *)
let make ?application_data ~ephemeral_public_key ~public_key_hash
    ~transaction_id () : t =
  Input.make
    [
      Input.opt "applicationData" Jsont.string application_data;
      Input.field "ephemeralPublicKey" Jsont.string ephemeral_public_key;
      Input.field "publicKeyHash" Jsont.string public_key_hash;
      Input.field "transactionId" Jsont.string transaction_id;
    ]

(** [clear_application_data t] is [t] with the field [applicationData] set to [null], whatever [make] gave it. This is not the same as leaving [~application_data] out of [make]: see {!make}. *)
let clear_application_data (t : t) : t = Input.clear "applicationData" t
