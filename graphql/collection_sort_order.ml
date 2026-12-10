(** The enum [CollectionSortOrder].

Specifies the sort order for the products in the collection.

{ul
 {- [`ALPHA_ASC]: Alphabetically, in ascending order (A - Z).}
 {- [`ALPHA_DESC]: Alphabetically, in descending order (Z - A).}
 {- [`BEST_SELLING]: By best-selling products.}
 {- [`MOST_RELEVANT]: By most relevant products.}
 {- [`CREATED]: By date created, in ascending order (oldest - newest).}
 {- [`CREATED_DESC]: By date created, in descending order (newest - oldest).}
 {- [`MANUAL]: In the order set manually by the merchant.}
 {- [`PRICE_ASC]: By price, in ascending order (lowest - highest).}
 {- [`PRICE_DESC]: By price, in descending order (highest - lowest).}} *)

type t = Types.collection_sort_order

let to_string : t -> string = function
  | `ALPHA_ASC -> "ALPHA_ASC"
  | `ALPHA_DESC -> "ALPHA_DESC"
  | `BEST_SELLING -> "BEST_SELLING"
  | `MOST_RELEVANT -> "MOST_RELEVANT"
  | `CREATED -> "CREATED"
  | `CREATED_DESC -> "CREATED_DESC"
  | `MANUAL -> "MANUAL"
  | `PRICE_ASC -> "PRICE_ASC"
  | `PRICE_DESC -> "PRICE_DESC"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ALPHA_ASC" -> `ALPHA_ASC
  | "ALPHA_DESC" -> `ALPHA_DESC
  | "BEST_SELLING" -> `BEST_SELLING
  | "MOST_RELEVANT" -> `MOST_RELEVANT
  | "CREATED" -> `CREATED
  | "CREATED_DESC" -> `CREATED_DESC
  | "MANUAL" -> `MANUAL
  | "PRICE_ASC" -> `PRICE_ASC
  | "PRICE_DESC" -> `PRICE_DESC
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CollectionSortOrder" ~dec:of_string ~enc:to_string
         Jsont.string))
