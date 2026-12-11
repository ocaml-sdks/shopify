(** The scalar [Color].

A string containing a hexadecimal representation of a color.

For example, "#6A8D48". *)

type t = Types.color = Color of string [@@unboxed]

let of_string s = Color s
let to_string (Color s) = s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy (Jsont.map ~kind:"Color" ~dec:of_string ~enc:to_string Jsont.string))
