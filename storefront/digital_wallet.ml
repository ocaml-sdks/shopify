(** The enum [DigitalWallet].

Digital wallet, such as Apple Pay, which can be used for accelerated checkouts.

{ul
 {- [`APPLE_PAY]: Apple Pay.}
 {- [`ANDROID_PAY]: Android Pay.}
 {- [`GOOGLE_PAY]: Google Pay.}
 {- [`SHOPIFY_PAY]: Shopify Pay.}} *)

type t = Types.digital_wallet

let to_string : t -> string = function
  | `APPLE_PAY -> "APPLE_PAY"
  | `ANDROID_PAY -> "ANDROID_PAY"
  | `GOOGLE_PAY -> "GOOGLE_PAY"
  | `SHOPIFY_PAY -> "SHOPIFY_PAY"
  | `Unknown s -> s

let of_string : string -> t = function
  | "APPLE_PAY" -> `APPLE_PAY
  | "ANDROID_PAY" -> `ANDROID_PAY
  | "GOOGLE_PAY" -> `GOOGLE_PAY
  | "SHOPIFY_PAY" -> `SHOPIFY_PAY
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DigitalWallet" ~dec:of_string ~enc:to_string
         Jsont.string))
