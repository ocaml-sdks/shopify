(** The enum [SearchableField].

Specifies the list of resource fields to search.

{ul
 {- [`AUTHOR]: Author of the page or article.}
 {- [`BODY]: Body of the page or article or product description or collection description.}
 {- [`PRODUCT_TYPE]: Product type.}
 {- [`TAG]: Tag associated with the product or article.}
 {- [`TITLE]: Title of the page or article or product title or collection title.}
 {- [`VARIANTS_BARCODE]: Variant barcode.}
 {- [`VARIANTS_SKU]: Variant SKU.}
 {- [`VARIANTS_TITLE]: Variant title.}
 {- [`VENDOR]: Product vendor.}} *)

type t = Types.searchable_field

let to_string : t -> string = function
  | `AUTHOR -> "AUTHOR"
  | `BODY -> "BODY"
  | `PRODUCT_TYPE -> "PRODUCT_TYPE"
  | `TAG -> "TAG"
  | `TITLE -> "TITLE"
  | `VARIANTS_BARCODE -> "VARIANTS_BARCODE"
  | `VARIANTS_SKU -> "VARIANTS_SKU"
  | `VARIANTS_TITLE -> "VARIANTS_TITLE"
  | `VENDOR -> "VENDOR"
  | `Unknown s -> s

let of_string : string -> t = function
  | "AUTHOR" -> `AUTHOR
  | "BODY" -> `BODY
  | "PRODUCT_TYPE" -> `PRODUCT_TYPE
  | "TAG" -> `TAG
  | "TITLE" -> `TITLE
  | "VARIANTS_BARCODE" -> `VARIANTS_BARCODE
  | "VARIANTS_SKU" -> `VARIANTS_SKU
  | "VARIANTS_TITLE" -> `VARIANTS_TITLE
  | "VENDOR" -> `VENDOR
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SearchableField" ~dec:of_string ~enc:to_string
         Jsont.string))
