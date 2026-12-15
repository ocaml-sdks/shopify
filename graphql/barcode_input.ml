(** The input object [BarcodeInput].

The input fields for barcodes that are associated with a product variant. A variant accepts up to 20 barcodes, and a given variant input can't set both [barcode] and [barcodes]. Refer to the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductVariantBarcode} [ProductVariantBarcode]} object for how these barcodes are returned. *)

open Graphql_select

type t = Types.barcode_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~value () |> clear_type_]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [value]: The value of the barcode. For example, [9780262033848]. Maximum length: 255 characters.}
 {- [type_]: The associated standard that the barcode conforms to. Barcode types are validated against their respective format standards. A [null] format denotes no type provided on write and the value is stored as entered.}} *)
let make ~value ?type_ () : t =
  Input.make
    [
      Input.field "value" Jsont.string value;
      Input.opt "type" Barcode_type.jsont type_;
    ]

(** [clear_type_ t] is [t] with the field [type] set to [null], whatever [make] gave it. This is not the same as leaving [~type_] out of [make]: see {!make}. *)
let clear_type_ (t : t) : t = Input.clear "type" t
