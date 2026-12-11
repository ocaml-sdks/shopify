(** The scalar [ISO8601DateTime].

An ISO 8601-encoded datetime *)

type t = Types.iso8601_date_time = Iso8601_date_time of string [@@unboxed]

let of_string s = Iso8601_date_time s
let to_string (Iso8601_date_time s) = s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ISO8601DateTime" ~dec:of_string ~enc:to_string
         Jsont.string))
