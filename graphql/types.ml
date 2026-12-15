(** The schema's types, with no values: the phantom types of its objects, interfaces and unions, its connections, enums, custom scalars and input objects. The modules of the types refer to each other through these, without recursive modules. *)

type query = Graphql_select.query
type mutation = Graphql_select.mutation

type any
(** The type of the identifiers that the schema does not tie to a type. *)

(* Objects, interfaces and unions. *)

type attribute
(** @canonical Shopify_graphql.Attribute.t *)

type bulk_mutation_user_error
(** @canonical Shopify_graphql.Bulk_mutation_user_error.t *)

type bulk_operation
(** @canonical Shopify_graphql.Bulk_operation.t *)

type bulk_operation_cancel_payload
(** @canonical Shopify_graphql.Bulk_operation_cancel_payload.t *)

type bulk_operation_run_mutation_payload
(** @canonical Shopify_graphql.Bulk_operation_run_mutation_payload.t *)

type bulk_operation_run_query_payload
(** @canonical Shopify_graphql.Bulk_operation_run_query_payload.t *)

type bulk_operation_user_error
(** @canonical Shopify_graphql.Bulk_operation_user_error.t *)

type collection
(** @canonical Shopify_graphql.Collection.t *)

type collection_create_payload
(** @canonical Shopify_graphql.Collection_create_payload.t *)

type collection_delete_payload
(** @canonical Shopify_graphql.Collection_delete_payload.t *)

type collection_edge
(** @canonical Shopify_graphql.Collection_edge.t *)

type collection_update_payload
(** @canonical Shopify_graphql.Collection_update_payload.t *)

type count
(** @canonical Shopify_graphql.Count.t *)

type customer
(** @canonical Shopify_graphql.Customer.t *)

type customer_create_payload
(** @canonical Shopify_graphql.Customer_create_payload.t *)

type customer_delete_payload
(** @canonical Shopify_graphql.Customer_delete_payload.t *)

type customer_edge
(** @canonical Shopify_graphql.Customer_edge.t *)

type customer_email_address
(** @canonical Shopify_graphql.Customer_email_address.t *)

type customer_phone_number
(** @canonical Shopify_graphql.Customer_phone_number.t *)

type customer_update_payload
(** @canonical Shopify_graphql.Customer_update_payload.t *)

type domain
(** @canonical Shopify_graphql.Domain_2.t *)

type fulfillment
(** @canonical Shopify_graphql.Fulfillment.t *)

type fulfillment_cancel_payload
(** @canonical Shopify_graphql.Fulfillment_cancel_payload.t *)

type fulfillment_create_payload
(** @canonical Shopify_graphql.Fulfillment_create_payload.t *)

type fulfillment_line_item
(** @canonical Shopify_graphql.Fulfillment_line_item.t *)

type fulfillment_line_item_edge
(** @canonical Shopify_graphql.Fulfillment_line_item_edge.t *)

type fulfillment_order
(** @canonical Shopify_graphql.Fulfillment_order.t *)

type fulfillment_order_assigned_location
(** @canonical Shopify_graphql.Fulfillment_order_assigned_location.t *)

type fulfillment_order_destination
(** @canonical Shopify_graphql.Fulfillment_order_destination.t *)

type fulfillment_order_edge
(** @canonical Shopify_graphql.Fulfillment_order_edge.t *)

type fulfillment_order_line_item
(** @canonical Shopify_graphql.Fulfillment_order_line_item.t *)

type fulfillment_order_line_item_edge
(** @canonical Shopify_graphql.Fulfillment_order_line_item_edge.t *)

type fulfillment_order_supported_action
(** @canonical Shopify_graphql.Fulfillment_order_supported_action.t *)

type fulfillment_tracking_info
(** @canonical Shopify_graphql.Fulfillment_tracking_info.t *)

type fulfillment_tracking_info_update_payload
(** @canonical Shopify_graphql.Fulfillment_tracking_info_update_payload.t *)

type image
(** @canonical Shopify_graphql.Image.t *)

type inventory_activate_payload
(** @canonical Shopify_graphql.Inventory_activate_payload.t *)

type inventory_adjust_quantities_payload
(** @canonical Shopify_graphql.Inventory_adjust_quantities_payload.t *)

type inventory_adjust_quantities_user_error
(** @canonical Shopify_graphql.Inventory_adjust_quantities_user_error.t *)

type inventory_adjustment_group
(** @canonical Shopify_graphql.Inventory_adjustment_group.t *)

type inventory_change
(** @canonical Shopify_graphql.Inventory_change.t *)

type inventory_item
(** @canonical Shopify_graphql.Inventory_item.t *)

type inventory_item_edge
(** @canonical Shopify_graphql.Inventory_item_edge.t *)

type inventory_level
(** @canonical Shopify_graphql.Inventory_level.t *)

type inventory_level_edge
(** @canonical Shopify_graphql.Inventory_level_edge.t *)

type inventory_quantity
(** @canonical Shopify_graphql.Inventory_quantity.t *)

type inventory_set_quantities_payload
(** @canonical Shopify_graphql.Inventory_set_quantities_payload.t *)

type inventory_set_quantities_user_error
(** @canonical Shopify_graphql.Inventory_set_quantities_user_error.t *)

type job
(** @canonical Shopify_graphql.Job.t *)

type line_item
(** @canonical Shopify_graphql.Line_item.t *)

type line_item_edge
(** @canonical Shopify_graphql.Line_item_edge.t *)

type location
(** @canonical Shopify_graphql.Location.t *)

type location_address
(** @canonical Shopify_graphql.Location_address.t *)

type location_edge
(** @canonical Shopify_graphql.Location_edge.t *)

type mailing_address
(** @canonical Shopify_graphql.Mailing_address.t *)

type mailing_address_edge
(** @canonical Shopify_graphql.Mailing_address_edge.t *)

type media
(** @canonical Shopify_graphql.Media.t *)

type media_preview_image
(** @canonical Shopify_graphql.Media_preview_image.t *)

type metafield
(** @canonical Shopify_graphql.Metafield.t *)

type metafield_definition
(** @canonical Shopify_graphql.Metafield_definition.t *)

type metafield_definition_edge
(** @canonical Shopify_graphql.Metafield_definition_edge.t *)

type metafield_definition_type
(** @canonical Shopify_graphql.Metafield_definition_type.t *)

type metafield_edge
(** @canonical Shopify_graphql.Metafield_edge.t *)

type metafield_identifier
(** @canonical Shopify_graphql.Metafield_identifier.t *)

type metafields_delete_payload
(** @canonical Shopify_graphql.Metafields_delete_payload.t *)

type metafields_set_payload
(** @canonical Shopify_graphql.Metafields_set_payload.t *)

type metafields_set_user_error
(** @canonical Shopify_graphql.Metafields_set_user_error.t *)

type money_bag
(** @canonical Shopify_graphql.Money_bag.t *)

type money_v2
(** @canonical Shopify_graphql.Money_v2.t *)

type node
(** @canonical Shopify_graphql.Node.t *)

type order
(** @canonical Shopify_graphql.Order.t *)

type order_cancel_job_result
(** @canonical Shopify_graphql.Order_cancel_job_result.t *)

type order_cancel_payload
(** @canonical Shopify_graphql.Order_cancel_payload.t *)

type order_cancel_user_error
(** @canonical Shopify_graphql.Order_cancel_user_error.t *)

type order_close_payload
(** @canonical Shopify_graphql.Order_close_payload.t *)

type order_edge
(** @canonical Shopify_graphql.Order_edge.t *)

type order_mark_as_paid_payload
(** @canonical Shopify_graphql.Order_mark_as_paid_payload.t *)

type order_open_payload
(** @canonical Shopify_graphql.Order_open_payload.t *)

type order_update_payload
(** @canonical Shopify_graphql.Order_update_payload.t *)

type page_info
(** @canonical Shopify_graphql.Page_info.t *)

type product
(** @canonical Shopify_graphql.Product.t *)

type product_create_payload
(** @canonical Shopify_graphql.Product_create_payload.t *)

type product_delete_operation
(** @canonical Shopify_graphql.Product_delete_operation.t *)

type product_delete_payload
(** @canonical Shopify_graphql.Product_delete_payload.t *)

type product_edge
(** @canonical Shopify_graphql.Product_edge.t *)

type product_option
(** @canonical Shopify_graphql.Product_option.t *)

type product_option_value
(** @canonical Shopify_graphql.Product_option_value.t *)

type product_price_range_v2
(** @canonical Shopify_graphql.Product_price_range_v2.t *)

type product_update_payload
(** @canonical Shopify_graphql.Product_update_payload.t *)

type product_variant
(** @canonical Shopify_graphql.Product_variant.t *)

type product_variant_edge
(** @canonical Shopify_graphql.Product_variant_edge.t *)

type product_variants_bulk_create_payload
(** @canonical Shopify_graphql.Product_variants_bulk_create_payload.t *)

type product_variants_bulk_create_user_error
(** @canonical Shopify_graphql.Product_variants_bulk_create_user_error.t *)

type product_variants_bulk_delete_payload
(** @canonical Shopify_graphql.Product_variants_bulk_delete_payload.t *)

type product_variants_bulk_delete_user_error
(** @canonical Shopify_graphql.Product_variants_bulk_delete_user_error.t *)

type product_variants_bulk_update_payload
(** @canonical Shopify_graphql.Product_variants_bulk_update_payload.t *)

type product_variants_bulk_update_user_error
(** @canonical Shopify_graphql.Product_variants_bulk_update_user_error.t *)

type seo
(** @canonical Shopify_graphql.Seo.t *)

type selected_option
(** @canonical Shopify_graphql.Selected_option.t *)

type shipping_line
(** @canonical Shopify_graphql.Shipping_line.t *)

type shop
(** @canonical Shopify_graphql.Shop.t *)

type shop_plan
(** @canonical Shopify_graphql.Shop_plan.t *)

type staged_media_upload_target
(** @canonical Shopify_graphql.Staged_media_upload_target.t *)

type staged_upload_parameter
(** @canonical Shopify_graphql.Staged_upload_parameter.t *)

type staged_uploads_create_payload
(** @canonical Shopify_graphql.Staged_uploads_create_payload.t *)

type tags_add_payload
(** @canonical Shopify_graphql.Tags_add_payload.t *)

type tags_remove_payload
(** @canonical Shopify_graphql.Tags_remove_payload.t *)

type tax_line
(** @canonical Shopify_graphql.Tax_line.t *)

type user_error
(** @canonical Shopify_graphql.User_error.t *)

type webhook_subscription
(** @canonical Shopify_graphql.Webhook_subscription.t *)

type webhook_subscription_create_payload
(** @canonical Shopify_graphql.Webhook_subscription_create_payload.t *)

type webhook_subscription_delete_payload
(** @canonical Shopify_graphql.Webhook_subscription_delete_payload.t *)

type webhook_subscription_edge
(** @canonical Shopify_graphql.Webhook_subscription_edge.t *)

type webhook_subscription_update_payload
(** @canonical Shopify_graphql.Webhook_subscription_update_payload.t *)

(* Connections. *)

type collection_connection =
  (collection, [ `CollectionConnection ]) Graphql_select.connection
(** @canonical Shopify_graphql.Collection_connection.t *)

type customer_connection =
  (customer, [ `CustomerConnection ]) Graphql_select.connection
(** @canonical Shopify_graphql.Customer_connection.t *)

type fulfillment_line_item_connection =
  ( fulfillment_line_item,
    [ `FulfillmentLineItemConnection ] )
  Graphql_select.connection
(** @canonical Shopify_graphql.Fulfillment_line_item_connection.t *)

type fulfillment_order_connection =
  (fulfillment_order, [ `FulfillmentOrderConnection ]) Graphql_select.connection
(** @canonical Shopify_graphql.Fulfillment_order_connection.t *)

type fulfillment_order_line_item_connection =
  ( fulfillment_order_line_item,
    [ `FulfillmentOrderLineItemConnection ] )
  Graphql_select.connection
(** @canonical Shopify_graphql.Fulfillment_order_line_item_connection.t *)

type inventory_item_connection =
  (inventory_item, [ `InventoryItemConnection ]) Graphql_select.connection
(** @canonical Shopify_graphql.Inventory_item_connection.t *)

type inventory_level_connection =
  (inventory_level, [ `InventoryLevelConnection ]) Graphql_select.connection
(** @canonical Shopify_graphql.Inventory_level_connection.t *)

type line_item_connection =
  (line_item, [ `LineItemConnection ]) Graphql_select.connection
(** @canonical Shopify_graphql.Line_item_connection.t *)

type location_connection =
  (location, [ `LocationConnection ]) Graphql_select.connection
(** @canonical Shopify_graphql.Location_connection.t *)

type mailing_address_connection =
  (mailing_address, [ `MailingAddressConnection ]) Graphql_select.connection
(** @canonical Shopify_graphql.Mailing_address_connection.t *)

type metafield_connection =
  (metafield, [ `MetafieldConnection ]) Graphql_select.connection
(** @canonical Shopify_graphql.Metafield_connection.t *)

type metafield_definition_connection =
  ( metafield_definition,
    [ `MetafieldDefinitionConnection ] )
  Graphql_select.connection
(** @canonical Shopify_graphql.Metafield_definition_connection.t *)

type order_connection = (order, [ `OrderConnection ]) Graphql_select.connection
(** @canonical Shopify_graphql.Order_connection.t *)

type product_connection =
  (product, [ `ProductConnection ]) Graphql_select.connection
(** @canonical Shopify_graphql.Product_connection.t *)

type product_variant_connection =
  (product_variant, [ `ProductVariantConnection ]) Graphql_select.connection
(** @canonical Shopify_graphql.Product_variant_connection.t *)

type webhook_subscription_connection =
  ( webhook_subscription,
    [ `WebhookSubscriptionConnection ] )
  Graphql_select.connection
(** @canonical Shopify_graphql.Webhook_subscription_connection.t *)

(* Enums. *)

type barcode_type =
  [ `UPC | `EAN | `ISBN | `GTIN | `ASIN | `NS_PID | `Unknown of string ]
(** @canonical Shopify_graphql.Barcode_type.t *)

type bulk_mutation_error_code =
  [ `OPERATION_IN_PROGRESS
  | `INVALID_MUTATION
  | `INVALID_STAGED_UPLOAD_FILE
  | `NO_SUCH_FILE
  | `INTERNAL_FILE_SERVER_ERROR
  | `LIMIT_REACHED
  | `Unknown of string ]
(** @canonical Shopify_graphql.Bulk_mutation_error_code.t *)

type bulk_operation_error_code =
  [ `ACCESS_DENIED | `INTERNAL_SERVER_ERROR | `TIMEOUT | `Unknown of string ]
(** @canonical Shopify_graphql.Bulk_operation_error_code.t *)

type bulk_operation_status =
  [ `CANCELED
  | `CANCELING
  | `COMPLETED
  | `CREATED
  | `EXPIRED
  | `FAILED
  | `RUNNING
  | `Unknown of string ]
(** @canonical Shopify_graphql.Bulk_operation_status.t *)

type bulk_operation_type = [ `QUERY | `MUTATION | `Unknown of string ]
(** @canonical Shopify_graphql.Bulk_operation_type.t *)

type bulk_operation_user_error_code =
  [ `OPERATION_IN_PROGRESS | `INVALID | `LIMIT_REACHED | `Unknown of string ]
(** @canonical Shopify_graphql.Bulk_operation_user_error_code.t *)

type collection_condition_match_type = [ `ANY | `ALL | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_condition_match_type.t *)

type collection_sort_keys =
  [ `CREATED_AT | `ID | `RELEVANCE | `TITLE | `UPDATED_AT | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_sort_keys.t *)

type collection_sort_order =
  [ `ALPHA_ASC
  | `ALPHA_DESC
  | `BEST_SELLING
  | `MOST_RELEVANT
  | `CREATED
  | `CREATED_DESC
  | `MANUAL
  | `PRICE_ASC
  | `PRICE_DESC
  | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_sort_order.t *)

type collection_source_exclusion_condition_product_category_relation =
  [ `EQUALS | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_exclusion_condition_product_category_relation.t *)

type collection_source_exclusion_condition_product_tag_relation =
  [ `TAGGED_WITH | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_exclusion_condition_product_tag_relation.t *)

type collection_source_exclusion_condition_product_type_relation =
  [ `EQUALS | `CONTAINS | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_exclusion_condition_product_type_relation.t *)

type collection_source_exclusion_condition_product_vendor_relation =
  [ `EQUALS | `CONTAINS | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_exclusion_condition_product_vendor_relation.t *)

type collection_source_inclusion_condition_metafield_boolean_relation =
  [ `EQUALS | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_metafield_boolean_relation.t *)

type collection_source_inclusion_condition_metafield_decimal_relation =
  [ `EQUALS | `GREATER_THAN | `LESS_THAN | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_metafield_decimal_relation.t *)

type collection_source_inclusion_condition_metafield_int_relation =
  [ `EQUALS | `GREATER_THAN | `LESS_THAN | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_metafield_int_relation.t *)

type collection_source_inclusion_condition_metafield_metaobject_list_relation =
  [ `INCLUDES | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_metafield_metaobject_list_relation.t *)

type collection_source_inclusion_condition_metafield_metaobject_relation =
  [ `EQUALS | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_metafield_metaobject_relation.t *)

type collection_source_inclusion_condition_metafield_string_list_relation =
  [ `INCLUDES | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_metafield_string_list_relation.t *)

type collection_source_inclusion_condition_metafield_string_relation =
  [ `EQUALS | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_metafield_string_relation.t *)

type collection_source_inclusion_condition_product_category_relation =
  [ `EQUALS | `NOT_EQUALS | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_product_category_relation.t *)

type collection_source_inclusion_condition_product_status_relation =
  [ `EQUALS | `NOT_EQUALS | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_product_status_relation.t *)

type collection_source_inclusion_condition_product_tag_relation =
  [ `TAGGED_WITH | `NOT_TAGGED_WITH | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_product_tag_relation.t *)

type collection_source_inclusion_condition_product_title_relation =
  [ `EQUALS
  | `NOT_EQUALS
  | `CONTAINS
  | `DOES_NOT_CONTAIN
  | `STARTS_WITH
  | `ENDS_WITH
  | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_product_title_relation.t *)

type collection_source_inclusion_condition_product_type_relation =
  [ `EQUALS
  | `NOT_EQUALS
  | `STARTS_WITH
  | `ENDS_WITH
  | `CONTAINS
  | `DOES_NOT_CONTAIN
  | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_product_type_relation.t *)

type collection_source_inclusion_condition_product_vendor_relation =
  [ `EQUALS
  | `NOT_EQUALS
  | `STARTS_WITH
  | `ENDS_WITH
  | `CONTAINS
  | `DOES_NOT_CONTAIN
  | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_product_vendor_relation.t *)

type collection_source_inclusion_condition_variant_compare_at_price_relation =
  [ `EQUALS
  | `NOT_EQUALS
  | `GREATER_THAN
  | `LESS_THAN
  | `IS_SET
  | `IS_NOT_SET
  | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_variant_compare_at_price_relation.t *)

type collection_source_inclusion_condition_variant_inventory_relation =
  [ `EQUALS | `GREATER_THAN | `LESS_THAN | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_variant_inventory_relation.t *)

type collection_source_inclusion_condition_variant_price_relation =
  [ `EQUALS | `NOT_EQUALS | `GREATER_THAN | `LESS_THAN | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_variant_price_relation.t *)

type collection_source_inclusion_condition_variant_title_relation =
  [ `EQUALS
  | `NOT_EQUALS
  | `STARTS_WITH
  | `ENDS_WITH
  | `CONTAINS
  | `DOES_NOT_CONTAIN
  | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_variant_title_relation.t *)

type collection_source_inclusion_condition_variant_weight_relation =
  [ `EQUALS | `NOT_EQUALS | `GREATER_THAN | `LESS_THAN | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_variant_weight_relation.t *)

type collection_source_target_type =
  [ `PRODUCTS | `VARIANTS | `Unknown of string ]
(** @canonical Shopify_graphql.Collection_source_target_type.t *)

type combined_listings_role = [ `PARENT | `CHILD | `Unknown of string ]
(** @canonical Shopify_graphql.Combined_listings_role.t *)

type count_precision = [ `EXACT | `AT_LEAST | `Unknown of string ]
(** @canonical Shopify_graphql.Count_precision.t *)

type country_code =
  [ `AF
  | `AX
  | `AL
  | `DZ
  | `AD
  | `AO
  | `AI
  | `AG
  | `AR
  | `AM
  | `AW
  | `AC
  | `AU
  | `AT
  | `AZ
  | `BS
  | `BH
  | `BD
  | `BB
  | `BY
  | `BE
  | `BZ
  | `BJ
  | `BM
  | `BT
  | `BO
  | `BA
  | `BW
  | `BV
  | `BR
  | `IO
  | `BN
  | `BG
  | `BF
  | `BI
  | `KH
  | `CA
  | `CV
  | `BQ
  | `KY
  | `CF
  | `TD
  | `CL
  | `CN
  | `CX
  | `CC
  | `CO
  | `KM
  | `CG
  | `CD
  | `CK
  | `CR
  | `HR
  | `CU
  | `CW
  | `CY
  | `CZ
  | `CI
  | `DK
  | `DJ
  | `DM
  | `DO
  | `EC
  | `EG
  | `SV
  | `GQ
  | `ER
  | `EE
  | `SZ
  | `ET
  | `FK
  | `FO
  | `FJ
  | `FI
  | `FR
  | `GF
  | `PF
  | `TF
  | `GA
  | `GM
  | `GE
  | `DE
  | `GH
  | `GI
  | `GR
  | `GL
  | `GD
  | `GP
  | `GT
  | `GG
  | `GN
  | `GW
  | `GY
  | `HT
  | `HM
  | `VA
  | `HN
  | `HK
  | `HU
  | `IS
  | `IN
  | `ID
  | `IR
  | `IQ
  | `IE
  | `IM
  | `IL
  | `IT
  | `JM
  | `JP
  | `JE
  | `JO
  | `KZ
  | `KE
  | `KI
  | `KP
  | `XK
  | `KW
  | `KG
  | `LA
  | `LV
  | `LB
  | `LS
  | `LR
  | `LY
  | `LI
  | `LT
  | `LU
  | `MO
  | `MG
  | `MW
  | `MY
  | `MV
  | `ML
  | `MT
  | `MQ
  | `MR
  | `MU
  | `YT
  | `MX
  | `MD
  | `MC
  | `MN
  | `ME
  | `MS
  | `MA
  | `MZ
  | `MM
  | `NA
  | `NR
  | `NP
  | `NL
  | `AN
  | `NC
  | `NZ
  | `NI
  | `NE
  | `NG
  | `NU
  | `NF
  | `MK
  | `NO
  | `OM
  | `PK
  | `PS
  | `PA
  | `PG
  | `PY
  | `PE
  | `PH
  | `PN
  | `PL
  | `PT
  | `QA
  | `CM
  | `RE
  | `RO
  | `RU
  | `RW
  | `BL
  | `SH
  | `KN
  | `LC
  | `MF
  | `PM
  | `WS
  | `SM
  | `ST
  | `SA
  | `SN
  | `RS
  | `SC
  | `SL
  | `SG
  | `SX
  | `SK
  | `SI
  | `SB
  | `SO
  | `ZA
  | `GS
  | `KR
  | `SS
  | `ES
  | `LK
  | `VC
  | `SD
  | `SR
  | `SJ
  | `SE
  | `CH
  | `SY
  | `TW
  | `TJ
  | `TZ
  | `TH
  | `TL
  | `TG
  | `TK
  | `TO
  | `TT
  | `TA
  | `TN
  | `TR
  | `TM
  | `TC
  | `TV
  | `UG
  | `UA
  | `AE
  | `GB
  | `US
  | `UM
  | `UY
  | `UZ
  | `VU
  | `VE
  | `VN
  | `VG
  | `WF
  | `EH
  | `YE
  | `ZM
  | `ZW
  | `ZZ
  | `Unknown of string ]
(** @canonical Shopify_graphql.Country_code.t *)

type crop_region =
  [ `CENTER | `TOP | `BOTTOM | `LEFT | `RIGHT | `Unknown of string ]
(** @canonical Shopify_graphql.Crop_region.t *)

type currency_code =
  [ `USD
  | `EUR
  | `GBP
  | `CAD
  | `AFN
  | `ALL
  | `DZD
  | `AOA
  | `ARS
  | `AMD
  | `AWG
  | `AUD
  | `BBD
  | `AZN
  | `BDT
  | `BSD
  | `BHD
  | `BIF
  | `BYN
  | `BZD
  | `BMD
  | `BTN
  | `BAM
  | `BRL
  | `BOB
  | `BWP
  | `BND
  | `BGN
  | `MMK
  | `KHR
  | `CVE
  | `XCG
  | `KYD
  | `XAF
  | `CLP
  | `CNY
  | `COP
  | `KMF
  | `CDF
  | `CRC
  | `HRK
  | `CZK
  | `DKK
  | `DJF
  | `DOP
  | `XCD
  | `EGP
  | `ERN
  | `ETB
  | `FKP
  | `XPF
  | `FJD
  | `GIP
  | `GMD
  | `GHS
  | `GTQ
  | `GYD
  | `GEL
  | `GNF
  | `HTG
  | `HNL
  | `HKD
  | `HUF
  | `ISK
  | `INR
  | `IDR
  | `ILS
  | `IRR
  | `IQD
  | `JMD
  | `JPY
  | `JEP
  | `JOD
  | `KZT
  | `KES
  | `KID
  | `KWD
  | `KGS
  | `LAK
  | `LVL
  | `LBP
  | `LSL
  | `LRD
  | `LYD
  | `LTL
  | `MGA
  | `MKD
  | `MOP
  | `MWK
  | `MVR
  | `MRU
  | `MXN
  | `MYR
  | `MUR
  | `MDL
  | `MAD
  | `MNT
  | `MZN
  | `NAD
  | `NPR
  | `ANG
  | `NZD
  | `NIO
  | `NGN
  | `NOK
  | `OMR
  | `PAB
  | `PKR
  | `PGK
  | `PYG
  | `PEN
  | `PHP
  | `PLN
  | `QAR
  | `RON
  | `RUB
  | `RWF
  | `WST
  | `SHP
  | `SAR
  | `RSD
  | `SCR
  | `SLL
  | `SGD
  | `SDG
  | `SOS
  | `SYP
  | `ZAR
  | `KRW
  | `SSP
  | `SBD
  | `LKR
  | `SRD
  | `SZL
  | `SEK
  | `CHF
  | `TWD
  | `THB
  | `TJS
  | `TZS
  | `TOP
  | `TTD
  | `TND
  | `TRY
  | `TMT
  | `UGX
  | `UAH
  | `AED
  | `UYU
  | `UZS
  | `VUV
  | `VES
  | `VND
  | `XOF
  | `YER
  | `ZMW
  | `USDC
  | `BYR
  | `STD
  | `STN
  | `VED
  | `VEF
  | `XXX
  | `Unknown of string ]
(** @canonical Shopify_graphql.Currency_code.t *)

type customer_email_address_marketing_state =
  [ `INVALID
  | `NOT_SUBSCRIBED
  | `PENDING
  | `SUBSCRIBED
  | `UNSUBSCRIBED
  | `Unknown of string ]
(** @canonical Shopify_graphql.Customer_email_address_marketing_state.t *)

type customer_email_marketing_state =
  [ `NOT_SUBSCRIBED
  | `PENDING
  | `SUBSCRIBED
  | `UNSUBSCRIBED
  | `REDACTED
  | `INVALID
  | `Unknown of string ]
(** @canonical Shopify_graphql.Customer_email_marketing_state.t *)

type customer_marketing_consent_state =
  [ `NEVER_SUBSCRIBED
  | `PENDING
  | `SUBSCRIBED
  | `UNSUBSCRIBED
  | `REDACTED
  | `Unknown of string ]
(** @canonical Shopify_graphql.Customer_marketing_consent_state.t *)

type customer_marketing_opt_in_level =
  [ `SINGLE_OPT_IN | `CONFIRMED_OPT_IN | `UNKNOWN | `Unknown of string ]
(** @canonical Shopify_graphql.Customer_marketing_opt_in_level.t *)

type customer_sms_marketing_state =
  [ `NOT_SUBSCRIBED
  | `PENDING
  | `SUBSCRIBED
  | `UNSUBSCRIBED
  | `REDACTED
  | `Unknown of string ]
(** @canonical Shopify_graphql.Customer_sms_marketing_state.t *)

type customer_sort_keys =
  [ `CREATED_AT
  | `ID
  | `LOCATION
  | `NAME
  | `RELEVANCE
  | `UPDATED_AT
  | `Unknown of string ]
(** @canonical Shopify_graphql.Customer_sort_keys.t *)

type customer_state =
  [ `DECLINED | `DISABLED | `ENABLED | `INVITED | `Unknown of string ]
(** @canonical Shopify_graphql.Customer_state.t *)

type fulfillment_display_status =
  [ `ATTEMPTED_DELIVERY
  | `CANCELED
  | `CONFIRMED
  | `DELAYED
  | `DELIVERED
  | `FAILURE
  | `FULFILLED
  | `CARRIER_PICKED_UP
  | `IN_TRANSIT
  | `LABEL_PRINTED
  | `LABEL_PURCHASED
  | `LABEL_VOIDED
  | `MARKED_AS_FULFILLED
  | `NOT_DELIVERED
  | `OUT_FOR_DELIVERY
  | `READY_FOR_PICKUP
  | `PICKED_UP
  | `SUBMITTED
  | `Unknown of string ]
(** @canonical Shopify_graphql.Fulfillment_display_status.t *)

type fulfillment_order_action =
  [ `CREATE_FULFILLMENT
  | `REQUEST_FULFILLMENT
  | `CANCEL_FULFILLMENT_ORDER
  | `MOVE
  | `REQUEST_CANCELLATION
  | `MARK_AS_OPEN
  | `RELEASE_HOLD
  | `HOLD
  | `EXTERNAL
  | `SPLIT
  | `MERGE
  | `REPORT_PROGRESS
  | `Unknown of string ]
(** @canonical Shopify_graphql.Fulfillment_order_action.t *)

type fulfillment_order_request_status =
  [ `UNSUBMITTED
  | `SUBMITTED
  | `ACCEPTED
  | `REJECTED
  | `CANCELLATION_REQUESTED
  | `CANCELLATION_ACCEPTED
  | `CANCELLATION_REJECTED
  | `CLOSED
  | `Unknown of string ]
(** @canonical Shopify_graphql.Fulfillment_order_request_status.t *)

type fulfillment_order_sort_keys = [ `ID | `UPDATED_AT | `Unknown of string ]
(** @canonical Shopify_graphql.Fulfillment_order_sort_keys.t *)

type fulfillment_order_status =
  [ `OPEN
  | `IN_PROGRESS
  | `CANCELLED
  | `INCOMPLETE
  | `CLOSED
  | `SCHEDULED
  | `ON_HOLD
  | `Unknown of string ]
(** @canonical Shopify_graphql.Fulfillment_order_status.t *)

type fulfillment_status =
  [ `PENDING
  | `OPEN
  | `SUCCESS
  | `CANCELLED
  | `ERROR
  | `FAILURE
  | `Unknown of string ]
(** @canonical Shopify_graphql.Fulfillment_status.t *)

type image_content_type = [ `PNG | `JPG | `WEBP | `Unknown of string ]
(** @canonical Shopify_graphql.Image_content_type.t *)

type inventory_adjust_quantities_user_error_code =
  [ `INTERNAL_LEDGER_DOCUMENT
  | `INVALID_AVAILABLE_DOCUMENT
  | `INVALID_INVENTORY_ITEM
  | `INVALID_LEDGER_DOCUMENT
  | `INVALID_LOCATION
  | `INVALID_QUANTITY_DOCUMENT
  | `INVALID_QUANTITY_NAME
  | `INVALID_QUANTITY_TOO_LOW
  | `INVALID_QUANTITY_TOO_HIGH
  | `INVALID_REASON
  | `INVALID_REFERENCE_DOCUMENT
  | `SERVICE_UNAVAILABLE
  | `CHANGE_FROM_QUANTITY_STALE
  | `ADJUST_QUANTITIES_FAILED
  | `MAX_ONE_LEDGER_DOCUMENT
  | `NON_MUTABLE_INVENTORY_ITEM
  | `IDEMPOTENCY_CONCURRENT_REQUEST
  | `IDEMPOTENCY_KEY_PARAMETER_MISMATCH
  | `IDEMPOTENCY_PREVIOUS_ATTEMPT_FAILED
  | `Unknown of string ]
(** @canonical Shopify_graphql.Inventory_adjust_quantities_user_error_code.t *)

type inventory_set_quantities_user_error_code =
  [ `INVALID_INVENTORY_ITEM
  | `INVALID_LOCATION
  | `INVALID_QUANTITY_NEGATIVE
  | `INVALID_REASON
  | `INVALID_REFERENCE_DOCUMENT
  | `INVALID_QUANTITY_TOO_HIGH
  | `INVALID_QUANTITY_TOO_LOW
  | `COMPARE_QUANTITY_REQUIRED
  | `COMPARE_QUANTITY_STALE
  | `CHANGE_FROM_QUANTITY_STALE
  | `INVALID_NAME
  | `NO_DUPLICATE_INVENTORY_ITEM_ID_GROUP_ID_PAIR
  | `NON_MUTABLE_INVENTORY_ITEM
  | `IDEMPOTENCY_CONCURRENT_REQUEST
  | `IDEMPOTENCY_KEY_PARAMETER_MISMATCH
  | `IDEMPOTENCY_PREVIOUS_ATTEMPT_FAILED
  | `Unknown of string ]
(** @canonical Shopify_graphql.Inventory_set_quantities_user_error_code.t *)

type localized_field_key =
  [ `TAX_CREDENTIAL_BR
  | `SHIPPING_CREDENTIAL_BR
  | `TAX_CREDENTIAL_CL
  | `SHIPPING_CREDENTIAL_CL
  | `SHIPPING_CREDENTIAL_CN
  | `TAX_CREDENTIAL_CO
  | `TAX_CREDENTIAL_TYPE_CO
  | `SHIPPING_CREDENTIAL_CO
  | `SHIPPING_CREDENTIAL_TYPE_CO
  | `TAX_CREDENTIAL_CR
  | `SHIPPING_CREDENTIAL_CR
  | `TAX_CREDENTIAL_EC
  | `SHIPPING_CREDENTIAL_EC
  | `TAX_CREDENTIAL_GT
  | `SHIPPING_CREDENTIAL_GT
  | `TAX_CREDENTIAL_ID
  | `SHIPPING_CREDENTIAL_ID
  | `TAX_CREDENTIAL_IT
  | `TAX_EMAIL_IT
  | `TAX_CREDENTIAL_MY
  | `SHIPPING_CREDENTIAL_MY
  | `SHIPPING_CREDENTIAL_MX
  | `TAX_CREDENTIAL_MX
  | `TAX_CREDENTIAL_TYPE_MX
  | `TAX_CREDENTIAL_USE_MX
  | `TAX_CREDENTIAL_PY
  | `SHIPPING_CREDENTIAL_PY
  | `TAX_CREDENTIAL_PE
  | `SHIPPING_CREDENTIAL_PE
  | `TAX_CREDENTIAL_PT
  | `SHIPPING_CREDENTIAL_PT
  | `SHIPPING_CREDENTIAL_KR
  | `TAX_CREDENTIAL_ES
  | `SHIPPING_CREDENTIAL_ES
  | `SHIPPING_CREDENTIAL_TW
  | `TAX_CREDENTIAL_TR
  | `SHIPPING_CREDENTIAL_TR
  | `Unknown of string ]
(** @canonical Shopify_graphql.Localized_field_key.t *)

type location_sort_keys =
  [ `CREATED_AT | `ID | `NAME | `RELEVANCE | `Unknown of string ]
(** @canonical Shopify_graphql.Location_sort_keys.t *)

type media_content_type =
  [ `VIDEO | `EXTERNAL_VIDEO | `MODEL_3D | `IMAGE | `Unknown of string ]
(** @canonical Shopify_graphql.Media_content_type.t *)

type media_preview_image_status =
  [ `UPLOADED | `PROCESSING | `READY | `FAILED | `Unknown of string ]
(** @canonical Shopify_graphql.Media_preview_image_status.t *)

type media_status =
  [ `UPLOADED | `PROCESSING | `READY | `FAILED | `Unknown of string ]
(** @canonical Shopify_graphql.Media_status.t *)

type metafield_definition_constraint_status =
  [ `CONSTRAINED_AND_UNCONSTRAINED
  | `CONSTRAINED_ONLY
  | `UNCONSTRAINED_ONLY
  | `Unknown of string ]
(** @canonical Shopify_graphql.Metafield_definition_constraint_status.t *)

type metafield_definition_pinned_status =
  [ `ANY | `PINNED | `UNPINNED | `Unknown of string ]
(** @canonical Shopify_graphql.Metafield_definition_pinned_status.t *)

type metafield_definition_sort_keys =
  [ `CREATED_AT
  | `ID
  | `NAME
  | `PINNED_POSITION
  | `RELEVANCE
  | `Unknown of string ]
(** @canonical Shopify_graphql.Metafield_definition_sort_keys.t *)

type metafield_owner_type =
  [ `API_PERMISSION
  | `COMPANY
  | `COMPANY_LOCATION
  | `PAYMENT_CUSTOMIZATION
  | `VALIDATION
  | `CUSTOMER
  | `DELIVERY_CUSTOMIZATION
  | `DRAFTORDER
  | `GIFT_CARD_TRANSACTION
  | `TRANSFER
  | `MARKET
  | `CARTTRANSFORM
  | `COLLECTION
  | `MEDIA_IMAGE
  | `PRODUCT
  | `PRODUCTVARIANT
  | `SELLING_PLAN
  | `ARTICLE
  | `BLOG
  | `PAGE
  | `FULFILLMENT_CONSTRAINT_RULE
  | `ORDER_ROUTING_LOCATION_RULE
  | `DISCOUNT
  | `ORDER
  | `LOCATION
  | `SHOP
  | `Unknown of string ]
(** @canonical Shopify_graphql.Metafield_owner_type.t *)

type metafields_set_user_error_code =
  [ `CAPABILITY_VIOLATION
  | `STALE_OBJECT
  | `INVALID_COMPARE_DIGEST
  | `INVALID_TYPE
  | `INVALID_VALUE
  | `APP_NOT_AUTHORIZED
  | `INCLUSION
  | `TAKEN
  | `PRESENT
  | `BLANK
  | `TOO_LONG
  | `TOO_SHORT
  | `LESS_THAN_OR_EQUAL_TO
  | `INVALID
  | `INTERNAL_ERROR
  | `Unknown of string ]
(** @canonical Shopify_graphql.Metafields_set_user_error_code.t *)

type order_cancel_reason =
  [ `CUSTOMER
  | `DECLINED
  | `FRAUD
  | `INVENTORY
  | `STAFF
  | `OTHER
  | `Unknown of string ]
(** @canonical Shopify_graphql.Order_cancel_reason.t *)

type order_cancel_status =
  [ `STARTED | `SUCCEEDED | `FAILED | `Unknown of string ]
(** @canonical Shopify_graphql.Order_cancel_status.t *)

type order_cancel_user_error_code =
  [ `NO_REFUND_PERMISSION
  | `NO_REFUND_TO_STORE_CREDIT_PERMISSION
  | `STORE_CREDIT_REFUND_EXPIRATION_IN_PAST
  | `STORE_CREDIT_REFUND_MISSING_CUSTOMER
  | `STORE_CREDIT_REFUND_B2B_NOT_SUPPORTED
  | `NOT_FOUND
  | `INVALID
  | `INTERNAL_ERROR
  | `Unknown of string ]
(** @canonical Shopify_graphql.Order_cancel_user_error_code.t *)

type order_display_financial_status =
  [ `PENDING
  | `AUTHORIZED
  | `PARTIALLY_PAID
  | `PARTIALLY_REFUNDED
  | `VOIDED
  | `PAID
  | `REFUNDED
  | `EXPIRED
  | `Unknown of string ]
(** @canonical Shopify_graphql.Order_display_financial_status.t *)

type order_display_fulfillment_status =
  [ `UNFULFILLED
  | `PARTIALLY_FULFILLED
  | `FULFILLED
  | `RESTOCKED
  | `PENDING_FULFILLMENT
  | `OPEN
  | `IN_PROGRESS
  | `ON_HOLD
  | `SCHEDULED
  | `REQUEST_DECLINED
  | `FULFILLMENT_NOT_REQUIRED
  | `Unknown of string ]
(** @canonical Shopify_graphql.Order_display_fulfillment_status.t *)

type order_sort_keys =
  [ `CREATED_AT
  | `CURRENT_TOTAL_PRICE
  | `CUSTOMER_NAME
  | `DESTINATION
  | `FINANCIAL_STATUS
  | `FULFILLMENT_STATUS
  | `ID
  | `ORDER_NUMBER
  | `PO_NUMBER
  | `PROCESSED_AT
  | `RELEVANCE
  | `TOTAL_ITEMS_QUANTITY
  | `TOTAL_PRICE
  | `UPDATED_AT
  | `Unknown of string ]
(** @canonical Shopify_graphql.Order_sort_keys.t *)

type product_collection_sort_keys =
  [ `BEST_SELLING
  | `COLLECTION_DEFAULT
  | `CREATED
  | `ID
  | `MANUAL
  | `PRICE
  | `RELEVANCE
  | `TITLE
  | `Unknown of string ]
(** @canonical Shopify_graphql.Product_collection_sort_keys.t *)

type product_operation_status =
  [ `CREATED | `ACTIVE | `COMPLETE | `Unknown of string ]
(** @canonical Shopify_graphql.Product_operation_status.t *)

type product_sort_keys =
  [ `CREATED_AT
  | `ID
  | `INVENTORY_TOTAL
  | `PRODUCT_TYPE
  | `PUBLISHED_AT
  | `RELEVANCE
  | `TITLE
  | `UPDATED_AT
  | `VENDOR
  | `Unknown of string ]
(** @canonical Shopify_graphql.Product_sort_keys.t *)

type product_status =
  [ `ACTIVE | `ARCHIVED | `DRAFT | `UNLISTED | `Unknown of string ]
(** @canonical Shopify_graphql.Product_status.t *)

type product_variant_inventory_policy =
  [ `DENY | `CONTINUE | `Unknown of string ]
(** @canonical Shopify_graphql.Product_variant_inventory_policy.t *)

type product_variant_sort_keys =
  [ `CREATED_AT
  | `FULL_TITLE
  | `ID
  | `INVENTORY_LEVELS_AVAILABLE
  | `INVENTORY_MANAGEMENT
  | `INVENTORY_POLICY
  | `INVENTORY_QUANTITY
  | `NAME
  | `POPULAR
  | `POSITION
  | `RELEVANCE
  | `SKU
  | `TITLE
  | `Unknown of string ]
(** @canonical Shopify_graphql.Product_variant_sort_keys.t *)

type product_variants_bulk_create_strategy =
  [ `DEFAULT
  | `REMOVE_STANDALONE_VARIANT
  | `PRESERVE_STANDALONE_VARIANT
  | `Unknown of string ]
(** @canonical Shopify_graphql.Product_variants_bulk_create_strategy.t *)

type product_variants_bulk_create_user_error_code =
  [ `INVALID_INPUT
  | `PRODUCT_DOES_NOT_EXIST
  | `NO_KEY_ON_CREATE
  | `VARIANT_ALREADY_EXISTS
  | `PRODUCT_SUSPENDED
  | `GREATER_THAN_OR_EQUAL_TO
  | `LOCAL_CURRENCY_GIFT_CARD_PRICE_MUST_BE_ZERO
  | `NEED_TO_ADD_OPTION_VALUES
  | `OPTION_VALUES_FOR_NUMBER_OF_UNKNOWN_OPTIONS
  | `TOO_MANY_INVENTORY_LOCATIONS
  | `SUBSCRIPTION_VIOLATION
  | `VARIANT_ALREADY_EXISTS_CHANGE_OPTION_VALUE
  | `TRACKED_VARIANT_LOCATION_NOT_FOUND
  | `MUST_BE_FOR_THIS_PRODUCT
  | `NOT_DEFINED_FOR_SHOP
  | `INVALID
  | `NEGATIVE_PRICE_VALUE
  | `UNSUPPORTED_COMBINED_LISTING_PARENT_OPERATION
  | `CANNOT_SET_NAME_FOR_LINKED_OPTION_VALUE
  | `INVENTORY_QUANTITIES_LIMIT_EXCEEDED
  | `INCOMPATIBLE_BARCODE_FIELDS
  | `BLANK_BARCODE_VALUE
  | `TOO_MANY_BARCODES
  | `BARCODE_VALUE_TOO_LONG
  | `DUPLICATE_BARCODE_VALUE
  | `INVALID_BARCODE_TYPE
  | `INVALID_BARCODE_SEPARATORS
  | `INVALID_BARCODE_LENGTH
  | `INVALID_BARCODE_PREFIX
  | `INVALID_BARCODE_CHARACTERS
  | `BARCODE_CHECKSUM_VALIDATION_FAILED
  | `Unknown of string ]
(** @canonical Shopify_graphql.Product_variants_bulk_create_user_error_code.t *)

type product_variants_bulk_delete_user_error_code =
  [ `PRODUCT_DOES_NOT_EXIST
  | `PRODUCT_SUSPENDED
  | `CANNOT_DELETE_LAST_VARIANT
  | `AT_LEAST_ONE_VARIANT_DOES_NOT_BELONG_TO_THE_PRODUCT
  | `UNSUPPORTED_COMBINED_LISTING_PARENT_OPERATION
  | `Unknown of string ]
(** @canonical Shopify_graphql.Product_variants_bulk_delete_user_error_code.t *)

type product_variants_bulk_update_user_error_code =
  [ `INVALID_INPUT
  | `CANNOT_SPECIFY_BOTH
  | `MUST_SPECIFY_ONE_OF_PAIR
  | `OPTION_VALUE_NAME_TOO_LONG
  | `PRODUCT_DOES_NOT_EXIST
  | `PRODUCT_VARIANT_ID_MISSING
  | `PRODUCT_VARIANT_DOES_NOT_EXIST
  | `OPTION_DOES_NOT_EXIST
  | `OPTION_VALUE_DOES_NOT_EXIST
  | `MUST_BE_FOR_THIS_PRODUCT
  | `NOT_DEFINED_FOR_SHOP
  | `PRODUCT_SUSPENDED
  | `NO_INVENTORY_QUANTITIES_ON_VARIANTS_UPDATE
  | `VARIANT_ALREADY_EXISTS
  | `GREATER_THAN_OR_EQUAL_TO
  | `NEED_TO_ADD_OPTION_VALUES
  | `OPTION_VALUES_FOR_NUMBER_OF_UNKNOWN_OPTIONS
  | `SUBSCRIPTION_VIOLATION
  | `NO_INVENTORY_QUANTITES_DURING_UPDATE
  | `NEGATIVE_PRICE_VALUE
  | `LOCAL_CURRENCY_GIFT_CARD_PRICE_MUST_BE_ZERO
  | `BLANK
  | `TOO_SHORT
  | `TOO_LONG
  | `INVALID_VALUE
  | `CANNOT_SET_NAME_FOR_LINKED_OPTION_VALUE
  | `UNSUPPORTED_COMBINED_LISTING_PARENT_OPERATION
  | `INVENTORY_QUANTITIES_LIMIT_EXCEEDED
  | `INCOMPATIBLE_BARCODE_FIELDS
  | `BLANK_BARCODE_VALUE
  | `TOO_MANY_BARCODES
  | `BARCODE_VALUE_TOO_LONG
  | `DUPLICATE_BARCODE_VALUE
  | `INVALID_BARCODE_TYPE
  | `INVALID_BARCODE_SEPARATORS
  | `INVALID_BARCODE_LENGTH
  | `INVALID_BARCODE_PREFIX
  | `INVALID_BARCODE_CHARACTERS
  | `BARCODE_CHECKSUM_VALIDATION_FAILED
  | `Unknown of string ]
(** @canonical Shopify_graphql.Product_variants_bulk_update_user_error_code.t *)

type staged_upload_http_method_type = [ `POST | `PUT | `Unknown of string ]
(** @canonical Shopify_graphql.Staged_upload_http_method_type.t *)

type staged_upload_target_generate_upload_resource =
  [ `COLLECTION_IMAGE
  | `FILE
  | `IMAGE
  | `MODEL_3D
  | `PRODUCT_IMAGE
  | `SHOP_IMAGE
  | `VIDEO
  | `BULK_MUTATION_VARIABLES
  | `RETURN_LABEL
  | `URL_REDIRECT_IMPORT
  | `DISPUTE_FILE_UPLOAD
  | `Unknown of string ]
(** @canonical Shopify_graphql.Staged_upload_target_generate_upload_resource.t *)

type tax_exemption =
  [ `CA_STATUS_CARD_EXEMPTION
  | `CA_BC_RESELLER_EXEMPTION
  | `CA_MB_RESELLER_EXEMPTION
  | `CA_SK_RESELLER_EXEMPTION
  | `CA_SK_VPT_RESELLER_EXEMPTION
  | `CA_NL_VPT_RESELLER_EXEMPTION
  | `CA_DIPLOMAT_EXEMPTION
  | `CA_BC_COMMERCIAL_FISHERY_EXEMPTION
  | `CA_MB_COMMERCIAL_FISHERY_EXEMPTION
  | `CA_NS_COMMERCIAL_FISHERY_EXEMPTION
  | `CA_PE_COMMERCIAL_FISHERY_EXEMPTION
  | `CA_SK_COMMERCIAL_FISHERY_EXEMPTION
  | `CA_BC_PRODUCTION_AND_MACHINERY_EXEMPTION
  | `CA_SK_PRODUCTION_AND_MACHINERY_EXEMPTION
  | `CA_BC_SUB_CONTRACTOR_EXEMPTION
  | `CA_SK_SUB_CONTRACTOR_EXEMPTION
  | `CA_BC_CONTRACTOR_EXEMPTION
  | `CA_SK_CONTRACTOR_EXEMPTION
  | `CA_ON_PURCHASE_EXEMPTION
  | `CA_MB_FARMER_EXEMPTION
  | `CA_NS_FARMER_EXEMPTION
  | `CA_SK_FARMER_EXEMPTION
  | `EU_REVERSE_CHARGE_EXEMPTION_RULE
  | `US_AL_RESELLER_EXEMPTION
  | `US_AK_RESELLER_EXEMPTION
  | `US_AZ_RESELLER_EXEMPTION
  | `US_AR_RESELLER_EXEMPTION
  | `US_CA_RESELLER_EXEMPTION
  | `US_CO_RESELLER_EXEMPTION
  | `US_CT_RESELLER_EXEMPTION
  | `US_DE_RESELLER_EXEMPTION
  | `US_FL_RESELLER_EXEMPTION
  | `US_GA_RESELLER_EXEMPTION
  | `US_HI_RESELLER_EXEMPTION
  | `US_ID_RESELLER_EXEMPTION
  | `US_IL_RESELLER_EXEMPTION
  | `US_IN_RESELLER_EXEMPTION
  | `US_IA_RESELLER_EXEMPTION
  | `US_KS_RESELLER_EXEMPTION
  | `US_KY_RESELLER_EXEMPTION
  | `US_LA_RESELLER_EXEMPTION
  | `US_ME_RESELLER_EXEMPTION
  | `US_MD_RESELLER_EXEMPTION
  | `US_MA_RESELLER_EXEMPTION
  | `US_MI_RESELLER_EXEMPTION
  | `US_MN_RESELLER_EXEMPTION
  | `US_MS_RESELLER_EXEMPTION
  | `US_MO_RESELLER_EXEMPTION
  | `US_MT_RESELLER_EXEMPTION
  | `US_NE_RESELLER_EXEMPTION
  | `US_NV_RESELLER_EXEMPTION
  | `US_NH_RESELLER_EXEMPTION
  | `US_NJ_RESELLER_EXEMPTION
  | `US_NM_RESELLER_EXEMPTION
  | `US_NY_RESELLER_EXEMPTION
  | `US_NC_RESELLER_EXEMPTION
  | `US_ND_RESELLER_EXEMPTION
  | `US_OH_RESELLER_EXEMPTION
  | `US_OK_RESELLER_EXEMPTION
  | `US_OR_RESELLER_EXEMPTION
  | `US_PA_RESELLER_EXEMPTION
  | `US_RI_RESELLER_EXEMPTION
  | `US_SC_RESELLER_EXEMPTION
  | `US_SD_RESELLER_EXEMPTION
  | `US_TN_RESELLER_EXEMPTION
  | `US_TX_RESELLER_EXEMPTION
  | `US_UT_RESELLER_EXEMPTION
  | `US_VT_RESELLER_EXEMPTION
  | `US_VA_RESELLER_EXEMPTION
  | `US_WA_RESELLER_EXEMPTION
  | `US_WV_RESELLER_EXEMPTION
  | `US_WI_RESELLER_EXEMPTION
  | `US_WY_RESELLER_EXEMPTION
  | `US_DC_RESELLER_EXEMPTION
  | `Unknown of string ]
(** @canonical Shopify_graphql.Tax_exemption.t *)

type unit_price_measurement_measured_unit =
  [ `ML
  | `CL
  | `L
  | `M3
  | `FLOZ
  | `PT
  | `QT
  | `GAL
  | `MG
  | `G
  | `KG
  | `OZ
  | `LB
  | `MM
  | `CM
  | `M
  | `IN
  | `FT
  | `YD
  | `M2
  | `FT2
  | `ITEM
  | `UNKNOWN
  | `Unknown of string ]
(** @canonical Shopify_graphql.Unit_price_measurement_measured_unit.t *)

type webhook_subscription_format = [ `JSON | `XML | `Unknown of string ]
(** @canonical Shopify_graphql.Webhook_subscription_format.t *)

type webhook_subscription_sort_keys = [ `CREATED_AT | `ID | `Unknown of string ]
(** @canonical Shopify_graphql.Webhook_subscription_sort_keys.t *)

type webhook_subscription_topic =
  [ `TAX_SUMMARIES_CREATE
  | `APP_UNINSTALLED
  | `APP_SCOPES_UPDATE
  | `CARTS_CREATE
  | `CARTS_UPDATE
  | `CHANNELS_DELETE
  | `CHECKOUTS_CREATE
  | `CHECKOUTS_DELETE
  | `CHECKOUTS_UPDATE
  | `CUSTOMER_PAYMENT_METHODS_CREATE
  | `CUSTOMER_PAYMENT_METHODS_UPDATE
  | `CUSTOMER_PAYMENT_METHODS_REVOKE
  | `COLLECTION_LISTINGS_ADD
  | `COLLECTION_LISTINGS_REMOVE
  | `COLLECTION_LISTINGS_UPDATE
  | `COLLECTION_PUBLICATIONS_CREATE
  | `COLLECTION_PUBLICATIONS_DELETE
  | `COLLECTION_PUBLICATIONS_UPDATE
  | `COLLECTIONS_CREATE
  | `COLLECTIONS_DELETE
  | `COLLECTIONS_UPDATE
  | `CUSTOMER_GROUPS_CREATE
  | `CUSTOMER_GROUPS_DELETE
  | `CUSTOMER_GROUPS_UPDATE
  | `CUSTOMERS_CREATE
  | `CUSTOMERS_DELETE
  | `CUSTOMERS_DISABLE
  | `CUSTOMERS_ENABLE
  | `CUSTOMERS_UPDATE
  | `CUSTOMERS_PURCHASING_SUMMARY
  | `CUSTOMERS_MARKETING_CONSENT_UPDATE
  | `CUSTOMERS_WHATS_APP_MARKETING_CONSENT_UPDATE
  | `CUSTOMER_TAGS_ADDED
  | `CUSTOMER_TAGS_REMOVED
  | `CUSTOMERS_EMAIL_MARKETING_CONSENT_UPDATE
  | `DISPUTES_CREATE
  | `DISPUTES_UPDATE
  | `DRAFT_ORDERS_CREATE
  | `DRAFT_ORDERS_DELETE
  | `DRAFT_ORDERS_UPDATE
  | `FULFILLMENT_EVENTS_CREATE
  | `FULFILLMENT_EVENTS_DELETE
  | `FULFILLMENTS_CREATE
  | `FULFILLMENTS_UPDATE
  | `ORDER_TRANSACTIONS_CREATE
  | `ORDERS_CANCELLED
  | `ORDERS_CREATE
  | `ORDERS_DELETE
  | `ORDERS_EDITED
  | `ORDERS_FULFILLED
  | `ORDERS_PAID
  | `ORDERS_PARTIALLY_FULFILLED
  | `ORDERS_UPDATED
  | `ORDERS_LINK_REQUESTED
  | `FULFILLMENT_ORDERS_MOVED
  | `FULFILLMENT_ORDERS_HOLD_RELEASED
  | `FULFILLMENT_ORDERS_SCHEDULED_FULFILLMENT_ORDER_READY
  | `FULFILLMENT_HOLDS_RELEASED
  | `FULFILLMENT_ORDERS_ORDER_ROUTING_COMPLETE
  | `FULFILLMENT_ORDERS_CANCELLED
  | `FULFILLMENT_ORDERS_FULFILLMENT_SERVICE_FAILED_TO_COMPLETE
  | `FULFILLMENT_ORDERS_FULFILLMENT_REQUEST_REJECTED
  | `FULFILLMENT_ORDERS_CANCELLATION_REQUEST_SUBMITTED
  | `FULFILLMENT_ORDERS_CANCELLATION_REQUEST_ACCEPTED
  | `FULFILLMENT_ORDERS_CANCELLATION_REQUEST_REJECTED
  | `FULFILLMENT_ORDERS_FULFILLMENT_REQUEST_SUBMITTED
  | `FULFILLMENT_ORDERS_FULFILLMENT_REQUEST_ACCEPTED
  | `FULFILLMENT_HOLDS_ADDED
  | `FULFILLMENT_ORDERS_LINE_ITEMS_PREPARED_FOR_LOCAL_DELIVERY
  | `FULFILLMENT_ORDERS_PLACED_ON_HOLD
  | `FULFILLMENT_ORDERS_MERGED
  | `FULFILLMENT_ORDERS_SPLIT
  | `FULFILLMENT_ORDERS_PROGRESS_REPORTED
  | `FULFILLMENT_ORDERS_MANUALLY_REPORTED_PROGRESS_STOPPED
  | `PRODUCT_LISTINGS_ADD
  | `PRODUCT_LISTINGS_REMOVE
  | `PRODUCT_LISTINGS_UPDATE
  | `SCHEDULED_PRODUCT_LISTINGS_ADD
  | `SCHEDULED_PRODUCT_LISTINGS_UPDATE
  | `SCHEDULED_PRODUCT_LISTINGS_REMOVE
  | `PRODUCT_PUBLICATIONS_CREATE
  | `PRODUCT_PUBLICATIONS_DELETE
  | `PRODUCT_PUBLICATIONS_UPDATE
  | `PRODUCTS_CREATE
  | `PRODUCTS_DELETE
  | `PRODUCTS_UPDATE
  | `REFUNDS_CREATE
  | `SEGMENTS_CREATE
  | `SEGMENTS_DELETE
  | `SEGMENTS_UPDATE
  | `SHIPPING_ADDRESSES_CREATE
  | `SHIPPING_ADDRESSES_UPDATE
  | `SHOP_UPDATE
  | `TAX_PARTNERS_UPDATE
  | `TAX_SERVICES_CREATE
  | `TAX_SERVICES_UPDATE
  | `THEMES_CREATE
  | `THEMES_DELETE
  | `THEMES_PUBLISH
  | `THEMES_UPDATE
  | `VARIANTS_IN_STOCK
  | `VARIANTS_OUT_OF_STOCK
  | `INVENTORY_LEVELS_CONNECT
  | `INVENTORY_LEVELS_UPDATE
  | `INVENTORY_LEVELS_DISCONNECT
  | `INVENTORY_ITEMS_CREATE
  | `INVENTORY_ITEMS_UPDATE
  | `INVENTORY_ITEMS_DELETE
  | `LOCATIONS_ACTIVATE
  | `LOCATIONS_DEACTIVATE
  | `LOCATIONS_CREATE
  | `LOCATIONS_UPDATE
  | `LOCATIONS_DELETE
  | `TENDER_TRANSACTIONS_CREATE
  | `APP_PURCHASES_ONE_TIME_UPDATE
  | `APP_SUBSCRIPTIONS_APPROACHING_CAPPED_AMOUNT
  | `APP_SUBSCRIPTIONS_UPDATE
  | `LOCALES_CREATE
  | `LOCALES_UPDATE
  | `LOCALES_DESTROY
  | `MACHINE_TRANSLATION_BATCH_COMPLETED
  | `DOMAINS_CREATE
  | `DOMAINS_UPDATE
  | `DOMAINS_DESTROY
  | `SUBSCRIPTION_CONTRACTS_CREATE
  | `SUBSCRIPTION_CONTRACTS_UPDATE
  | `SUBSCRIPTION_BILLING_CYCLE_EDITS_CREATE
  | `SUBSCRIPTION_BILLING_CYCLE_EDITS_UPDATE
  | `SUBSCRIPTION_BILLING_CYCLE_EDITS_DELETE
  | `PROFILES_CREATE
  | `PROFILES_UPDATE
  | `PROFILES_DELETE
  | `SUBSCRIPTION_BILLING_ATTEMPTS_SUCCESS
  | `SUBSCRIPTION_BILLING_ATTEMPTS_FAILURE
  | `SUBSCRIPTION_BILLING_ATTEMPTS_CHALLENGED
  | `RETURNS_CANCEL
  | `RETURNS_CLOSE
  | `RETURNS_REOPEN
  | `RETURNS_REQUEST
  | `RETURNS_APPROVE
  | `RETURNS_UPDATE
  | `RETURNS_PROCESS
  | `RETURNS_DECLINE
  | `REVERSE_DELIVERIES_ATTACH_DELIVERABLE
  | `REVERSE_FULFILLMENT_ORDERS_DISPOSE
  | `PAYMENT_TERMS_CREATE
  | `PAYMENT_TERMS_DELETE
  | `PAYMENT_TERMS_UPDATE
  | `PAYMENT_SCHEDULES_DUE
  | `SELLING_PLAN_GROUPS_CREATE
  | `SELLING_PLAN_GROUPS_UPDATE
  | `SELLING_PLAN_GROUPS_DELETE
  | `BULK_OPERATIONS_FINISH
  | `PRODUCT_FEEDS_CREATE
  | `PRODUCT_FEEDS_UPDATE
  | `PRODUCT_FEEDS_INCREMENTAL_SYNC
  | `PRODUCT_FEEDS_FULL_SYNC
  | `PRODUCT_FEEDS_FULL_SYNC_FINISH
  | `MARKETS_CREATE
  | `MARKETS_UPDATE
  | `MARKETS_DELETE
  | `ORDERS_RISK_ASSESSMENT_CHANGED
  | `ORDERS_SHOPIFY_PROTECT_ELIGIBILITY_CHANGED
  | `FINANCE_KYC_INFORMATION_UPDATE
  | `FULFILLMENT_ORDERS_RESCHEDULED
  | `PUBLICATIONS_DELETE
  | `AUDIT_EVENTS_ADMIN_API_ACTIVITY
  | `FULFILLMENT_ORDERS_LINE_ITEMS_PREPARED_FOR_PICKUP
  | `COMPANIES_CREATE
  | `COMPANIES_UPDATE
  | `COMPANIES_DELETE
  | `COMPANY_LOCATIONS_CREATE
  | `COMPANY_LOCATIONS_UPDATE
  | `COMPANY_LOCATIONS_DELETE
  | `COMPANY_CONTACTS_CREATE
  | `COMPANY_CONTACTS_UPDATE
  | `COMPANY_CONTACTS_DELETE
  | `CUSTOMERS_MERGE
  | `INVENTORY_TRANSFERS_ADD_ITEMS
  | `INVENTORY_TRANSFERS_UPDATE_ITEM_QUANTITIES
  | `INVENTORY_TRANSFERS_REMOVE_ITEMS
  | `INVENTORY_TRANSFERS_READY_TO_SHIP
  | `INVENTORY_TRANSFERS_CANCEL
  | `INVENTORY_TRANSFERS_COMPLETE
  | `INVENTORY_TRANSFERS_UPDATED
  | `INVENTORY_SHIPMENTS_DELETE
  | `INVENTORY_SHIPMENTS_CREATE
  | `INVENTORY_SHIPMENTS_MARK_IN_TRANSIT
  | `INVENTORY_SHIPMENTS_UPDATE_TRACKING
  | `INVENTORY_SHIPMENTS_ADD_ITEMS
  | `INVENTORY_SHIPMENTS_UPDATE_ITEM_QUANTITIES
  | `INVENTORY_SHIPMENTS_REMOVE_ITEMS
  | `INVENTORY_SHIPMENTS_RECEIVE_ITEMS
  | `CUSTOMER_ACCOUNT_SETTINGS_UPDATE
  | `CUSTOMER_JOINED_SEGMENT
  | `CUSTOMER_LEFT_SEGMENT
  | `COMPANY_CONTACT_ROLES_ASSIGN
  | `COMPANY_CONTACT_ROLES_REVOKE
  | `SUBSCRIPTION_CONTRACTS_ACTIVATE
  | `SUBSCRIPTION_CONTRACTS_PAUSE
  | `SUBSCRIPTION_CONTRACTS_CANCEL
  | `SUBSCRIPTION_CONTRACTS_FAIL
  | `SUBSCRIPTION_CONTRACTS_EXPIRE
  | `SUBSCRIPTION_CONTRACT_CALCULATIONS_SUCCEED
  | `SUBSCRIPTION_CONTRACT_CALCULATIONS_FAIL
  | `SUBSCRIPTION_BILLING_CYCLES_SKIP
  | `SUBSCRIPTION_BILLING_CYCLES_UNSKIP
  | `METAOBJECTS_CREATE
  | `METAOBJECTS_UPDATE
  | `METAOBJECTS_DELETE
  | `FINANCE_APP_STAFF_MEMBER_GRANT
  | `FINANCE_APP_STAFF_MEMBER_REVOKE
  | `FINANCE_APP_STAFF_MEMBER_DELETE
  | `FINANCE_APP_STAFF_MEMBER_UPDATE
  | `ROLLOUTS_CREATE
  | `ROLLOUTS_DELETE
  | `ROLLOUTS_RESOURCE_CHANGE_ADDED
  | `ROLLOUTS_RESOURCE_CHANGE_REMOVED
  | `ROLLOUTS_RESOURCE_CHANGE_UPDATED
  | `ROLLOUTS_UPDATE
  | `DISCOUNTS_CREATE
  | `DISCOUNTS_UPDATE
  | `DISCOUNTS_DELETE
  | `DISCOUNTS_REDEEMCODE_ADDED
  | `DISCOUNTS_REDEEMCODE_REMOVED
  | `METAFIELD_DEFINITIONS_CREATE
  | `METAFIELD_DEFINITIONS_UPDATE
  | `METAFIELD_DEFINITIONS_DELETE
  | `DELIVERY_PROMISE_SETTINGS_UPDATE
  | `MARKETS_BACKUP_REGION_UPDATE
  | `CHECKOUT_AND_ACCOUNTS_CONFIGURATIONS_UPDATE
  | `REQUESTED_ORDER_EDIT_CREATED
  | `REQUESTED_ORDER_EDIT_RESOLVED
  | `REQUESTED_ORDER_EDIT_DECLINED
  | `Unknown of string ]
(** @canonical Shopify_graphql.Webhook_subscription_topic.t *)

type weight_unit =
  [ `KILOGRAMS | `GRAMS | `POUNDS | `OUNCES | `Unknown of string ]
(** @canonical Shopify_graphql.Weight_unit.t *)

(* Custom scalars. *)

(** @canonical Shopify_graphql.Decimal.t *)
type decimal = Decimal of string [@@unboxed]

(** @canonical Shopify_graphql.Html.t *)
type html = Html of string [@@unboxed]

(** @canonical Shopify_graphql.Money.t *)
type money = Money of string [@@unboxed]

(** @canonical Shopify_graphql.Url.t *)
type url = Url of string [@@unboxed]

(** @canonical Shopify_graphql.Unsigned_int64.t *)
type unsigned_int64 = Unsigned_int64 of string [@@unboxed]

(* Input objects. *)

type attribute_input = [ `AttributeInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Attribute_input.t *)

type barcode_input = [ `BarcodeInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Barcode_input.t *)

type collection_create_conditions_source_input =
  [ `CollectionCreateConditionsSourceInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_create_conditions_source_input.t *)

type collection_create_input = [ `CollectionCreateInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_create_input.t *)

type collection_create_source_exclusion_input =
  [ `CollectionCreateSourceExclusionInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_create_source_exclusion_input.t *)

type collection_create_source_inclusion_input =
  [ `CollectionCreateSourceInclusionInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_create_source_inclusion_input.t *)

type collection_create_source_target_input =
  [ `CollectionCreateSourceTargetInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_create_source_target_input.t *)

type collection_create_sub_collections_source_input =
  [ `CollectionCreateSubCollectionsSourceInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_create_sub_collections_source_input.t *)

type collection_delete_input = [ `CollectionDeleteInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_delete_input.t *)

type collection_exclusion_product_selection_input =
  [ `CollectionExclusionProductSelectionInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_exclusion_product_selection_input.t *)

type collection_inclusion_product_selection_input =
  [ `CollectionInclusionProductSelectionInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_inclusion_product_selection_input.t *)

type collection_shareable_source_input =
  [ `CollectionShareableSourceInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_shareable_source_input.t *)

type collection_source_exclusion_condition_collection_input =
  [ `CollectionSourceExclusionConditionCollectionInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_exclusion_condition_collection_input.t *)

type collection_source_exclusion_condition_input =
  [ `CollectionSourceExclusionConditionInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_exclusion_condition_input.t *)

type collection_source_exclusion_condition_product_category_input =
  [ `CollectionSourceExclusionConditionProductCategoryInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_exclusion_condition_product_category_input.t *)

type collection_source_exclusion_condition_product_category_value_input =
  [ `CollectionSourceExclusionConditionProductCategoryValueInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_exclusion_condition_product_category_value_input.t *)

type collection_source_exclusion_condition_product_tag_input =
  [ `CollectionSourceExclusionConditionProductTagInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_exclusion_condition_product_tag_input.t *)

type collection_source_exclusion_condition_product_type_input =
  [ `CollectionSourceExclusionConditionProductTypeInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_exclusion_condition_product_type_input.t *)

type collection_source_exclusion_condition_product_vendor_input =
  [ `CollectionSourceExclusionConditionProductVendorInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_exclusion_condition_product_vendor_input.t *)

type collection_source_exclusion_condition_update_collection_input =
  [ `CollectionSourceExclusionConditionUpdateCollectionInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_exclusion_condition_update_collection_input.t *)

type collection_source_exclusion_condition_update_input =
  [ `CollectionSourceExclusionConditionUpdateInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_exclusion_condition_update_input.t *)

type collection_source_exclusion_condition_update_product_category_input =
  [ `CollectionSourceExclusionConditionUpdateProductCategoryInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_exclusion_condition_update_product_category_input.t *)

type collection_source_exclusion_condition_update_product_tag_input =
  [ `CollectionSourceExclusionConditionUpdateProductTagInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_exclusion_condition_update_product_tag_input.t *)

type collection_source_exclusion_condition_update_product_type_input =
  [ `CollectionSourceExclusionConditionUpdateProductTypeInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_exclusion_condition_update_product_type_input.t *)

type collection_source_exclusion_condition_update_product_vendor_input =
  [ `CollectionSourceExclusionConditionUpdateProductVendorInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_exclusion_condition_update_product_vendor_input.t *)

type collection_source_inclusion_condition_input =
  [ `CollectionSourceInclusionConditionInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_input.t *)

type collection_source_inclusion_condition_metafield_boolean_input =
  [ `CollectionSourceInclusionConditionMetafieldBooleanInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_metafield_boolean_input.t *)

type collection_source_inclusion_condition_metafield_decimal_input =
  [ `CollectionSourceInclusionConditionMetafieldDecimalInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_metafield_decimal_input.t *)

type collection_source_inclusion_condition_metafield_int_input =
  [ `CollectionSourceInclusionConditionMetafieldIntInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_metafield_int_input.t *)

type collection_source_inclusion_condition_metafield_metaobject_input =
  [ `CollectionSourceInclusionConditionMetafieldMetaobjectInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_metafield_metaobject_input.t *)

type collection_source_inclusion_condition_metafield_metaobject_list_input =
  [ `CollectionSourceInclusionConditionMetafieldMetaobjectListInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_metafield_metaobject_list_input.t *)

type collection_source_inclusion_condition_metafield_string_input =
  [ `CollectionSourceInclusionConditionMetafieldStringInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_metafield_string_input.t *)

type collection_source_inclusion_condition_metafield_string_list_input =
  [ `CollectionSourceInclusionConditionMetafieldStringListInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_metafield_string_list_input.t *)

type collection_source_inclusion_condition_product_category_input =
  [ `CollectionSourceInclusionConditionProductCategoryInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_product_category_input.t *)

type collection_source_inclusion_condition_product_category_value_input =
  [ `CollectionSourceInclusionConditionProductCategoryValueInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_product_category_value_input.t *)

type collection_source_inclusion_condition_product_status_input =
  [ `CollectionSourceInclusionConditionProductStatusInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_product_status_input.t *)

type collection_source_inclusion_condition_product_tag_input =
  [ `CollectionSourceInclusionConditionProductTagInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_product_tag_input.t *)

type collection_source_inclusion_condition_product_title_input =
  [ `CollectionSourceInclusionConditionProductTitleInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_product_title_input.t *)

type collection_source_inclusion_condition_product_type_input =
  [ `CollectionSourceInclusionConditionProductTypeInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_product_type_input.t *)

type collection_source_inclusion_condition_product_vendor_input =
  [ `CollectionSourceInclusionConditionProductVendorInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_product_vendor_input.t *)

type collection_source_inclusion_condition_update_input =
  [ `CollectionSourceInclusionConditionUpdateInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_input.t *)

type collection_source_inclusion_condition_update_metafield_boolean_input =
  [ `CollectionSourceInclusionConditionUpdateMetafieldBooleanInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_metafield_boolean_input.t *)

type collection_source_inclusion_condition_update_metafield_decimal_input =
  [ `CollectionSourceInclusionConditionUpdateMetafieldDecimalInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_metafield_decimal_input.t *)

type collection_source_inclusion_condition_update_metafield_int_input =
  [ `CollectionSourceInclusionConditionUpdateMetafieldIntInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_metafield_int_input.t *)

type collection_source_inclusion_condition_update_metafield_metaobject_input =
  [ `CollectionSourceInclusionConditionUpdateMetafieldMetaobjectInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_metafield_metaobject_input.t *)

type collection_source_inclusion_condition_update_metafield_metaobject_list_input =
  [ `CollectionSourceInclusionConditionUpdateMetafieldMetaobjectListInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_metafield_metaobject_list_input.t *)

type collection_source_inclusion_condition_update_metafield_string_input =
  [ `CollectionSourceInclusionConditionUpdateMetafieldStringInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_metafield_string_input.t *)

type collection_source_inclusion_condition_update_metafield_string_list_input =
  [ `CollectionSourceInclusionConditionUpdateMetafieldStringListInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_metafield_string_list_input.t *)

type collection_source_inclusion_condition_update_product_category_input =
  [ `CollectionSourceInclusionConditionUpdateProductCategoryInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_product_category_input.t *)

type collection_source_inclusion_condition_update_product_status_input =
  [ `CollectionSourceInclusionConditionUpdateProductStatusInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_product_status_input.t *)

type collection_source_inclusion_condition_update_product_tag_input =
  [ `CollectionSourceInclusionConditionUpdateProductTagInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_product_tag_input.t *)

type collection_source_inclusion_condition_update_product_title_input =
  [ `CollectionSourceInclusionConditionUpdateProductTitleInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_product_title_input.t *)

type collection_source_inclusion_condition_update_product_type_input =
  [ `CollectionSourceInclusionConditionUpdateProductTypeInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_product_type_input.t *)

type collection_source_inclusion_condition_update_product_vendor_input =
  [ `CollectionSourceInclusionConditionUpdateProductVendorInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_product_vendor_input.t *)

type collection_source_inclusion_condition_update_variant_compare_at_price_input =
  [ `CollectionSourceInclusionConditionUpdateVariantCompareAtPriceInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_variant_compare_at_price_input.t *)

type collection_source_inclusion_condition_update_variant_inventory_input =
  [ `CollectionSourceInclusionConditionUpdateVariantInventoryInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_variant_inventory_input.t *)

type collection_source_inclusion_condition_update_variant_price_input =
  [ `CollectionSourceInclusionConditionUpdateVariantPriceInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_variant_price_input.t *)

type collection_source_inclusion_condition_update_variant_title_input =
  [ `CollectionSourceInclusionConditionUpdateVariantTitleInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_variant_title_input.t *)

type collection_source_inclusion_condition_update_variant_weight_input =
  [ `CollectionSourceInclusionConditionUpdateVariantWeightInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_update_variant_weight_input.t *)

type collection_source_inclusion_condition_variant_compare_at_price_input =
  [ `CollectionSourceInclusionConditionVariantCompareAtPriceInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_variant_compare_at_price_input.t *)

type collection_source_inclusion_condition_variant_inventory_input =
  [ `CollectionSourceInclusionConditionVariantInventoryInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_variant_inventory_input.t *)

type collection_source_inclusion_condition_variant_price_input =
  [ `CollectionSourceInclusionConditionVariantPriceInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_variant_price_input.t *)

type collection_source_inclusion_condition_variant_title_input =
  [ `CollectionSourceInclusionConditionVariantTitleInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_variant_title_input.t *)

type collection_source_inclusion_condition_variant_weight_input =
  [ `CollectionSourceInclusionConditionVariantWeightInput ]
  Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_source_inclusion_condition_variant_weight_input.t *)

type collection_update_conditions_source_input =
  [ `CollectionUpdateConditionsSourceInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_update_conditions_source_input.t *)

type collection_update_input = [ `CollectionUpdateInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_update_input.t *)

type collection_update_source_exclusion_condition_input =
  [ `CollectionUpdateSourceExclusionConditionInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_update_source_exclusion_condition_input.t *)

type collection_update_source_exclusion_input =
  [ `CollectionUpdateSourceExclusionInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_update_source_exclusion_input.t *)

type collection_update_source_inclusion_condition_input =
  [ `CollectionUpdateSourceInclusionConditionInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_update_source_inclusion_condition_input.t *)

type collection_update_source_inclusion_input =
  [ `CollectionUpdateSourceInclusionInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_update_source_inclusion_input.t *)

type collection_update_source_target_input =
  [ `CollectionUpdateSourceTargetInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_update_source_target_input.t *)

type collection_update_sub_collections_source_input =
  [ `CollectionUpdateSubCollectionsSourceInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Collection_update_sub_collections_source_input.t *)

type country_harmonized_system_code_input =
  [ `CountryHarmonizedSystemCodeInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Country_harmonized_system_code_input.t *)

type create_media_input = [ `CreateMediaInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Create_media_input.t *)

type customer_delete_input = [ `CustomerDeleteInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Customer_delete_input.t *)

type customer_email_marketing_consent_input =
  [ `CustomerEmailMarketingConsentInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Customer_email_marketing_consent_input.t *)

type customer_input = [ `CustomerInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Customer_input.t *)

type customer_marketing_consent_input =
  [ `CustomerMarketingConsentInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Customer_marketing_consent_input.t *)

type customer_sms_marketing_consent_input =
  [ `CustomerSmsMarketingConsentInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Customer_sms_marketing_consent_input.t *)

type fulfillment_input = [ `FulfillmentInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Fulfillment_input.t *)

type fulfillment_order_line_item_input =
  [ `FulfillmentOrderLineItemInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Fulfillment_order_line_item_input.t *)

type fulfillment_order_line_items_input =
  [ `FulfillmentOrderLineItemsInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Fulfillment_order_line_items_input.t *)

type fulfillment_origin_address_input =
  [ `FulfillmentOriginAddressInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Fulfillment_origin_address_input.t *)

type fulfillment_tracking_input =
  [ `FulfillmentTrackingInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Fulfillment_tracking_input.t *)

type has_metafields_metafield_identifier_input =
  [ `HasMetafieldsMetafieldIdentifierInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Has_metafields_metafield_identifier_input.t *)

type image_input = [ `ImageInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Image_input.t *)

type image_transform_input = [ `ImageTransformInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Image_transform_input.t *)

type inventory_adjust_quantities_input =
  [ `InventoryAdjustQuantitiesInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Inventory_adjust_quantities_input.t *)

type inventory_adjustment_input =
  [ `InventoryAdjustmentInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Inventory_adjustment_input.t *)

type inventory_change_input = [ `InventoryChangeInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Inventory_change_input.t *)

type inventory_item_input = [ `InventoryItemInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Inventory_item_input.t *)

type inventory_item_measurement_input =
  [ `InventoryItemMeasurementInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Inventory_item_measurement_input.t *)

type inventory_level_input = [ `InventoryLevelInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Inventory_level_input.t *)

type inventory_quantity_input =
  [ `InventoryQuantityInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Inventory_quantity_input.t *)

type inventory_set_quantities_input =
  [ `InventorySetQuantitiesInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Inventory_set_quantities_input.t *)

type linked_metafield_create_input =
  [ `LinkedMetafieldCreateInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Linked_metafield_create_input.t *)

type localized_field_input = [ `LocalizedFieldInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Localized_field_input.t *)

type mailing_address_input = [ `MailingAddressInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Mailing_address_input.t *)

type metafield_definition_constraint_subtype_identifier =
  [ `MetafieldDefinitionConstraintSubtypeIdentifier ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Metafield_definition_constraint_subtype_identifier.t *)

type metafield_identifier_input =
  [ `MetafieldIdentifierInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Metafield_identifier_input.t *)

type metafield_input = [ `MetafieldInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Metafield_input.t *)

type metafields_set_input = [ `MetafieldsSetInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Metafields_set_input.t *)

type money_input = [ `MoneyInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Money_input.t *)

type option_create_input = [ `OptionCreateInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Option_create_input.t *)

type option_value_create_input =
  [ `OptionValueCreateInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Option_value_create_input.t *)

type order_cancel_refund_method_input =
  [ `OrderCancelRefundMethodInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Order_cancel_refund_method_input.t *)

type order_cancel_store_credit_refund_input =
  [ `OrderCancelStoreCreditRefundInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Order_cancel_store_credit_refund_input.t *)

type order_close_input = [ `OrderCloseInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Order_close_input.t *)

type order_input = [ `OrderInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Order_input.t *)

type order_mark_as_paid_input = [ `OrderMarkAsPaidInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Order_mark_as_paid_input.t *)

type order_open_input = [ `OrderOpenInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Order_open_input.t *)

type product_claim_ownership_input =
  [ `ProductClaimOwnershipInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Product_claim_ownership_input.t *)

type product_create_input = [ `ProductCreateInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Product_create_input.t *)

type product_delete_input = [ `ProductDeleteInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Product_delete_input.t *)

type product_identifier_input =
  [ `ProductIdentifierInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Product_identifier_input.t *)

type product_update_identifiers =
  [ `ProductUpdateIdentifiers ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Product_update_identifiers.t *)

type product_update_input = [ `ProductUpdateInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Product_update_input.t *)

type product_variants_bulk_input =
  [ `ProductVariantsBulkInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Product_variants_bulk_input.t *)

type seo_input = [ `SEOInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Seo_input.t *)

type staged_upload_input = [ `StagedUploadInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Staged_upload_input.t *)

type unique_metafield_value_input =
  [ `UniqueMetafieldValueInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Unique_metafield_value_input.t *)

type unit_price_measurement_input =
  [ `UnitPriceMeasurementInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Unit_price_measurement_input.t *)

type variant_option_value_input =
  [ `VariantOptionValueInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Variant_option_value_input.t *)

type webhook_subscription_input =
  [ `WebhookSubscriptionInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Webhook_subscription_input.t *)

type weight_input = [ `WeightInput ] Graphql_select.Input.t
(** @canonical Shopify_graphql.Weight_input.t *)
