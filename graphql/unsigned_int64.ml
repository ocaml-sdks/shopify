(** The scalar [UnsignedInt64].

An unsigned 64-bit integer. Represents whole numeric values between 0 and 2^64 - 1 encoded as a string of base-10 digits.

Example value: ["50"]. *)

type t = Types.unsigned_int64 = Unsigned_int64 of string [@@unboxed]

let of_string s = Unsigned_int64 s
let to_string (Unsigned_int64 s) = s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"UnsignedInt64" ~dec:of_string ~enc:to_string
         Jsont.string))
