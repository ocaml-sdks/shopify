(** The input object [ApplePayWalletHeaderInput].

The input fields for submitting wallet payment method information for checkout. *)

open Graphql_select

type t = Types.apple_pay_wallet_header_input

(** [make ()] is the input object with the fields given.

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

(** [clear_application_data t] is [t] with [applicationData] set to [null]. *)
let clear_application_data (t : t) : t = Input.clear "applicationData" t
