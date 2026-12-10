(** The enum [CustomerState].

The valid values for the state of a customer's account with a shop.

{ul
 {- [`DECLINED]: The customer declined the email invite to create an account.}
 {- [`DISABLED]: The customer doesn't have an active account. Customer accounts can be disabled from the Shopify admin at any time.}
 {- [`ENABLED]: The customer has created a legacy customer account, or has signed in to the shop's customer accounts.}
 {- [`INVITED]: The customer has received an email invite to create an account.}} *)

type t = Types.customer_state

let to_string : t -> string = function
  | `DECLINED -> "DECLINED"
  | `DISABLED -> "DISABLED"
  | `ENABLED -> "ENABLED"
  | `INVITED -> "INVITED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "DECLINED" -> `DECLINED
  | "DISABLED" -> `DISABLED
  | "ENABLED" -> `ENABLED
  | "INVITED" -> `INVITED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CustomerState" ~dec:of_string ~enc:to_string
         Jsont.string))
