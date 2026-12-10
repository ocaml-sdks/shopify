(** The enum [ProductVariantsBulkCreateStrategy].

The set of strategies available for use on the [productVariantsBulkCreate] mutation.

{ul
 {- [`DEFAULT]: The default strategy. Deletes the standalone default ("Default Title") variant when it's the only variant on the product. Preserves the standalone custom variant.}
 {- [`REMOVE_STANDALONE_VARIANT]: Deletes the existing standalone variant when the product has only a single default ("Default Title") or custom variant.}
 {- [`PRESERVE_STANDALONE_VARIANT]: Preserves the existing standalone variant when the product has only a single default ("Default Title") or a single custom variant.}} *)

type t = Types.product_variants_bulk_create_strategy

let to_string : t -> string = function
  | `DEFAULT -> "DEFAULT"
  | `REMOVE_STANDALONE_VARIANT -> "REMOVE_STANDALONE_VARIANT"
  | `PRESERVE_STANDALONE_VARIANT -> "PRESERVE_STANDALONE_VARIANT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "DEFAULT" -> `DEFAULT
  | "REMOVE_STANDALONE_VARIANT" -> `REMOVE_STANDALONE_VARIANT
  | "PRESERVE_STANDALONE_VARIANT" -> `PRESERVE_STANDALONE_VARIANT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProductVariantsBulkCreateStrategy" ~dec:of_string
         ~enc:to_string Jsont.string))
