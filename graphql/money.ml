(** The scalar [Money].

A monetary value string without a currency symbol or code. Example value: ["100.57"]. *)

type t = Types.money = Money of string [@@unboxed]

let of_string s = Money s
let to_string (Money s) = s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy (Jsont.map ~kind:"Money" ~dec:of_string ~enc:to_string Jsont.string))
