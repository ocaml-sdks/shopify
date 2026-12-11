(** The scalar [HTML].

A string containing HTML code. Refer to the {{:https://html.spec.whatwg.org/#elements-3} HTML spec} for a complete list of HTML elements.

Example value: ["<p>Grey cotton knit sweater.</p>"] *)

type t = Types.html = Html of string [@@unboxed]

let of_string s = Html s
let to_string (Html s) = s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy (Jsont.map ~kind:"HTML" ~dec:of_string ~enc:to_string Jsont.string))
