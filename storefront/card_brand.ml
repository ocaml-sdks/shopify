(** The enum [CardBrand].

Card brand, such as Visa or Mastercard, which can be used for payments.

{ul
 {- [`VISA]: Visa.}
 {- [`MASTERCARD]: Mastercard.}
 {- [`DISCOVER]: Discover.}
 {- [`AMERICAN_EXPRESS]: American Express.}
 {- [`DINERS_CLUB]: Diners Club.}
 {- [`JCB]: JCB.}} *)

type t = Types.card_brand

let to_string : t -> string = function
  | `VISA -> "VISA"
  | `MASTERCARD -> "MASTERCARD"
  | `DISCOVER -> "DISCOVER"
  | `AMERICAN_EXPRESS -> "AMERICAN_EXPRESS"
  | `DINERS_CLUB -> "DINERS_CLUB"
  | `JCB -> "JCB"
  | `Unknown s -> s

let of_string : string -> t = function
  | "VISA" -> `VISA
  | "MASTERCARD" -> `MASTERCARD
  | "DISCOVER" -> `DISCOVER
  | "AMERICAN_EXPRESS" -> `AMERICAN_EXPRESS
  | "DINERS_CLUB" -> `DINERS_CLUB
  | "JCB" -> `JCB
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CardBrand" ~dec:of_string ~enc:to_string Jsont.string))
