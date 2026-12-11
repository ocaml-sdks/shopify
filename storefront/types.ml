(** The schema's types, with no values: the phantom types of its objects, interfaces and unions, its connections, enums, custom scalars and input objects. The modules of the types refer to each other through these, without recursive modules. *)

type query = Graphql_select.query
type mutation = Graphql_select.mutation

type any
(** The type of the identifiers that the schema does not tie to a type. *)

(* Objects, interfaces and unions. *)

type api_version
type applied_gift_card
type article
type article_author
type article_edge
type attribute
type automatic_discount_application
type base_cart_discount_application
type base_cart_line
type base_cart_line_edge
type blog
type blog_edge
type brand
type brand_color_group
type brand_colors
type cart
type cart_address
type cart_attributes_update_payload
type cart_automatic_discount_allocation
type cart_automatic_discount_application
type cart_billing_address_update_payload
type cart_buyer_identity
type cart_buyer_identity_update_payload
type cart_clone_payload
type cart_code_discount_allocation
type cart_code_discount_application
type cart_completion_action
type cart_completion_action_required
type cart_completion_attempt_result
type cart_completion_failed
type cart_completion_processing
type cart_completion_success
type cart_cost
type cart_create_payload
type cart_custom_discount_allocation
type cart_custom_discount_application
type cart_delivery
type cart_delivery_address
type cart_delivery_addresses_add_payload
type cart_delivery_addresses_remove_payload
type cart_delivery_addresses_replace_payload
type cart_delivery_addresses_update_payload
type cart_delivery_coordinates_preference
type cart_delivery_group
type cart_delivery_group_edge
type cart_delivery_option
type cart_delivery_preference
type cart_discount_allocation
type cart_discount_application
type cart_discount_code
type cart_discount_codes_update_payload
type cart_estimated_cost
type cart_gift_card_codes_add_payload
type cart_gift_card_codes_remove_payload
type cart_gift_card_codes_update_payload
type cart_line
type cart_line_cost
type cart_line_estimated_cost
type cart_line_instructions
type cart_line_parent_relationship
type cart_lines_add_payload
type cart_lines_remove_payload
type cart_lines_update_payload
type cart_metafield_delete_payload
type cart_metafields_set_payload
type cart_note_update_payload
type cart_operation_error
type cart_payment_update_payload
type cart_preferences
type cart_prepare_for_completion_payload
type cart_prepare_for_completion_result
type cart_remove_personal_data_payload
type cart_selectable_address
type cart_selected_delivery_options_update_payload
type cart_status_not_ready
type cart_status_ready
type cart_submit_for_completion_payload
type cart_submit_for_completion_result
type cart_throttled
type cart_user_error
type cart_warning
type collection
type collection_edge
type comment
type comment_author
type comment_edge
type company
type company_contact
type company_location
type complete_payment_challenge
type completion_error
type componentizable_cart_line
type count
type country
type currency
type customer
type customer_access_token
type customer_access_token_create_payload
type customer_access_token_create_with_multipass_payload
type customer_access_token_delete_payload
type customer_access_token_renew_payload
type customer_activate_by_url_payload
type customer_activate_payload
type customer_address_create_payload
type customer_address_delete_payload
type customer_address_update_payload
type customer_create_payload
type customer_default_address_update_payload
type customer_recover_payload
type customer_reset_by_url_payload
type customer_reset_payload
type customer_update_payload
type customer_user_error
type delivery_address
type discount_allocation
type discount_application
type discount_application_edge
type discount_code_application
type displayable_error
type domain
type external_video
type filter
type filter_value
type fulfillment
type fulfillment_line_item
type fulfillment_line_item_edge
type fulfillment_tracking_info
type generic_file
type has_metafields
type image
type image_edge
type in_context_annotation
type in_context_annotation_type
type language
type localization
type location
type location_address
type location_edge
type mailing_address
type mailing_address_edge
type manual_discount_application
type market
type media
type media_edge
type media_image
type media_presentation
type menu
type menu_item
type menu_item_resource
type merchandise
type metafield
type metafield_delete_user_error
type metafield_parent_resource
type metafield_reference
type metafield_reference_edge
type metafields_set_user_error
type metaobject
type metaobject_edge
type metaobject_field
type metaobject_seo
type model3d
type model3d_source
type money_v2
type node
type online_store_publishable
type order
type order_edge
type order_line_item
type order_line_item_edge
type page
type page_edge
type page_info
type paginated_sitemap_resources
type payment_settings
type predictive_search_result
type pricing_percentage_value
type pricing_value
type product
type product_edge
type product_option
type product_option_value
type product_option_value_swatch
type product_price_range
type product_variant
type product_variant_component
type product_variant_component_edge
type product_variant_edge
type purchasing_company
type quantity_price_break
type quantity_price_break_edge
type quantity_rule
type seo
type script_discount_application
type search_query_suggestion
type search_result_item
type search_result_item_edge
type selected_option
type selling_plan
type selling_plan_allocation
type selling_plan_allocation_edge
type selling_plan_allocation_price_adjustment
type selling_plan_billing_policy
type selling_plan_checkout_charge
type selling_plan_checkout_charge_percentage_value
type selling_plan_checkout_charge_value
type selling_plan_delivery_policy
type selling_plan_edge
type selling_plan_fixed_amount_price_adjustment
type selling_plan_fixed_price_adjustment
type selling_plan_group
type selling_plan_group_edge
type selling_plan_group_option
type selling_plan_option
type selling_plan_percentage_price_adjustment
type selling_plan_price_adjustment
type selling_plan_price_adjustment_value
type selling_plan_recurring_billing_policy
type selling_plan_recurring_delivery_policy
type shop
type shop_pay_installments_financing_plan
type shop_pay_installments_financing_plan_term
type shop_pay_installments_pricing
type shop_pay_installments_product_variant_pricing
type shop_pay_payment_request
type shop_pay_payment_request_contact_field
type shop_pay_payment_request_delivery_method
type shop_pay_payment_request_discount
type shop_pay_payment_request_image
type shop_pay_payment_request_line_item
type shop_pay_payment_request_receipt
type shop_pay_payment_request_session
type shop_pay_payment_request_session_create_payload
type shop_pay_payment_request_session_submit_payload
type shop_pay_payment_request_shipping_line
type shop_pay_payment_request_shop_user
type shop_pay_payment_request_total_shipping_price
type shop_policy
type shop_policy_with_default
type sitemap
type sitemap_image
type sitemap_resource
type sitemap_resource_interface
type sitemap_resource_metaobject
type social_login_provider
type store_availability
type store_availability_edge
type string_connection
type string_edge
type submission_error
type submit_already_accepted
type submit_failed
type submit_success
type submit_throttled
type swatch
type taxonomy_category
type trackable
type translation
type unit_price_measurement
type url_redirect
type url_redirect_edge
type user_error
type user_errors_shop_pay_payment_request_session_user_errors
type video
type video_source

(* Connections. *)

type article_connection =
  (article, [ `ArticleConnection ]) Graphql_select.connection

type base_cart_line_connection =
  (base_cart_line, [ `BaseCartLineConnection ]) Graphql_select.connection

type blog_connection = (blog, [ `BlogConnection ]) Graphql_select.connection

type cart_delivery_group_connection =
  ( cart_delivery_group,
    [ `CartDeliveryGroupConnection ] )
  Graphql_select.connection

type collection_connection =
  (collection, [ `CollectionConnection ]) Graphql_select.connection

type comment_connection =
  (comment, [ `CommentConnection ]) Graphql_select.connection

type discount_application_connection =
  ( discount_application,
    [ `DiscountApplicationConnection ] )
  Graphql_select.connection

type fulfillment_line_item_connection =
  ( fulfillment_line_item,
    [ `FulfillmentLineItemConnection ] )
  Graphql_select.connection

type image_connection = (image, [ `ImageConnection ]) Graphql_select.connection

type location_connection =
  (location, [ `LocationConnection ]) Graphql_select.connection

type mailing_address_connection =
  (mailing_address, [ `MailingAddressConnection ]) Graphql_select.connection

type media_connection = (media, [ `MediaConnection ]) Graphql_select.connection

type metafield_reference_connection =
  ( metafield_reference,
    [ `MetafieldReferenceConnection ] )
  Graphql_select.connection

type metaobject_connection =
  (metaobject, [ `MetaobjectConnection ]) Graphql_select.connection

type order_connection = (order, [ `OrderConnection ]) Graphql_select.connection

type order_line_item_connection =
  (order_line_item, [ `OrderLineItemConnection ]) Graphql_select.connection

type page_connection = (page, [ `PageConnection ]) Graphql_select.connection

type product_connection =
  (product, [ `ProductConnection ]) Graphql_select.connection

type product_variant_component_connection =
  ( product_variant_component,
    [ `ProductVariantComponentConnection ] )
  Graphql_select.connection

type product_variant_connection =
  (product_variant, [ `ProductVariantConnection ]) Graphql_select.connection

type quantity_price_break_connection =
  ( quantity_price_break,
    [ `QuantityPriceBreakConnection ] )
  Graphql_select.connection

type search_result_item_connection =
  ( search_result_item,
    [ `SearchResultItemConnection ] )
  Graphql_select.connection

type selling_plan_allocation_connection =
  ( selling_plan_allocation,
    [ `SellingPlanAllocationConnection ] )
  Graphql_select.connection

type selling_plan_connection =
  (selling_plan, [ `SellingPlanConnection ]) Graphql_select.connection

type selling_plan_group_connection =
  ( selling_plan_group,
    [ `SellingPlanGroupConnection ] )
  Graphql_select.connection

type store_availability_connection =
  ( store_availability,
    [ `StoreAvailabilityConnection ] )
  Graphql_select.connection

type url_redirect_connection =
  (url_redirect, [ `UrlRedirectConnection ]) Graphql_select.connection

(* Enums. *)

type article_sort_keys =
  [ `TITLE
  | `BLOG_TITLE
  | `AUTHOR
  | `UPDATED_AT
  | `PUBLISHED_AT
  | `ID
  | `CREATED_AT
  | `RELEVANCE
  | `Unknown of string ]

type blog_sort_keys =
  [ `HANDLE | `TITLE | `ID | `RELEVANCE | `Unknown of string ]

type card_brand =
  [ `VISA
  | `MASTERCARD
  | `DISCOVER
  | `AMERICAN_EXPRESS
  | `DINERS_CLUB
  | `JCB
  | `Unknown of string ]

type cart_card_source = [ `SAVED_CREDIT_CARD | `Unknown of string ]

type cart_delivery_group_type =
  [ `SUBSCRIPTION | `ONE_TIME_PURCHASE | `Unknown of string ]

type cart_error_code =
  [ `INVALID
  | `LESS_THAN
  | `INVALID_MERCHANDISE_LINE
  | `MERCHANDISE_NOT_APPLICABLE
  | `MERCHANDISE_LINE_TRANSFORMERS_RUN_ERROR
  | `MISSING_DISCOUNT_CODE
  | `MISSING_NOTE
  | `NOTE_TOO_LONG
  | `INVALID_DELIVERY_GROUP
  | `INVALID_DELIVERY_OPTION
  | `PENDING_DELIVERY_GROUPS
  | `INVALID_PAYMENT
  | `PAYMENT_METHOD_NOT_SUPPORTED
  | `PAYMENT_METHOD_NOT_APPLICABLE
  | `INVALID_PAYMENT_DEFERRED_PAYMENT_REQUIRED
  | `INVALID_PAYMENT_EMPTY_CART
  | `VALIDATION_CUSTOM
  | `INVALID_METAFIELDS
  | `MISSING_CUSTOMER_ACCESS_TOKEN
  | `INVALID_COMPANY_LOCATION
  | `INVALID_INCREMENT
  | `MINIMUM_NOT_MET
  | `MAXIMUM_EXCEEDED
  | `TOO_MANY_DELIVERY_ADDRESSES
  | `ONLY_ONE_DELIVERY_ADDRESS_CAN_BE_SELECTED
  | `INVALID_DELIVERY_ADDRESS_ID
  | `BUYER_CANNOT_PURCHASE_FOR_COMPANY_LOCATION
  | `BUNDLES_AND_ADDONS_CANNOT_BE_MIXED
  | `PARENT_LINE_INVALID_REFERENCE
  | `PARENT_LINE_NOT_FOUND
  | `PARENT_LINE_NESTING_TOO_DEEP
  | `PARENT_LINE_OPERATION_BLOCKED
  | `GIFT_CARD_RECIPIENT_INVALID
  | `ADDRESS_FIELD_IS_REQUIRED
  | `ADDRESS_FIELD_IS_TOO_LONG
  | `ADDRESS_FIELD_CONTAINS_EMOJIS
  | `ADDRESS_FIELD_CONTAINS_HTML_TAGS
  | `ADDRESS_FIELD_CONTAINS_URL
  | `ADDRESS_FIELD_DOES_NOT_MATCH_EXPECTED_PATTERN
  | `INVALID_ZIP_CODE_FOR_PROVINCE
  | `INVALID_ZIP_CODE_FOR_COUNTRY
  | `ZIP_CODE_NOT_SUPPORTED
  | `PROVINCE_NOT_FOUND
  | `UNSPECIFIED_ADDRESS_ERROR
  | `PAYMENTS_CREDIT_CARD_BASE_EXPIRED
  | `PAYMENTS_CREDIT_CARD_BASE_GATEWAY_NOT_SUPPORTED
  | `PAYMENTS_CREDIT_CARD_GENERIC
  | `PAYMENTS_CREDIT_CARD_MONTH_INCLUSION
  | `PAYMENTS_CREDIT_CARD_NUMBER_INVALID
  | `PAYMENTS_CREDIT_CARD_NUMBER_INVALID_FORMAT
  | `PAYMENTS_CREDIT_CARD_VERIFICATION_VALUE_BLANK
  | `PAYMENTS_CREDIT_CARD_VERIFICATION_VALUE_INVALID_FOR_CARD_TYPE
  | `PAYMENTS_CREDIT_CARD_YEAR_EXPIRED
  | `PAYMENTS_CREDIT_CARD_YEAR_INVALID_EXPIRY_YEAR
  | `VARIANT_REQUIRES_SELLING_PLAN
  | `SELLING_PLAN_NOT_APPLICABLE
  | `SERVICE_UNAVAILABLE
  | `CART_TOO_LARGE
  | `Unknown of string ]

type cart_warning_code =
  [ `MERCHANDISE_NOT_ENOUGH_STOCK
  | `MERCHANDISE_OUT_OF_STOCK
  | `PAYMENTS_GIFT_CARDS_UNAVAILABLE
  | `DUPLICATE_DELIVERY_ADDRESS
  | `DISCOUNT_CODE_NOT_HONOURED
  | `DISCOUNT_NOT_FOUND
  | `DISCOUNT_CURRENTLY_INACTIVE
  | `DISCOUNT_USAGE_LIMIT_REACHED
  | `DISCOUNT_CUSTOMER_USAGE_LIMIT_REACHED
  | `DISCOUNT_CUSTOMER_NOT_ELIGIBLE
  | `DISCOUNT_ELIGIBLE_CUSTOMER_MISSING
  | `DISCOUNT_QUANTITY_NOT_IN_RANGE
  | `DISCOUNT_PURCHASE_NOT_IN_RANGE
  | `DISCOUNT_NO_ENTITLED_LINE_ITEMS
  | `DISCOUNT_NO_ENTITLED_SHIPPING_LINES
  | `DISCOUNT_INCOMPATIBLE_PURCHASE_TYPE
  | `MERCHANDISE_SELLING_PLAN_NOT_APPLICABLE_ON_COMPANY_LOCATION
  | `PRODUCT_UNAVAILABLE_IN_BUYER_LOCATION
  | `Unknown of string ]

type collection_sort_keys =
  [ `TITLE | `UPDATED_AT | `ID | `CREATED_AT | `RELEVANCE | `Unknown of string ]

type completion_error_code =
  [ `ERROR
  | `INVENTORY_RESERVATION_ERROR
  | `PAYMENT_ERROR
  | `PAYMENT_TRANSIENT_ERROR
  | `PAYMENT_AMOUNT_TOO_SMALL
  | `PAYMENT_GATEWAY_NOT_ENABLED_ERROR
  | `PAYMENT_INSUFFICIENT_FUNDS
  | `PAYMENT_INVALID_PAYMENT_METHOD
  | `PAYMENT_INVALID_CURRENCY
  | `PAYMENT_INVALID_CREDIT_CARD
  | `PAYMENT_INVALID_BILLING_ADDRESS
  | `PAYMENT_CARD_DECLINED
  | `PAYMENT_CALL_ISSUER
  | `Unknown of string ]

type count_precision = [ `EXACT | `AT_LEAST | `Unknown of string ]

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

type crop_region =
  [ `CENTER | `TOP | `BOTTOM | `LEFT | `RIGHT | `Unknown of string ]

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
  | `HTG
  | `HNL
  | `HKD
  | `HUF
  | `ISK
  | `INR
  | `IDR
  | `ILS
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
  | `TZS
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
  | `BYN
  | `BYR
  | `DJF
  | `GNF
  | `IRR
  | `LYD
  | `SLL
  | `STD
  | `STN
  | `TJS
  | `TOP
  | `VED
  | `VEF
  | `XXX
  | `Unknown of string ]

type customer_error_code =
  [ `BLANK
  | `INVALID
  | `TAKEN
  | `TOO_LONG
  | `TOO_SHORT
  | `UNIDENTIFIED_CUSTOMER
  | `CUSTOMER_DISABLED
  | `PASSWORD_STARTS_OR_ENDS_WITH_WHITESPACE
  | `CONTAINS_HTML_TAGS
  | `CONTAINS_URL
  | `TOKEN_INVALID
  | `ALREADY_ENABLED
  | `NOT_FOUND
  | `BAD_DOMAIN
  | `INVALID_MULTIPASS_REQUEST
  | `Unknown of string ]

type delivery_address_validation_strategy =
  [ `COUNTRY_CODE_ONLY | `STRICT | `Unknown of string ]

type delivery_method_type =
  [ `SHIPPING
  | `PICK_UP
  | `RETAIL
  | `LOCAL
  | `PICKUP_POINT
  | `NONE
  | `Unknown of string ]

type digital_wallet =
  [ `APPLE_PAY | `ANDROID_PAY | `GOOGLE_PAY | `SHOPIFY_PAY | `Unknown of string ]

type discount_application_allocation_method =
  [ `ACROSS | `EACH | `ONE | `Unknown of string ]

type discount_application_target_selection =
  [ `ALL | `ENTITLED | `EXPLICIT | `Unknown of string ]

type discount_application_target_type =
  [ `LINE_ITEM | `SHIPPING_LINE | `Unknown of string ]

type filter_presentation = [ `IMAGE | `SWATCH | `TEXT | `Unknown of string ]
type filter_type = [ `LIST | `PRICE_RANGE | `BOOLEAN | `Unknown of string ]
type image_content_type = [ `PNG | `JPG | `WEBP | `Unknown of string ]

type language_code =
  [ `AF
  | `AK
  | `AM
  | `AR
  | `AS
  | `AZ
  | `BE
  | `BG
  | `BM
  | `BN
  | `BO
  | `BR
  | `BS
  | `CA
  | `CE
  | `CKB
  | `CS
  | `CY
  | `DA
  | `DE
  | `DZ
  | `EE
  | `EL
  | `EN
  | `EO
  | `ES
  | `ET
  | `EU
  | `FA
  | `FF
  | `FI
  | `FIL
  | `FO
  | `FR
  | `FY
  | `GA
  | `GD
  | `GL
  | `GU
  | `GV
  | `HA
  | `HE
  | `HI
  | `HR
  | `HU
  | `HY
  | `IA
  | `ID
  | `IG
  | `II
  | `IS
  | `IT
  | `JA
  | `JV
  | `KA
  | `KI
  | `KK
  | `KL
  | `KM
  | `KN
  | `KO
  | `KS
  | `KU
  | `KW
  | `KY
  | `LB
  | `LG
  | `LN
  | `LO
  | `LT
  | `LU
  | `LV
  | `MG
  | `MI
  | `MK
  | `ML
  | `MN
  | `MR
  | `MS
  | `MT
  | `MY
  | `NB
  | `ND
  | `NE
  | `NL
  | `NN
  | `NO
  | `OM
  | `OR
  | `OS
  | `PA
  | `PL
  | `PS
  | `PT_BR
  | `PT_PT
  | `QU
  | `RM
  | `RN
  | `RO
  | `RU
  | `RW
  | `SA
  | `SC
  | `SD
  | `SE
  | `SG
  | `SI
  | `SK
  | `SL
  | `SN
  | `SO
  | `SQ
  | `SR
  | `SU
  | `SV
  | `SW
  | `TA
  | `TE
  | `TG
  | `TH
  | `TI
  | `TK
  | `TO
  | `TR
  | `TT
  | `UG
  | `UK
  | `UR
  | `UZ
  | `VI
  | `WO
  | `XH
  | `YI
  | `YO
  | `ZH_CN
  | `ZH_TW
  | `ZU
  | `ZH
  | `PT
  | `CU
  | `VO
  | `LA
  | `SH
  | `MO
  | `Unknown of string ]

type location_sort_keys =
  [ `ID | `NAME | `CITY | `DISTANCE | `CREATED_AT | `Unknown of string ]

type media_content_type =
  [ `EXTERNAL_VIDEO | `IMAGE | `MODEL_3D | `VIDEO | `Unknown of string ]

type media_host = [ `YOUTUBE | `VIMEO | `Unknown of string ]
type media_presentation_format = [ `MODEL_VIEWER | `IMAGE | `Unknown of string ]

type menu_item_type =
  [ `FRONTPAGE
  | `COLLECTION
  | `COLLECTIONS
  | `PRODUCT
  | `CATALOG
  | `PAGE
  | `BLOG
  | `ARTICLE
  | `SEARCH
  | `SHOP_POLICY
  | `HTTP
  | `METAOBJECT
  | `CUSTOMER_ACCOUNT_PAGE
  | `Unknown of string ]

type metafield_delete_error_code =
  [ `INVALID_OWNER
  | `METAFIELD_DOES_NOT_EXIST
  | `APP_NOT_AUTHORIZED
  | `Unknown of string ]

type metafields_set_user_error_code =
  [ `BLANK
  | `INCLUSION
  | `LESS_THAN_OR_EQUAL_TO
  | `PRESENT
  | `TOO_SHORT
  | `TOO_LONG
  | `INVALID_OWNER
  | `INVALID_VALUE
  | `INVALID_TYPE
  | `APP_NOT_AUTHORIZED
  | `Unknown of string ]

type order_cancel_reason =
  [ `CUSTOMER
  | `DECLINED
  | `FRAUD
  | `INVENTORY
  | `STAFF
  | `OTHER
  | `Unknown of string ]

type order_financial_status =
  [ `PENDING
  | `AUTHORIZED
  | `PARTIALLY_PAID
  | `PARTIALLY_REFUNDED
  | `VOIDED
  | `PAID
  | `REFUNDED
  | `Unknown of string ]

type order_fulfillment_status =
  [ `UNFULFILLED
  | `PARTIALLY_FULFILLED
  | `FULFILLED
  | `RESTOCKED
  | `PENDING_FULFILLMENT
  | `OPEN
  | `IN_PROGRESS
  | `ON_HOLD
  | `SCHEDULED
  | `Unknown of string ]

type order_sort_keys =
  [ `PROCESSED_AT
  | `TOTAL_PRICE
  | `ID
  | `CREATED_AT
  | `RELEVANCE
  | `Unknown of string ]

type page_sort_keys =
  [ `TITLE | `UPDATED_AT | `ID | `CREATED_AT | `RELEVANCE | `Unknown of string ]

type predictive_search_limit_scope = [ `ALL | `EACH | `Unknown of string ]

type predictive_search_type =
  [ `COLLECTION | `PRODUCT | `PAGE | `ARTICLE | `QUERY | `Unknown of string ]

type preference_delivery_method_type =
  [ `SHIPPING | `PICK_UP | `PICKUP_POINT | `Unknown of string ]

type product_collection_sort_keys =
  [ `TITLE
  | `PRICE
  | `BEST_SELLING
  | `CREATED
  | `ID
  | `MANUAL
  | `COLLECTION_DEFAULT
  | `RELEVANCE
  | `Unknown of string ]

type product_image_sort_keys =
  [ `CREATED_AT | `POSITION | `ID | `RELEVANCE | `Unknown of string ]

type product_media_sort_keys =
  [ `POSITION | `ID | `CREATED_AT | `RELEVANCE | `Unknown of string ]

type product_recommendation_intent =
  [ `RELATED | `COMPLEMENTARY | `Unknown of string ]

type product_sort_keys =
  [ `TITLE
  | `PRODUCT_TYPE
  | `VENDOR
  | `UPDATED_AT
  | `CREATED_AT
  | `BEST_SELLING
  | `PRICE
  | `ID
  | `RELEVANCE
  | `Unknown of string ]

type product_variant_sort_keys =
  [ `TITLE
  | `SKU
  | `POSITION
  | `ID
  | `RELEVANCE
  | `CREATED_AT
  | `Unknown of string ]

type search_prefix_query_type = [ `LAST | `NONE | `Unknown of string ]
type search_sort_keys = [ `PRICE | `RELEVANCE | `Unknown of string ]
type search_type = [ `PRODUCT | `PAGE | `ARTICLE | `Unknown of string ]

type search_unavailable_products_type =
  [ `SHOW | `HIDE | `LAST | `Unknown of string ]

type searchable_field =
  [ `AUTHOR
  | `BODY
  | `PRODUCT_TYPE
  | `TAG
  | `TITLE
  | `VARIANTS_BARCODE
  | `VARIANTS_SKU
  | `VARIANTS_TITLE
  | `VENDOR
  | `Unknown of string ]

type selling_plan_checkout_charge_type =
  [ `PERCENTAGE | `PRICE | `Unknown of string ]

type selling_plan_interval =
  [ `DAY | `MONTH | `WEEK | `YEAR | `Unknown of string ]

type shop_pay_installments_financing_plan_frequency =
  [ `WEEKLY | `MONTHLY | `Unknown of string ]

type shop_pay_installments_loan =
  [ `INTEREST | `SPLIT_PAY | `ZERO_PERCENT | `Unknown of string ]

type shop_pay_payment_request_delivery_method_type =
  [ `SHIPPING | `PICKUP | `Unknown of string ]

type sitemap_type =
  [ `PRODUCT
  | `COLLECTION
  | `PAGE
  | `METAOBJECT
  | `BLOG
  | `ARTICLE
  | `Unknown of string ]

type submission_error_code =
  [ `ERROR
  | `NO_DELIVERY_GROUP_SELECTED
  | `BUYER_IDENTITY_EMAIL_IS_INVALID
  | `BUYER_IDENTITY_EMAIL_REQUIRED
  | `BUYER_IDENTITY_PHONE_IS_INVALID
  | `DELIVERY_ADDRESS1_INVALID
  | `DELIVERY_ADDRESS1_REQUIRED
  | `DELIVERY_ADDRESS1_TOO_LONG
  | `DELIVERY_ADDRESS2_INVALID
  | `DELIVERY_ADDRESS2_REQUIRED
  | `DELIVERY_ADDRESS2_TOO_LONG
  | `DELIVERY_CITY_INVALID
  | `DELIVERY_CITY_REQUIRED
  | `DELIVERY_CITY_TOO_LONG
  | `DELIVERY_COMPANY_INVALID
  | `DELIVERY_COMPANY_REQUIRED
  | `DELIVERY_COMPANY_TOO_LONG
  | `DELIVERY_COUNTRY_REQUIRED
  | `DELIVERY_FIRST_NAME_INVALID
  | `DELIVERY_FIRST_NAME_REQUIRED
  | `DELIVERY_FIRST_NAME_TOO_LONG
  | `DELIVERY_INVALID_POSTAL_CODE_FOR_COUNTRY
  | `DELIVERY_INVALID_POSTAL_CODE_FOR_ZONE
  | `DELIVERY_LAST_NAME_INVALID
  | `DELIVERY_LAST_NAME_REQUIRED
  | `DELIVERY_LAST_NAME_TOO_LONG
  | `DELIVERY_NO_DELIVERY_AVAILABLE
  | `DELIVERY_NO_DELIVERY_AVAILABLE_FOR_MERCHANDISE_LINE
  | `DELIVERY_OPTIONS_PHONE_NUMBER_INVALID
  | `DELIVERY_OPTIONS_PHONE_NUMBER_REQUIRED
  | `DELIVERY_PHONE_NUMBER_INVALID
  | `DELIVERY_PHONE_NUMBER_REQUIRED
  | `DELIVERY_POSTAL_CODE_INVALID
  | `DELIVERY_POSTAL_CODE_REQUIRED
  | `DELIVERY_ZONE_NOT_FOUND
  | `DELIVERY_ZONE_REQUIRED_FOR_COUNTRY
  | `DELIVERY_ADDRESS_REQUIRED
  | `MERCHANDISE_NOT_APPLICABLE
  | `MERCHANDISE_LINE_LIMIT_REACHED
  | `MERCHANDISE_NOT_ENOUGH_STOCK_AVAILABLE
  | `MERCHANDISE_OUT_OF_STOCK
  | `MERCHANDISE_PRODUCT_NOT_PUBLISHED
  | `PAYMENTS_ADDRESS1_INVALID
  | `PAYMENTS_ADDRESS1_REQUIRED
  | `PAYMENTS_ADDRESS1_TOO_LONG
  | `PAYMENTS_ADDRESS2_INVALID
  | `PAYMENTS_ADDRESS2_REQUIRED
  | `PAYMENTS_ADDRESS2_TOO_LONG
  | `PAYMENTS_CITY_INVALID
  | `PAYMENTS_CITY_REQUIRED
  | `PAYMENTS_CITY_TOO_LONG
  | `PAYMENTS_COMPANY_INVALID
  | `PAYMENTS_COMPANY_REQUIRED
  | `PAYMENTS_COMPANY_TOO_LONG
  | `PAYMENTS_COUNTRY_REQUIRED
  | `PAYMENTS_CREDIT_CARD_BASE_EXPIRED
  | `PAYMENTS_CREDIT_CARD_BASE_GATEWAY_NOT_SUPPORTED
  | `PAYMENTS_CREDIT_CARD_BASE_INVALID_START_DATE_OR_ISSUE_NUMBER_FOR_DEBIT
  | `PAYMENTS_CREDIT_CARD_BRAND_NOT_SUPPORTED
  | `PAYMENTS_CREDIT_CARD_FIRST_NAME_BLANK
  | `PAYMENTS_CREDIT_CARD_GENERIC
  | `PAYMENTS_CREDIT_CARD_LAST_NAME_BLANK
  | `PAYMENTS_CREDIT_CARD_MONTH_INCLUSION
  | `PAYMENTS_CREDIT_CARD_NAME_INVALID
  | `PAYMENTS_CREDIT_CARD_NUMBER_INVALID
  | `PAYMENTS_CREDIT_CARD_NUMBER_INVALID_FORMAT
  | `PAYMENTS_CREDIT_CARD_SESSION_ID
  | `PAYMENTS_CREDIT_CARD_VERIFICATION_VALUE_BLANK
  | `PAYMENTS_CREDIT_CARD_VERIFICATION_VALUE_INVALID_FOR_CARD_TYPE
  | `PAYMENTS_CREDIT_CARD_YEAR_EXPIRED
  | `PAYMENTS_CREDIT_CARD_YEAR_INVALID_EXPIRY_YEAR
  | `PAYMENTS_FIRST_NAME_INVALID
  | `PAYMENTS_FIRST_NAME_REQUIRED
  | `PAYMENTS_FIRST_NAME_TOO_LONG
  | `PAYMENTS_INVALID_POSTAL_CODE_FOR_COUNTRY
  | `PAYMENTS_INVALID_POSTAL_CODE_FOR_ZONE
  | `PAYMENTS_LAST_NAME_INVALID
  | `PAYMENTS_LAST_NAME_REQUIRED
  | `PAYMENTS_LAST_NAME_TOO_LONG
  | `PAYMENTS_METHOD_UNAVAILABLE
  | `PAYMENTS_METHOD_REQUIRED
  | `PAYMENTS_UNACCEPTABLE_PAYMENT_AMOUNT
  | `PAYMENTS_PHONE_NUMBER_INVALID
  | `PAYMENTS_PHONE_NUMBER_REQUIRED
  | `PAYMENTS_POSTAL_CODE_INVALID
  | `PAYMENTS_POSTAL_CODE_REQUIRED
  | `PAYMENTS_SHOPIFY_PAYMENTS_REQUIRED
  | `PAYMENTS_WALLET_CONTENT_MISSING
  | `PAYMENTS_BILLING_ADDRESS_ZONE_NOT_FOUND
  | `PAYMENTS_BILLING_ADDRESS_ZONE_REQUIRED_FOR_COUNTRY
  | `REDIRECT_TO_CHECKOUT_REQUIRED
  | `TAXES_MUST_BE_DEFINED
  | `TAXES_LINE_ID_NOT_FOUND
  | `TAXES_DELIVERY_GROUP_ID_NOT_FOUND
  | `VALIDATION_CUSTOM
  | `Unknown of string ]

type unit_price_measurement_measured_type =
  [ `VOLUME
  | `WEIGHT
  | `LENGTH
  | `AREA
  | `COUNT
  | `UNKNOWN
  | `Unknown of string ]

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
  | `LB
  | `OZ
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

type unit_system = [ `IMPERIAL_SYSTEM | `METRIC_SYSTEM | `Unknown of string ]

type user_errors_shop_pay_payment_request_session_user_errors_code =
  [ `PAYMENT_REQUEST_INVALID_INPUT
  | `PAYMENT_REQUEST_NOT_FOUND
  | `IDEMPOTENCY_KEY_ALREADY_USED
  | `Unknown of string ]

type weight_unit =
  [ `KILOGRAMS | `GRAMS | `POUNDS | `OUNCES | `Unknown of string ]

(* Custom scalars. *)

type color = Color of string [@@unboxed]
type decimal = Decimal of string [@@unboxed]
type html = Html of string [@@unboxed]
type iso8601_date_time = Iso8601_date_time of string [@@unboxed]
type url = Url of string [@@unboxed]
type unsigned_int64 = Unsigned_int64 of string [@@unboxed]

(* Input objects. *)

type apple_pay_wallet_content_input =
  [ `ApplePayWalletContentInput ] Graphql_select.Input.t

type apple_pay_wallet_header_input =
  [ `ApplePayWalletHeaderInput ] Graphql_select.Input.t

type attribute_input = [ `AttributeInput ] Graphql_select.Input.t
type buyer_input = [ `BuyerInput ] Graphql_select.Input.t
type cart_address_input = [ `CartAddressInput ] Graphql_select.Input.t

type cart_buyer_identity_input =
  [ `CartBuyerIdentityInput ] Graphql_select.Input.t

type cart_delivery_address_input =
  [ `CartDeliveryAddressInput ] Graphql_select.Input.t

type cart_delivery_coordinates_preference_input =
  [ `CartDeliveryCoordinatesPreferenceInput ] Graphql_select.Input.t

type cart_delivery_input = [ `CartDeliveryInput ] Graphql_select.Input.t

type cart_delivery_preference_input =
  [ `CartDeliveryPreferenceInput ] Graphql_select.Input.t

type cart_direct_payment_method_input =
  [ `CartDirectPaymentMethodInput ] Graphql_select.Input.t

type cart_free_payment_method_input =
  [ `CartFreePaymentMethodInput ] Graphql_select.Input.t

type cart_input = [ `CartInput ] Graphql_select.Input.t

type cart_input_metafield_input =
  [ `CartInputMetafieldInput ] Graphql_select.Input.t

type cart_line_input = [ `CartLineInput ] Graphql_select.Input.t
type cart_line_parent_input = [ `CartLineParentInput ] Graphql_select.Input.t
type cart_line_update_input = [ `CartLineUpdateInput ] Graphql_select.Input.t

type cart_metafield_delete_input =
  [ `CartMetafieldDeleteInput ] Graphql_select.Input.t

type cart_metafields_set_input =
  [ `CartMetafieldsSetInput ] Graphql_select.Input.t

type cart_payment_input = [ `CartPaymentInput ] Graphql_select.Input.t
type cart_preferences_input = [ `CartPreferencesInput ] Graphql_select.Input.t

type cart_selectable_address_input =
  [ `CartSelectableAddressInput ] Graphql_select.Input.t

type cart_selectable_address_update_input =
  [ `CartSelectableAddressUpdateInput ] Graphql_select.Input.t

type cart_selected_delivery_option_input =
  [ `CartSelectedDeliveryOptionInput ] Graphql_select.Input.t

type cart_wallet_payment_method_input =
  [ `CartWalletPaymentMethodInput ] Graphql_select.Input.t

type category_filter = [ `CategoryFilter ] Graphql_select.Input.t

type customer_access_token_create_input =
  [ `CustomerAccessTokenCreateInput ] Graphql_select.Input.t

type customer_activate_input = [ `CustomerActivateInput ] Graphql_select.Input.t
type customer_create_input = [ `CustomerCreateInput ] Graphql_select.Input.t
type customer_reset_input = [ `CustomerResetInput ] Graphql_select.Input.t
type customer_update_input = [ `CustomerUpdateInput ] Graphql_select.Input.t
type delivery_address_input = [ `DeliveryAddressInput ] Graphql_select.Input.t
type geo_coordinate_input = [ `GeoCoordinateInput ] Graphql_select.Input.t

type has_metafields_identifier =
  [ `HasMetafieldsIdentifier ] Graphql_select.Input.t

type image_transform_input = [ `ImageTransformInput ] Graphql_select.Input.t
type mailing_address_input = [ `MailingAddressInput ] Graphql_select.Input.t
type metafield_filter = [ `MetafieldFilter ] Graphql_select.Input.t
type metaobject_handle_input = [ `MetaobjectHandleInput ] Graphql_select.Input.t
type money_input = [ `MoneyInput ] Graphql_select.Input.t
type price_range_filter = [ `PriceRangeFilter ] Graphql_select.Input.t
type product_filter = [ `ProductFilter ] Graphql_select.Input.t
type selected_option_input = [ `SelectedOptionInput ] Graphql_select.Input.t

type shop_pay_payment_request_delivery_method_input =
  [ `ShopPayPaymentRequestDeliveryMethodInput ] Graphql_select.Input.t

type shop_pay_payment_request_discount_input =
  [ `ShopPayPaymentRequestDiscountInput ] Graphql_select.Input.t

type shop_pay_payment_request_image_input =
  [ `ShopPayPaymentRequestImageInput ] Graphql_select.Input.t

type shop_pay_payment_request_input =
  [ `ShopPayPaymentRequestInput ] Graphql_select.Input.t

type shop_pay_payment_request_line_item_input =
  [ `ShopPayPaymentRequestLineItemInput ] Graphql_select.Input.t

type shop_pay_payment_request_shipping_line_input =
  [ `ShopPayPaymentRequestShippingLineInput ] Graphql_select.Input.t

type shop_pay_payment_request_total_shipping_price_input =
  [ `ShopPayPaymentRequestTotalShippingPriceInput ] Graphql_select.Input.t

type shop_pay_wallet_content_input =
  [ `ShopPayWalletContentInput ] Graphql_select.Input.t

type taxonomy_metafield_filter =
  [ `TaxonomyMetafieldFilter ] Graphql_select.Input.t

type variant_option_filter = [ `VariantOptionFilter ] Graphql_select.Input.t
type visitor_consent = [ `VisitorConsent ] Graphql_select.Input.t
