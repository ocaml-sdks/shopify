(** The enum [ProductVariantsBulkDeleteUserErrorCode].

Possible error codes that can be returned by [ProductVariantsBulkDeleteUserError].

{ul
 {- [`PRODUCT_DOES_NOT_EXIST]: Product does not exist.}
 {- [`PRODUCT_SUSPENDED]: Product is suspended.}
 {- [`CANNOT_DELETE_LAST_VARIANT]: Cannot delete default variant.}
 {- [`AT_LEAST_ONE_VARIANT_DOES_NOT_BELONG_TO_THE_PRODUCT]: The variant does not exist.}
 {- [`UNSUPPORTED_COMBINED_LISTING_PARENT_OPERATION]: Operation is not supported for a combined listing parent product.}} *)

type t = Types.product_variants_bulk_delete_user_error_code

let to_string : t -> string = function
  | `PRODUCT_DOES_NOT_EXIST -> "PRODUCT_DOES_NOT_EXIST"
  | `PRODUCT_SUSPENDED -> "PRODUCT_SUSPENDED"
  | `CANNOT_DELETE_LAST_VARIANT -> "CANNOT_DELETE_LAST_VARIANT"
  | `AT_LEAST_ONE_VARIANT_DOES_NOT_BELONG_TO_THE_PRODUCT ->
      "AT_LEAST_ONE_VARIANT_DOES_NOT_BELONG_TO_THE_PRODUCT"
  | `UNSUPPORTED_COMBINED_LISTING_PARENT_OPERATION ->
      "UNSUPPORTED_COMBINED_LISTING_PARENT_OPERATION"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PRODUCT_DOES_NOT_EXIST" -> `PRODUCT_DOES_NOT_EXIST
  | "PRODUCT_SUSPENDED" -> `PRODUCT_SUSPENDED
  | "CANNOT_DELETE_LAST_VARIANT" -> `CANNOT_DELETE_LAST_VARIANT
  | "AT_LEAST_ONE_VARIANT_DOES_NOT_BELONG_TO_THE_PRODUCT" ->
      `AT_LEAST_ONE_VARIANT_DOES_NOT_BELONG_TO_THE_PRODUCT
  | "UNSUPPORTED_COMBINED_LISTING_PARENT_OPERATION" ->
      `UNSUPPORTED_COMBINED_LISTING_PARENT_OPERATION
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProductVariantsBulkDeleteUserErrorCode" ~dec:of_string
         ~enc:to_string Jsont.string))
