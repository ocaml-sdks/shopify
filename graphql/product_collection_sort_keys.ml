(** The enum [ProductCollectionSortKeys].

The set of valid sort keys for products belonging to a collection.

{ul
 {- [`BEST_SELLING]: Sort by best selling.}
 {- [`COLLECTION_DEFAULT]: Sort by collection default order.}
 {- [`CREATED]: Sort by creation time.}
 {- [`ID]: Sort by id.}
 {- [`MANUAL]: Sort by manual order.}
 {- [`PRICE]: Sort by price.}
 {- [`RELEVANCE]: Sort by relevance.}
 {- [`TITLE]: Sort by title.}} *)

type t = Types.product_collection_sort_keys

let to_string : t -> string = function
  | `BEST_SELLING -> "BEST_SELLING"
  | `COLLECTION_DEFAULT -> "COLLECTION_DEFAULT"
  | `CREATED -> "CREATED"
  | `ID -> "ID"
  | `MANUAL -> "MANUAL"
  | `PRICE -> "PRICE"
  | `RELEVANCE -> "RELEVANCE"
  | `TITLE -> "TITLE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "BEST_SELLING" -> `BEST_SELLING
  | "COLLECTION_DEFAULT" -> `COLLECTION_DEFAULT
  | "CREATED" -> `CREATED
  | "ID" -> `ID
  | "MANUAL" -> `MANUAL
  | "PRICE" -> `PRICE
  | "RELEVANCE" -> `RELEVANCE
  | "TITLE" -> `TITLE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProductCollectionSortKeys" ~dec:of_string ~enc:to_string
         Jsont.string))
