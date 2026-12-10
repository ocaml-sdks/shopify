(** The enum [CombinedListingsRole].

The role of the combined listing.

{ul
 {- [`PARENT]: The product is the parent of a combined listing.}
 {- [`CHILD]: The product is the child of a combined listing.}} *)

type t = Types.combined_listings_role

let to_string : t -> string = function
  | `PARENT -> "PARENT"
  | `CHILD -> "CHILD"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PARENT" -> `PARENT
  | "CHILD" -> `CHILD
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CombinedListingsRole" ~dec:of_string ~enc:to_string
         Jsont.string))
