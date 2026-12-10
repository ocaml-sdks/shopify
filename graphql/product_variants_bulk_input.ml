(** The input object [ProductVariantsBulkInput].

The input fields for specifying a product variant to create as part of a variant bulk mutation. *)

open Graphql_select

type t = Types.product_variants_bulk_input

(** [make ()] is the input object with the fields given.

{ul
 {- [barcodes]: The barcodes to associate with the product variant. Replaces the entire barcode set. A variant accepts up to 20 barcodes, and a given variant input can't set both [barcode] and [barcodes]. Refer to the {{:https://shopify.dev/docs/api/admin-graphql/latest/objects/ProductVariantBarcode} [ProductVariantBarcode]} object for how these barcodes are returned.}
 {- [compare_at_price]: The compare-at price of the variant.}
 {- [id]: Specifies the product variant to update or delete.}
 {- [media_src]: The URL of the media to associate with the variant.}
 {- [inventory_policy]: Whether customers are allowed to place an order for the variant when it's out of stock. Defaults to [DENY].}
 {- [inventory_quantities]: The inventory quantities at each location where the variant is stocked. The number of elements in the array of inventory quantities can't exceed the amount specified for the plan. Supported as input with the [productVariantsBulkCreate] mutation only.}
 {- [quantity_adjustments]: Adjust inventory quantities with deltas.}
 {- [inventory_item]: The inventory item associated with the variant, used for unit cost.}
 {- [media_id]: The ID of the media that's associated with the variant.}
 {- [metafields]: The additional customizable information about the product variant.}
 {- [option_values]: The custom properties that a shop owner uses to define product variants.}
 {- [price]: The price of the variant.}
 {- [taxable]: Whether the variant is taxable.}
 {- [tax_code]: The tax code associated with the variant.}
 {- [unit_price_measurement]: The unit price measurement for the product variant.}
 {- [show_unit_price]: Whether the unit price should be shown for this product variant.}
 {- [requires_components]: Whether a product variant requires components. The default value is [false]. If [true], then the product variant can only be purchased as a parent bundle with components and it will be omitted from channels that don't support bundles.}
 {- [published]: Indicates whether the product variant is created as published or unpublished. This option is only available for new product variants.}} *)
let make ?barcodes ?compare_at_price ?id ?media_src ?inventory_policy
    ?inventory_quantities ?quantity_adjustments ?inventory_item ?media_id
    ?metafields ?option_values ?price ?taxable ?tax_code ?unit_price_measurement
    ?show_unit_price ?requires_components ?published () : t =
  Input.make
    [
      Input.opt "barcodes" (Jsont.list Input.jsont)
        (barcodes : Types.barcode_input list option);
      Input.opt "compareAtPrice" Money.jsont compare_at_price;
      Input.opt "id" Id.jsont id;
      Input.opt "mediaSrc" (Jsont.list Jsont.string) media_src;
      Input.opt "inventoryPolicy" Product_variant_inventory_policy.jsont
        inventory_policy;
      Input.opt "inventoryQuantities" (Jsont.list Input.jsont)
        (inventory_quantities : Types.inventory_level_input list option);
      Input.opt "quantityAdjustments" (Jsont.list Input.jsont)
        (quantity_adjustments : Types.inventory_adjustment_input list option);
      Input.opt "inventoryItem" Input.jsont
        (inventory_item : Types.inventory_item_input option);
      Input.opt "mediaId" Id.jsont media_id;
      Input.opt "metafields" (Jsont.list Input.jsont)
        (metafields : Types.metafield_input list option);
      Input.opt "optionValues" (Jsont.list Input.jsont)
        (option_values : Types.variant_option_value_input list option);
      Input.opt "price" Money.jsont price;
      Input.opt "taxable" Jsont.bool taxable;
      Input.opt "taxCode" Jsont.string tax_code;
      Input.opt "unitPriceMeasurement" Input.jsont
        (unit_price_measurement : Types.unit_price_measurement_input option);
      Input.opt "showUnitPrice" Jsont.bool show_unit_price;
      Input.opt "requiresComponents" Jsont.bool requires_components;
      Input.opt "published" Jsont.bool published;
    ]

(** [clear_barcodes t] is [t] with [barcodes] set to [null]. *)
let clear_barcodes (t : t) : t = Input.clear "barcodes" t

(** [clear_compare_at_price t] is [t] with [compareAtPrice] set to [null]. *)
let clear_compare_at_price (t : t) : t = Input.clear "compareAtPrice" t

(** [clear_id t] is [t] with [id] set to [null]. *)
let clear_id (t : t) : t = Input.clear "id" t

(** [clear_media_src t] is [t] with [mediaSrc] set to [null]. *)
let clear_media_src (t : t) : t = Input.clear "mediaSrc" t

(** [clear_inventory_policy t] is [t] with [inventoryPolicy] set to [null]. *)
let clear_inventory_policy (t : t) : t = Input.clear "inventoryPolicy" t

(** [clear_inventory_quantities t] is [t] with [inventoryQuantities] set to [null]. *)
let clear_inventory_quantities (t : t) : t = Input.clear "inventoryQuantities" t

(** [clear_quantity_adjustments t] is [t] with [quantityAdjustments] set to [null]. *)
let clear_quantity_adjustments (t : t) : t = Input.clear "quantityAdjustments" t

(** [clear_inventory_item t] is [t] with [inventoryItem] set to [null]. *)
let clear_inventory_item (t : t) : t = Input.clear "inventoryItem" t

(** [clear_media_id t] is [t] with [mediaId] set to [null]. *)
let clear_media_id (t : t) : t = Input.clear "mediaId" t

(** [clear_metafields t] is [t] with [metafields] set to [null]. *)
let clear_metafields (t : t) : t = Input.clear "metafields" t

(** [clear_option_values t] is [t] with [optionValues] set to [null]. *)
let clear_option_values (t : t) : t = Input.clear "optionValues" t

(** [clear_price t] is [t] with [price] set to [null]. *)
let clear_price (t : t) : t = Input.clear "price" t

(** [clear_taxable t] is [t] with [taxable] set to [null]. *)
let clear_taxable (t : t) : t = Input.clear "taxable" t

(** [clear_tax_code t] is [t] with [taxCode] set to [null]. *)
let clear_tax_code (t : t) : t = Input.clear "taxCode" t

(** [clear_unit_price_measurement t] is [t] with [unitPriceMeasurement] set to [null]. *)
let clear_unit_price_measurement (t : t) : t =
  Input.clear "unitPriceMeasurement" t

(** [clear_show_unit_price t] is [t] with [showUnitPrice] set to [null]. *)
let clear_show_unit_price (t : t) : t = Input.clear "showUnitPrice" t

(** [clear_requires_components t] is [t] with [requiresComponents] set to [null]. *)
let clear_requires_components (t : t) : t = Input.clear "requiresComponents" t

(** [clear_published t] is [t] with [published] set to [null]. *)
let clear_published (t : t) : t = Input.clear "published" t
