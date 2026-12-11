(** The enum [ProductCollectionSortKeys].

Sort options for products within a {{:https://shopify.dev/docs/api/storefront/current/objects/Collection} [Collection]}. Used by the {{:https://shopify.dev/docs/api/storefront/current/objects/Collection#field-Collection.fields.products} [products]} connection to order results by best-selling, price, title, creation date, or the collection's default and manual ordering.

Note: The {{:https://shopify.dev/docs/api/storefront/current/enums/ProductCollectionSortKeys#enums-RELEVANCE} [RELEVANCE]} key applies only when you specify a search query.

{ul
 {- [`TITLE]: Sort by the [title] value.}
 {- [`PRICE]: Sort by the [price] value.}
 {- [`BEST_SELLING]: Sort by the [best-selling] value.}
 {- [`CREATED]: Sort by the [created] value.}
 {- [`ID]: Sort by the [id] value.}
 {- [`MANUAL]: Sort by the [manual] value.}
 {- [`COLLECTION_DEFAULT]: Sort by the [collection-default] value.}
 {- [`RELEVANCE]: Sort by relevance to the search terms when the [query] parameter is specified on the connection. Don't use this sort key when no search query is specified.}} *)

type t = Types.product_collection_sort_keys

let to_string : t -> string = function
  | `TITLE -> "TITLE"
  | `PRICE -> "PRICE"
  | `BEST_SELLING -> "BEST_SELLING"
  | `CREATED -> "CREATED"
  | `ID -> "ID"
  | `MANUAL -> "MANUAL"
  | `COLLECTION_DEFAULT -> "COLLECTION_DEFAULT"
  | `RELEVANCE -> "RELEVANCE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "TITLE" -> `TITLE
  | "PRICE" -> `PRICE
  | "BEST_SELLING" -> `BEST_SELLING
  | "CREATED" -> `CREATED
  | "ID" -> `ID
  | "MANUAL" -> `MANUAL
  | "COLLECTION_DEFAULT" -> `COLLECTION_DEFAULT
  | "RELEVANCE" -> `RELEVANCE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProductCollectionSortKeys" ~dec:of_string ~enc:to_string
         Jsont.string))
