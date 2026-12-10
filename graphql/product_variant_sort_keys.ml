(** The enum [ProductVariantSortKeys].

The set of valid sort keys for the ProductVariant query.

{ul
 {- [`CREATED_AT]: Sort by the [created_at] value.}
 {- [`FULL_TITLE]: Sort by the [full_title] value.}
 {- [`ID]: Sort by the [id] value.}
 {- [`INVENTORY_LEVELS_AVAILABLE]: Sort by available inventory quantity in the location specified by the [query:"location_id:"] argument. Don't use this sort key when no [location_id] in query is specified.}
 {- [`INVENTORY_MANAGEMENT]: Sort by the [inventory_management] value.}
 {- [`INVENTORY_POLICY]: Sort by the [inventory_policy] value.}
 {- [`INVENTORY_QUANTITY]: Sort by the [inventory_quantity] value.}
 {- [`NAME]: Sort by the [name] value.}
 {- [`POPULAR]: Sort by the [popular] value.}
 {- [`POSITION]: Sort by the [position] value.}
 {- [`RELEVANCE]: Sort by relevance to the search terms when the [query] parameter is specified on the connection. Don't use this sort key when no search query is specified.}
 {- [`SKU]: Sort by the [sku] value.}
 {- [`TITLE]: Sort by the [title] value.}} *)

type t = Types.product_variant_sort_keys

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `FULL_TITLE -> "FULL_TITLE"
  | `ID -> "ID"
  | `INVENTORY_LEVELS_AVAILABLE -> "INVENTORY_LEVELS_AVAILABLE"
  | `INVENTORY_MANAGEMENT -> "INVENTORY_MANAGEMENT"
  | `INVENTORY_POLICY -> "INVENTORY_POLICY"
  | `INVENTORY_QUANTITY -> "INVENTORY_QUANTITY"
  | `NAME -> "NAME"
  | `POPULAR -> "POPULAR"
  | `POSITION -> "POSITION"
  | `RELEVANCE -> "RELEVANCE"
  | `SKU -> "SKU"
  | `TITLE -> "TITLE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | "FULL_TITLE" -> `FULL_TITLE
  | "ID" -> `ID
  | "INVENTORY_LEVELS_AVAILABLE" -> `INVENTORY_LEVELS_AVAILABLE
  | "INVENTORY_MANAGEMENT" -> `INVENTORY_MANAGEMENT
  | "INVENTORY_POLICY" -> `INVENTORY_POLICY
  | "INVENTORY_QUANTITY" -> `INVENTORY_QUANTITY
  | "NAME" -> `NAME
  | "POPULAR" -> `POPULAR
  | "POSITION" -> `POSITION
  | "RELEVANCE" -> `RELEVANCE
  | "SKU" -> `SKU
  | "TITLE" -> `TITLE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProductVariantSortKeys" ~dec:of_string ~enc:to_string
         Jsont.string))
