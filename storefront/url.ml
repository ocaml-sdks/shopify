(** The scalar [URL].

Represents an {{:https://datatracker.ietf.org/doc/html/rfc3986} RFC 3986} and {{:https://datatracker.ietf.org/doc/html/rfc3987} RFC 3987}-compliant URI string.

For example, ["https://example.myshopify.com"] is a valid URL. It includes a scheme ([https]) and a host ([example.myshopify.com]). *)

type t = Types.url = Url of string [@@unboxed]

let of_string s = Url s
let to_string (Url s) = s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy (Jsont.map ~kind:"URL" ~dec:of_string ~enc:to_string Jsont.string))
