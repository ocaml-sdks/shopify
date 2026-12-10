(** The scalar [Decimal].

A signed decimal number, which supports arbitrary precision and is serialized as a string.

Example values: ["29.99"], ["29.999"]. *)

type t = Types.decimal = Decimal of string [@@unboxed]

let of_string s = Decimal s
let to_string (Decimal s) = s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"Decimal" ~dec:of_string ~enc:to_string Jsont.string))
