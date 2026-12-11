(** The enum [CartCardSource].

Represents how credit card details are provided for a direct payment.

{ul
 {- [`SAVED_CREDIT_CARD]: The credit card was provided by a third party and vaulted on their system. Using this value requires a separate permission from Shopify.}} *)

type t = Types.cart_card_source

let to_string : t -> string = function
  | `SAVED_CREDIT_CARD -> "SAVED_CREDIT_CARD"
  | `Unknown s -> s

let of_string : string -> t = function
  | "SAVED_CREDIT_CARD" -> `SAVED_CREDIT_CARD
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CartCardSource" ~dec:of_string ~enc:to_string
         Jsont.string))
