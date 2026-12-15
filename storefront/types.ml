(** The schema's types, with no values: the phantom types of its objects, interfaces and unions, its connections, enums, custom scalars and input objects. The modules of the types refer to each other through these, without recursive modules. *)

type query = Graphql_select.query
type mutation = Graphql_select.mutation

type any
(** The type of the identifiers that the schema does not tie to a type. *)

(* Objects, interfaces and unions. *)

type api_version
(** @canonical Shopify_storefront.Api_version.t *)

type applied_gift_card
(** @canonical Shopify_storefront.Applied_gift_card.t *)

type article
(** @canonical Shopify_storefront.Article.t *)

type article_author
(** @canonical Shopify_storefront.Article_author.t *)

type article_edge
(** @canonical Shopify_storefront.Article_edge.t *)

type attribute
(** @canonical Shopify_storefront.Attribute.t *)

type automatic_discount_application
(** @canonical Shopify_storefront.Automatic_discount_application.t *)

type base_cart_discount_application
(** @canonical Shopify_storefront.Base_cart_discount_application.t *)

type base_cart_line
(** @canonical Shopify_storefront.Base_cart_line.t *)

type base_cart_line_edge
(** @canonical Shopify_storefront.Base_cart_line_edge.t *)

type blog
(** @canonical Shopify_storefront.Blog.t *)

type blog_edge
(** @canonical Shopify_storefront.Blog_edge.t *)

type brand
(** @canonical Shopify_storefront.Brand.t *)

type brand_color_group
(** @canonical Shopify_storefront.Brand_color_group.t *)

type brand_colors
(** @canonical Shopify_storefront.Brand_colors.t *)

type cart
(** @canonical Shopify_storefront.Cart.t *)

type cart_address
(** @canonical Shopify_storefront.Cart_address.t *)

type cart_attributes_update_payload
(** @canonical Shopify_storefront.Cart_attributes_update_payload.t *)

type cart_automatic_discount_allocation
(** @canonical Shopify_storefront.Cart_automatic_discount_allocation.t *)

type cart_automatic_discount_application
(** @canonical Shopify_storefront.Cart_automatic_discount_application.t *)

type cart_billing_address_update_payload
(** @canonical Shopify_storefront.Cart_billing_address_update_payload.t *)

type cart_buyer_identity
(** @canonical Shopify_storefront.Cart_buyer_identity.t *)

type cart_buyer_identity_update_payload
(** @canonical Shopify_storefront.Cart_buyer_identity_update_payload.t *)

type cart_clone_payload
(** @canonical Shopify_storefront.Cart_clone_payload.t *)

type cart_code_discount_allocation
(** @canonical Shopify_storefront.Cart_code_discount_allocation.t *)

type cart_code_discount_application
(** @canonical Shopify_storefront.Cart_code_discount_application.t *)

type cart_completion_action
(** @canonical Shopify_storefront.Cart_completion_action.t *)

type cart_completion_action_required
(** @canonical Shopify_storefront.Cart_completion_action_required.t *)

type cart_completion_attempt_result
(** @canonical Shopify_storefront.Cart_completion_attempt_result.t *)

type cart_completion_failed
(** @canonical Shopify_storefront.Cart_completion_failed.t *)

type cart_completion_processing
(** @canonical Shopify_storefront.Cart_completion_processing.t *)

type cart_completion_success
(** @canonical Shopify_storefront.Cart_completion_success.t *)

type cart_cost
(** @canonical Shopify_storefront.Cart_cost.t *)

type cart_create_payload
(** @canonical Shopify_storefront.Cart_create_payload.t *)

type cart_custom_discount_allocation
(** @canonical Shopify_storefront.Cart_custom_discount_allocation.t *)

type cart_custom_discount_application
(** @canonical Shopify_storefront.Cart_custom_discount_application.t *)

type cart_delivery
(** @canonical Shopify_storefront.Cart_delivery.t *)

type cart_delivery_address
(** @canonical Shopify_storefront.Cart_delivery_address.t *)

type cart_delivery_addresses_add_payload
(** @canonical Shopify_storefront.Cart_delivery_addresses_add_payload.t *)

type cart_delivery_addresses_remove_payload
(** @canonical Shopify_storefront.Cart_delivery_addresses_remove_payload.t *)

type cart_delivery_addresses_replace_payload
(** @canonical Shopify_storefront.Cart_delivery_addresses_replace_payload.t *)

type cart_delivery_addresses_update_payload
(** @canonical Shopify_storefront.Cart_delivery_addresses_update_payload.t *)

type cart_delivery_coordinates_preference
(** @canonical Shopify_storefront.Cart_delivery_coordinates_preference.t *)

type cart_delivery_group
(** @canonical Shopify_storefront.Cart_delivery_group.t *)

type cart_delivery_group_edge
(** @canonical Shopify_storefront.Cart_delivery_group_edge.t *)

type cart_delivery_option
(** @canonical Shopify_storefront.Cart_delivery_option.t *)

type cart_delivery_preference
(** @canonical Shopify_storefront.Cart_delivery_preference.t *)

type cart_discount_allocation
(** @canonical Shopify_storefront.Cart_discount_allocation.t *)

type cart_discount_application
(** @canonical Shopify_storefront.Cart_discount_application.t *)

type cart_discount_code
(** @canonical Shopify_storefront.Cart_discount_code.t *)

type cart_discount_codes_update_payload
(** @canonical Shopify_storefront.Cart_discount_codes_update_payload.t *)

type cart_estimated_cost
(** @canonical Shopify_storefront.Cart_estimated_cost.t *)

type cart_gift_card_codes_add_payload
(** @canonical Shopify_storefront.Cart_gift_card_codes_add_payload.t *)

type cart_gift_card_codes_remove_payload
(** @canonical Shopify_storefront.Cart_gift_card_codes_remove_payload.t *)

type cart_gift_card_codes_update_payload
(** @canonical Shopify_storefront.Cart_gift_card_codes_update_payload.t *)

type cart_line
(** @canonical Shopify_storefront.Cart_line.t *)

type cart_line_cost
(** @canonical Shopify_storefront.Cart_line_cost.t *)

type cart_line_estimated_cost
(** @canonical Shopify_storefront.Cart_line_estimated_cost.t *)

type cart_line_instructions
(** @canonical Shopify_storefront.Cart_line_instructions.t *)

type cart_line_parent_relationship
(** @canonical Shopify_storefront.Cart_line_parent_relationship.t *)

type cart_lines_add_payload
(** @canonical Shopify_storefront.Cart_lines_add_payload.t *)

type cart_lines_remove_payload
(** @canonical Shopify_storefront.Cart_lines_remove_payload.t *)

type cart_lines_update_payload
(** @canonical Shopify_storefront.Cart_lines_update_payload.t *)

type cart_metafield_delete_payload
(** @canonical Shopify_storefront.Cart_metafield_delete_payload.t *)

type cart_metafields_set_payload
(** @canonical Shopify_storefront.Cart_metafields_set_payload.t *)

type cart_note_update_payload
(** @canonical Shopify_storefront.Cart_note_update_payload.t *)

type cart_operation_error
(** @canonical Shopify_storefront.Cart_operation_error.t *)

type cart_payment_update_payload
(** @canonical Shopify_storefront.Cart_payment_update_payload.t *)

type cart_preferences
(** @canonical Shopify_storefront.Cart_preferences.t *)

type cart_prepare_for_completion_payload
(** @canonical Shopify_storefront.Cart_prepare_for_completion_payload.t *)

type cart_prepare_for_completion_result
(** @canonical Shopify_storefront.Cart_prepare_for_completion_result.t *)

type cart_remove_personal_data_payload
(** @canonical Shopify_storefront.Cart_remove_personal_data_payload.t *)

type cart_selectable_address
(** @canonical Shopify_storefront.Cart_selectable_address.t *)

type cart_selected_delivery_options_update_payload
(** @canonical Shopify_storefront.Cart_selected_delivery_options_update_payload.t *)

type cart_status_not_ready
(** @canonical Shopify_storefront.Cart_status_not_ready.t *)

type cart_status_ready
(** @canonical Shopify_storefront.Cart_status_ready.t *)

type cart_submit_for_completion_payload
(** @canonical Shopify_storefront.Cart_submit_for_completion_payload.t *)

type cart_submit_for_completion_result
(** @canonical Shopify_storefront.Cart_submit_for_completion_result.t *)

type cart_throttled
(** @canonical Shopify_storefront.Cart_throttled.t *)

type cart_user_error
(** @canonical Shopify_storefront.Cart_user_error.t *)

type cart_warning
(** @canonical Shopify_storefront.Cart_warning.t *)

type collection
(** @canonical Shopify_storefront.Collection.t *)

type collection_edge
(** @canonical Shopify_storefront.Collection_edge.t *)

type comment
(** @canonical Shopify_storefront.Comment.t *)

type comment_author
(** @canonical Shopify_storefront.Comment_author.t *)

type comment_edge
(** @canonical Shopify_storefront.Comment_edge.t *)

type company
(** @canonical Shopify_storefront.Company.t *)

type company_contact
(** @canonical Shopify_storefront.Company_contact.t *)

type company_location
(** @canonical Shopify_storefront.Company_location.t *)

type complete_payment_challenge
(** @canonical Shopify_storefront.Complete_payment_challenge.t *)

type completion_error
(** @canonical Shopify_storefront.Completion_error.t *)

type componentizable_cart_line
(** @canonical Shopify_storefront.Componentizable_cart_line.t *)

type count
(** @canonical Shopify_storefront.Count.t *)

type country
(** @canonical Shopify_storefront.Country.t *)

type currency
(** @canonical Shopify_storefront.Currency.t *)

type customer
(** @canonical Shopify_storefront.Customer.t *)

type customer_access_token
(** @canonical Shopify_storefront.Customer_access_token.t *)

type customer_access_token_create_payload
(** @canonical Shopify_storefront.Customer_access_token_create_payload.t *)

type customer_access_token_create_with_multipass_payload
(** @canonical Shopify_storefront.Customer_access_token_create_with_multipass_payload.t *)

type customer_access_token_delete_payload
(** @canonical Shopify_storefront.Customer_access_token_delete_payload.t *)

type customer_access_token_renew_payload
(** @canonical Shopify_storefront.Customer_access_token_renew_payload.t *)

type customer_activate_by_url_payload
(** @canonical Shopify_storefront.Customer_activate_by_url_payload.t *)

type customer_activate_payload
(** @canonical Shopify_storefront.Customer_activate_payload.t *)

type customer_address_create_payload
(** @canonical Shopify_storefront.Customer_address_create_payload.t *)

type customer_address_delete_payload
(** @canonical Shopify_storefront.Customer_address_delete_payload.t *)

type customer_address_update_payload
(** @canonical Shopify_storefront.Customer_address_update_payload.t *)

type customer_create_payload
(** @canonical Shopify_storefront.Customer_create_payload.t *)

type customer_default_address_update_payload
(** @canonical Shopify_storefront.Customer_default_address_update_payload.t *)

type customer_recover_payload
(** @canonical Shopify_storefront.Customer_recover_payload.t *)

type customer_reset_by_url_payload
(** @canonical Shopify_storefront.Customer_reset_by_url_payload.t *)

type customer_reset_payload
(** @canonical Shopify_storefront.Customer_reset_payload.t *)

type customer_update_payload
(** @canonical Shopify_storefront.Customer_update_payload.t *)

type customer_user_error
(** @canonical Shopify_storefront.Customer_user_error.t *)

type delivery_address
(** @canonical Shopify_storefront.Delivery_address.t *)

type discount_allocation
(** @canonical Shopify_storefront.Discount_allocation.t *)

type discount_application
(** @canonical Shopify_storefront.Discount_application.t *)

type discount_application_edge
(** @canonical Shopify_storefront.Discount_application_edge.t *)

type discount_code_application
(** @canonical Shopify_storefront.Discount_code_application.t *)

type displayable_error
(** @canonical Shopify_storefront.Displayable_error.t *)

type domain
(** @canonical Shopify_storefront.Domain_2.t *)

type external_video
(** @canonical Shopify_storefront.External_video.t *)

type filter
(** @canonical Shopify_storefront.Filter.t *)

type filter_value
(** @canonical Shopify_storefront.Filter_value.t *)

type fulfillment
(** @canonical Shopify_storefront.Fulfillment.t *)

type fulfillment_line_item
(** @canonical Shopify_storefront.Fulfillment_line_item.t *)

type fulfillment_line_item_edge
(** @canonical Shopify_storefront.Fulfillment_line_item_edge.t *)

type fulfillment_tracking_info
(** @canonical Shopify_storefront.Fulfillment_tracking_info.t *)

type generic_file
(** @canonical Shopify_storefront.Generic_file.t *)

type has_metafields
(** @canonical Shopify_storefront.Has_metafields.t *)

type image
(** @canonical Shopify_storefront.Image.t *)

type image_edge
(** @canonical Shopify_storefront.Image_edge.t *)

type in_context_annotation
(** @canonical Shopify_storefront.In_context_annotation.t *)

type in_context_annotation_type
(** @canonical Shopify_storefront.In_context_annotation_type.t *)

type language
(** @canonical Shopify_storefront.Language.t *)

type localization
(** @canonical Shopify_storefront.Localization.t *)

type location
(** @canonical Shopify_storefront.Location.t *)

type location_address
(** @canonical Shopify_storefront.Location_address.t *)

type location_edge
(** @canonical Shopify_storefront.Location_edge.t *)

type mailing_address
(** @canonical Shopify_storefront.Mailing_address.t *)

type mailing_address_edge
(** @canonical Shopify_storefront.Mailing_address_edge.t *)

type manual_discount_application
(** @canonical Shopify_storefront.Manual_discount_application.t *)

type market
(** @canonical Shopify_storefront.Market.t *)

type media
(** @canonical Shopify_storefront.Media.t *)

type media_edge
(** @canonical Shopify_storefront.Media_edge.t *)

type media_image
(** @canonical Shopify_storefront.Media_image.t *)

type media_presentation
(** @canonical Shopify_storefront.Media_presentation.t *)

type menu
(** @canonical Shopify_storefront.Menu.t *)

type menu_item
(** @canonical Shopify_storefront.Menu_item.t *)

type menu_item_resource
(** @canonical Shopify_storefront.Menu_item_resource.t *)

type merchandise
(** @canonical Shopify_storefront.Merchandise.t *)

type metafield
(** @canonical Shopify_storefront.Metafield.t *)

type metafield_delete_user_error
(** @canonical Shopify_storefront.Metafield_delete_user_error.t *)

type metafield_parent_resource
(** @canonical Shopify_storefront.Metafield_parent_resource.t *)

type metafield_reference
(** @canonical Shopify_storefront.Metafield_reference.t *)

type metafield_reference_edge
(** @canonical Shopify_storefront.Metafield_reference_edge.t *)

type metafields_set_user_error
(** @canonical Shopify_storefront.Metafields_set_user_error.t *)

type metaobject
(** @canonical Shopify_storefront.Metaobject.t *)

type metaobject_edge
(** @canonical Shopify_storefront.Metaobject_edge.t *)

type metaobject_field
(** @canonical Shopify_storefront.Metaobject_field.t *)

type metaobject_seo
(** @canonical Shopify_storefront.Metaobject_seo.t *)

type model3d
(** @canonical Shopify_storefront.Model3d.t *)

type model3d_source
(** @canonical Shopify_storefront.Model3d_source.t *)

type money_v2
(** @canonical Shopify_storefront.Money_v2.t *)

type node
(** @canonical Shopify_storefront.Node.t *)

type online_store_publishable
(** @canonical Shopify_storefront.Online_store_publishable.t *)

type order
(** @canonical Shopify_storefront.Order.t *)

type order_edge
(** @canonical Shopify_storefront.Order_edge.t *)

type order_line_item
(** @canonical Shopify_storefront.Order_line_item.t *)

type order_line_item_edge
(** @canonical Shopify_storefront.Order_line_item_edge.t *)

type page
(** @canonical Shopify_storefront.Page_2.t *)

type page_edge
(** @canonical Shopify_storefront.Page_edge.t *)

type page_info
(** @canonical Shopify_storefront.Page_info.t *)

type paginated_sitemap_resources
(** @canonical Shopify_storefront.Paginated_sitemap_resources.t *)

type payment_settings
(** @canonical Shopify_storefront.Payment_settings.t *)

type predictive_search_result
(** @canonical Shopify_storefront.Predictive_search_result.t *)

type pricing_percentage_value
(** @canonical Shopify_storefront.Pricing_percentage_value.t *)

type pricing_value
(** @canonical Shopify_storefront.Pricing_value.t *)

type product
(** @canonical Shopify_storefront.Product.t *)

type product_edge
(** @canonical Shopify_storefront.Product_edge.t *)

type product_option
(** @canonical Shopify_storefront.Product_option.t *)

type product_option_value
(** @canonical Shopify_storefront.Product_option_value.t *)

type product_option_value_swatch
(** @canonical Shopify_storefront.Product_option_value_swatch.t *)

type product_price_range
(** @canonical Shopify_storefront.Product_price_range.t *)

type product_variant
(** @canonical Shopify_storefront.Product_variant.t *)

type product_variant_component
(** @canonical Shopify_storefront.Product_variant_component.t *)

type product_variant_component_edge
(** @canonical Shopify_storefront.Product_variant_component_edge.t *)

type product_variant_edge
(** @canonical Shopify_storefront.Product_variant_edge.t *)

type purchasing_company
(** @canonical Shopify_storefront.Purchasing_company.t *)

type quantity_price_break
(** @canonical Shopify_storefront.Quantity_price_break.t *)

type quantity_price_break_edge
(** @canonical Shopify_storefront.Quantity_price_break_edge.t *)

type quantity_rule
(** @canonical Shopify_storefront.Quantity_rule.t *)

type seo
(** @canonical Shopify_storefront.Seo.t *)

type script_discount_application
(** @canonical Shopify_storefront.Script_discount_application.t *)

type search_query_suggestion
(** @canonical Shopify_storefront.Search_query_suggestion.t *)

type search_result_item
(** @canonical Shopify_storefront.Search_result_item.t *)

type search_result_item_edge
(** @canonical Shopify_storefront.Search_result_item_edge.t *)

type selected_option
(** @canonical Shopify_storefront.Selected_option.t *)

type selling_plan
(** @canonical Shopify_storefront.Selling_plan.t *)

type selling_plan_allocation
(** @canonical Shopify_storefront.Selling_plan_allocation.t *)

type selling_plan_allocation_edge
(** @canonical Shopify_storefront.Selling_plan_allocation_edge.t *)

type selling_plan_allocation_price_adjustment
(** @canonical Shopify_storefront.Selling_plan_allocation_price_adjustment.t *)

type selling_plan_billing_policy
(** @canonical Shopify_storefront.Selling_plan_billing_policy.t *)

type selling_plan_checkout_charge
(** @canonical Shopify_storefront.Selling_plan_checkout_charge.t *)

type selling_plan_checkout_charge_percentage_value
(** @canonical Shopify_storefront.Selling_plan_checkout_charge_percentage_value.t *)

type selling_plan_checkout_charge_value
(** @canonical Shopify_storefront.Selling_plan_checkout_charge_value.t *)

type selling_plan_delivery_policy
(** @canonical Shopify_storefront.Selling_plan_delivery_policy.t *)

type selling_plan_edge
(** @canonical Shopify_storefront.Selling_plan_edge.t *)

type selling_plan_fixed_amount_price_adjustment
(** @canonical Shopify_storefront.Selling_plan_fixed_amount_price_adjustment.t *)

type selling_plan_fixed_price_adjustment
(** @canonical Shopify_storefront.Selling_plan_fixed_price_adjustment.t *)

type selling_plan_group
(** @canonical Shopify_storefront.Selling_plan_group.t *)

type selling_plan_group_edge
(** @canonical Shopify_storefront.Selling_plan_group_edge.t *)

type selling_plan_group_option
(** @canonical Shopify_storefront.Selling_plan_group_option.t *)

type selling_plan_option
(** @canonical Shopify_storefront.Selling_plan_option.t *)

type selling_plan_percentage_price_adjustment
(** @canonical Shopify_storefront.Selling_plan_percentage_price_adjustment.t *)

type selling_plan_price_adjustment
(** @canonical Shopify_storefront.Selling_plan_price_adjustment.t *)

type selling_plan_price_adjustment_value
(** @canonical Shopify_storefront.Selling_plan_price_adjustment_value.t *)

type selling_plan_recurring_billing_policy
(** @canonical Shopify_storefront.Selling_plan_recurring_billing_policy.t *)

type selling_plan_recurring_delivery_policy
(** @canonical Shopify_storefront.Selling_plan_recurring_delivery_policy.t *)

type shop
(** @canonical Shopify_storefront.Shop.t *)

type shop_pay_installments_financing_plan
(** @canonical Shopify_storefront.Shop_pay_installments_financing_plan.t *)

type shop_pay_installments_financing_plan_term
(** @canonical Shopify_storefront.Shop_pay_installments_financing_plan_term.t *)

type shop_pay_installments_pricing
(** @canonical Shopify_storefront.Shop_pay_installments_pricing.t *)

type shop_pay_installments_product_variant_pricing
(** @canonical Shopify_storefront.Shop_pay_installments_product_variant_pricing.t *)

type shop_pay_payment_request
(** @canonical Shopify_storefront.Shop_pay_payment_request.t *)

type shop_pay_payment_request_contact_field
(** @canonical Shopify_storefront.Shop_pay_payment_request_contact_field.t *)

type shop_pay_payment_request_delivery_method
(** @canonical Shopify_storefront.Shop_pay_payment_request_delivery_method.t *)

type shop_pay_payment_request_discount
(** @canonical Shopify_storefront.Shop_pay_payment_request_discount.t *)

type shop_pay_payment_request_image
(** @canonical Shopify_storefront.Shop_pay_payment_request_image.t *)

type shop_pay_payment_request_line_item
(** @canonical Shopify_storefront.Shop_pay_payment_request_line_item.t *)

type shop_pay_payment_request_receipt
(** @canonical Shopify_storefront.Shop_pay_payment_request_receipt.t *)

type shop_pay_payment_request_session
(** @canonical Shopify_storefront.Shop_pay_payment_request_session.t *)

type shop_pay_payment_request_session_create_payload
(** @canonical Shopify_storefront.Shop_pay_payment_request_session_create_payload.t *)

type shop_pay_payment_request_session_submit_payload
(** @canonical Shopify_storefront.Shop_pay_payment_request_session_submit_payload.t *)

type shop_pay_payment_request_shipping_line
(** @canonical Shopify_storefront.Shop_pay_payment_request_shipping_line.t *)

type shop_pay_payment_request_shop_user
(** @canonical Shopify_storefront.Shop_pay_payment_request_shop_user.t *)

type shop_pay_payment_request_total_shipping_price
(** @canonical Shopify_storefront.Shop_pay_payment_request_total_shipping_price.t *)

type shop_policy
(** @canonical Shopify_storefront.Shop_policy.t *)

type shop_policy_with_default
(** @canonical Shopify_storefront.Shop_policy_with_default.t *)

type sitemap
(** @canonical Shopify_storefront.Sitemap.t *)

type sitemap_image
(** @canonical Shopify_storefront.Sitemap_image.t *)

type sitemap_resource
(** @canonical Shopify_storefront.Sitemap_resource.t *)

type sitemap_resource_interface
(** @canonical Shopify_storefront.Sitemap_resource_interface.t *)

type sitemap_resource_metaobject
(** @canonical Shopify_storefront.Sitemap_resource_metaobject.t *)

type social_login_provider
(** @canonical Shopify_storefront.Social_login_provider.t *)

type store_availability
(** @canonical Shopify_storefront.Store_availability.t *)

type store_availability_edge
(** @canonical Shopify_storefront.Store_availability_edge.t *)

type string_connection
(** @canonical Shopify_storefront.String_connection.t *)

type string_edge
(** @canonical Shopify_storefront.String_edge.t *)

type submission_error
(** @canonical Shopify_storefront.Submission_error.t *)

type submit_already_accepted
(** @canonical Shopify_storefront.Submit_already_accepted.t *)

type submit_failed
(** @canonical Shopify_storefront.Submit_failed.t *)

type submit_success
(** @canonical Shopify_storefront.Submit_success.t *)

type submit_throttled
(** @canonical Shopify_storefront.Submit_throttled.t *)

type swatch
(** @canonical Shopify_storefront.Swatch.t *)

type taxonomy_category
(** @canonical Shopify_storefront.Taxonomy_category.t *)

type trackable
(** @canonical Shopify_storefront.Trackable.t *)

type translation
(** @canonical Shopify_storefront.Translation.t *)

type unit_price_measurement
(** @canonical Shopify_storefront.Unit_price_measurement.t *)

type url_redirect
(** @canonical Shopify_storefront.Url_redirect.t *)

type url_redirect_edge
(** @canonical Shopify_storefront.Url_redirect_edge.t *)

type user_error
(** @canonical Shopify_storefront.User_error.t *)

type user_errors_shop_pay_payment_request_session_user_errors
(** @canonical Shopify_storefront.User_errors_shop_pay_payment_request_session_user_errors.t *)

type video
(** @canonical Shopify_storefront.Video.t *)

type video_source
(** @canonical Shopify_storefront.Video_source.t *)

(* Connections. *)

type article_connection =
  (article, [ `ArticleConnection ]) Graphql_select.connection
(** @canonical Shopify_storefront.Article_connection.t *)

type base_cart_line_connection =
  (base_cart_line, [ `BaseCartLineConnection ]) Graphql_select.connection
(** @canonical Shopify_storefront.Base_cart_line_connection.t *)

type blog_connection = (blog, [ `BlogConnection ]) Graphql_select.connection
(** @canonical Shopify_storefront.Blog_connection.t *)

type cart_delivery_group_connection =
  ( cart_delivery_group,
    [ `CartDeliveryGroupConnection ] )
  Graphql_select.connection
(** @canonical Shopify_storefront.Cart_delivery_group_connection.t *)

type collection_connection =
  (collection, [ `CollectionConnection ]) Graphql_select.connection
(** @canonical Shopify_storefront.Collection_connection.t *)

type comment_connection =
  (comment, [ `CommentConnection ]) Graphql_select.connection
(** @canonical Shopify_storefront.Comment_connection.t *)

type discount_application_connection =
  ( discount_application,
    [ `DiscountApplicationConnection ] )
  Graphql_select.connection
(** @canonical Shopify_storefront.Discount_application_connection.t *)

type fulfillment_line_item_connection =
  ( fulfillment_line_item,
    [ `FulfillmentLineItemConnection ] )
  Graphql_select.connection
(** @canonical Shopify_storefront.Fulfillment_line_item_connection.t *)

type image_connection = (image, [ `ImageConnection ]) Graphql_select.connection
(** @canonical Shopify_storefront.Image_connection.t *)

type location_connection =
  (location, [ `LocationConnection ]) Graphql_select.connection
(** @canonical Shopify_storefront.Location_connection.t *)

type mailing_address_connection =
  (mailing_address, [ `MailingAddressConnection ]) Graphql_select.connection
(** @canonical Shopify_storefront.Mailing_address_connection.t *)

type media_connection = (media, [ `MediaConnection ]) Graphql_select.connection
(** @canonical Shopify_storefront.Media_connection.t *)

type metafield_reference_connection =
  ( metafield_reference,
    [ `MetafieldReferenceConnection ] )
  Graphql_select.connection
(** @canonical Shopify_storefront.Metafield_reference_connection.t *)

type metaobject_connection =
  (metaobject, [ `MetaobjectConnection ]) Graphql_select.connection
(** @canonical Shopify_storefront.Metaobject_connection.t *)

type order_connection = (order, [ `OrderConnection ]) Graphql_select.connection
(** @canonical Shopify_storefront.Order_connection.t *)

type order_line_item_connection =
  (order_line_item, [ `OrderLineItemConnection ]) Graphql_select.connection
(** @canonical Shopify_storefront.Order_line_item_connection.t *)

type page_connection = (page, [ `PageConnection ]) Graphql_select.connection
(** @canonical Shopify_storefront.Page_connection.t *)

type product_connection =
  (product, [ `ProductConnection ]) Graphql_select.connection
(** @canonical Shopify_storefront.Product_connection.t *)

type product_variant_component_connection =
  ( product_variant_component,
    [ `ProductVariantComponentConnection ] )
  Graphql_select.connection
(** @canonical Shopify_storefront.Product_variant_component_connection.t *)

type product_variant_connection =
  (product_variant, [ `ProductVariantConnection ]) Graphql_select.connection
(** @canonical Shopify_storefront.Product_variant_connection.t *)

type quantity_price_break_connection =
  ( quantity_price_break,
    [ `QuantityPriceBreakConnection ] )
  Graphql_select.connection
(** @canonical Shopify_storefront.Quantity_price_break_connection.t *)

type search_result_item_connection =
  ( search_result_item,
    [ `SearchResultItemConnection ] )
  Graphql_select.connection
(** @canonical Shopify_storefront.Search_result_item_connection.t *)

type selling_plan_allocation_connection =
  ( selling_plan_allocation,
    [ `SellingPlanAllocationConnection ] )
  Graphql_select.connection
(** @canonical Shopify_storefront.Selling_plan_allocation_connection.t *)

type selling_plan_connection =
  (selling_plan, [ `SellingPlanConnection ]) Graphql_select.connection
(** @canonical Shopify_storefront.Selling_plan_connection.t *)

type selling_plan_group_connection =
  ( selling_plan_group,
    [ `SellingPlanGroupConnection ] )
  Graphql_select.connection
(** @canonical Shopify_storefront.Selling_plan_group_connection.t *)

type store_availability_connection =
  ( store_availability,
    [ `StoreAvailabilityConnection ] )
  Graphql_select.connection
(** @canonical Shopify_storefront.Store_availability_connection.t *)

type url_redirect_connection =
  (url_redirect, [ `UrlRedirectConnection ]) Graphql_select.connection
(** @canonical Shopify_storefront.Url_redirect_connection.t *)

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
(** @canonical Shopify_storefront.Article_sort_keys.t *)

type blog_sort_keys =
  [ `HANDLE | `TITLE | `ID | `RELEVANCE | `Unknown of string ]
(** @canonical Shopify_storefront.Blog_sort_keys.t *)

type card_brand =
  [ `VISA
  | `MASTERCARD
  | `DISCOVER
  | `AMERICAN_EXPRESS
  | `DINERS_CLUB
  | `JCB
  | `Unknown of string ]
(** @canonical Shopify_storefront.Card_brand.t *)

type cart_card_source = [ `SAVED_CREDIT_CARD | `Unknown of string ]
(** @canonical Shopify_storefront.Cart_card_source.t *)

type cart_delivery_group_type =
  [ `SUBSCRIPTION | `ONE_TIME_PURCHASE | `Unknown of string ]
(** @canonical Shopify_storefront.Cart_delivery_group_type.t *)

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
(** @canonical Shopify_storefront.Cart_error_code.t *)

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
(** @canonical Shopify_storefront.Cart_warning_code.t *)

type collection_sort_keys =
  [ `TITLE | `UPDATED_AT | `ID | `CREATED_AT | `RELEVANCE | `Unknown of string ]
(** @canonical Shopify_storefront.Collection_sort_keys.t *)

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
(** @canonical Shopify_storefront.Completion_error_code.t *)

type count_precision = [ `EXACT | `AT_LEAST | `Unknown of string ]
(** @canonical Shopify_storefront.Count_precision.t *)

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
(** @canonical Shopify_storefront.Country_code.t *)

type crop_region =
  [ `CENTER | `TOP | `BOTTOM | `LEFT | `RIGHT | `Unknown of string ]
(** @canonical Shopify_storefront.Crop_region.t *)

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
(** @canonical Shopify_storefront.Currency_code.t *)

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
(** @canonical Shopify_storefront.Customer_error_code.t *)

type delivery_address_validation_strategy =
  [ `COUNTRY_CODE_ONLY | `STRICT | `Unknown of string ]
(** @canonical Shopify_storefront.Delivery_address_validation_strategy.t *)

type delivery_method_type =
  [ `SHIPPING
  | `PICK_UP
  | `RETAIL
  | `LOCAL
  | `PICKUP_POINT
  | `NONE
  | `Unknown of string ]
(** @canonical Shopify_storefront.Delivery_method_type.t *)

type digital_wallet =
  [ `APPLE_PAY | `ANDROID_PAY | `GOOGLE_PAY | `SHOPIFY_PAY | `Unknown of string ]
(** @canonical Shopify_storefront.Digital_wallet.t *)

type discount_application_allocation_method =
  [ `ACROSS | `EACH | `ONE | `Unknown of string ]
(** @canonical Shopify_storefront.Discount_application_allocation_method.t *)

type discount_application_target_selection =
  [ `ALL | `ENTITLED | `EXPLICIT | `Unknown of string ]
(** @canonical Shopify_storefront.Discount_application_target_selection.t *)

type discount_application_target_type =
  [ `LINE_ITEM | `SHIPPING_LINE | `Unknown of string ]
(** @canonical Shopify_storefront.Discount_application_target_type.t *)

type filter_presentation = [ `IMAGE | `SWATCH | `TEXT | `Unknown of string ]
(** @canonical Shopify_storefront.Filter_presentation.t *)

type filter_type = [ `LIST | `PRICE_RANGE | `BOOLEAN | `Unknown of string ]
(** @canonical Shopify_storefront.Filter_type.t *)

type image_content_type = [ `PNG | `JPG | `WEBP | `Unknown of string ]
(** @canonical Shopify_storefront.Image_content_type.t *)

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
(** @canonical Shopify_storefront.Language_code.t *)

type location_sort_keys =
  [ `ID | `NAME | `CITY | `DISTANCE | `CREATED_AT | `Unknown of string ]
(** @canonical Shopify_storefront.Location_sort_keys.t *)

type media_content_type =
  [ `EXTERNAL_VIDEO | `IMAGE | `MODEL_3D | `VIDEO | `Unknown of string ]
(** @canonical Shopify_storefront.Media_content_type.t *)

type media_host = [ `YOUTUBE | `VIMEO | `Unknown of string ]
(** @canonical Shopify_storefront.Media_host.t *)

type media_presentation_format = [ `MODEL_VIEWER | `IMAGE | `Unknown of string ]
(** @canonical Shopify_storefront.Media_presentation_format.t *)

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
(** @canonical Shopify_storefront.Menu_item_type.t *)

type metafield_delete_error_code =
  [ `INVALID_OWNER
  | `METAFIELD_DOES_NOT_EXIST
  | `APP_NOT_AUTHORIZED
  | `Unknown of string ]
(** @canonical Shopify_storefront.Metafield_delete_error_code.t *)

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
(** @canonical Shopify_storefront.Metafields_set_user_error_code.t *)

type order_cancel_reason =
  [ `CUSTOMER
  | `DECLINED
  | `FRAUD
  | `INVENTORY
  | `STAFF
  | `OTHER
  | `Unknown of string ]
(** @canonical Shopify_storefront.Order_cancel_reason.t *)

type order_financial_status =
  [ `PENDING
  | `AUTHORIZED
  | `PARTIALLY_PAID
  | `PARTIALLY_REFUNDED
  | `VOIDED
  | `PAID
  | `REFUNDED
  | `Unknown of string ]
(** @canonical Shopify_storefront.Order_financial_status.t *)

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
(** @canonical Shopify_storefront.Order_fulfillment_status.t *)

type order_sort_keys =
  [ `PROCESSED_AT
  | `TOTAL_PRICE
  | `ID
  | `CREATED_AT
  | `RELEVANCE
  | `Unknown of string ]
(** @canonical Shopify_storefront.Order_sort_keys.t *)

type page_sort_keys =
  [ `TITLE | `UPDATED_AT | `ID | `CREATED_AT | `RELEVANCE | `Unknown of string ]
(** @canonical Shopify_storefront.Page_sort_keys.t *)

type predictive_search_limit_scope = [ `ALL | `EACH | `Unknown of string ]
(** @canonical Shopify_storefront.Predictive_search_limit_scope.t *)

type predictive_search_type =
  [ `COLLECTION | `PRODUCT | `PAGE | `ARTICLE | `QUERY | `Unknown of string ]
(** @canonical Shopify_storefront.Predictive_search_type.t *)

type preference_delivery_method_type =
  [ `SHIPPING | `PICK_UP | `PICKUP_POINT | `Unknown of string ]
(** @canonical Shopify_storefront.Preference_delivery_method_type.t *)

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
(** @canonical Shopify_storefront.Product_collection_sort_keys.t *)

type product_image_sort_keys =
  [ `CREATED_AT | `POSITION | `ID | `RELEVANCE | `Unknown of string ]
(** @canonical Shopify_storefront.Product_image_sort_keys.t *)

type product_media_sort_keys =
  [ `POSITION | `ID | `CREATED_AT | `RELEVANCE | `Unknown of string ]
(** @canonical Shopify_storefront.Product_media_sort_keys.t *)

type product_recommendation_intent =
  [ `RELATED | `COMPLEMENTARY | `Unknown of string ]
(** @canonical Shopify_storefront.Product_recommendation_intent.t *)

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
(** @canonical Shopify_storefront.Product_sort_keys.t *)

type product_variant_sort_keys =
  [ `TITLE
  | `SKU
  | `POSITION
  | `ID
  | `RELEVANCE
  | `CREATED_AT
  | `Unknown of string ]
(** @canonical Shopify_storefront.Product_variant_sort_keys.t *)

type search_prefix_query_type = [ `LAST | `NONE | `Unknown of string ]
(** @canonical Shopify_storefront.Search_prefix_query_type.t *)

type search_sort_keys = [ `PRICE | `RELEVANCE | `Unknown of string ]
(** @canonical Shopify_storefront.Search_sort_keys.t *)

type search_type = [ `PRODUCT | `PAGE | `ARTICLE | `Unknown of string ]
(** @canonical Shopify_storefront.Search_type.t *)

type search_unavailable_products_type =
  [ `SHOW | `HIDE | `LAST | `Unknown of string ]
(** @canonical Shopify_storefront.Search_unavailable_products_type.t *)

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
(** @canonical Shopify_storefront.Searchable_field.t *)

type selling_plan_checkout_charge_type =
  [ `PERCENTAGE | `PRICE | `Unknown of string ]
(** @canonical Shopify_storefront.Selling_plan_checkout_charge_type.t *)

type selling_plan_interval =
  [ `DAY | `MONTH | `WEEK | `YEAR | `Unknown of string ]
(** @canonical Shopify_storefront.Selling_plan_interval.t *)

type shop_pay_installments_financing_plan_frequency =
  [ `WEEKLY | `MONTHLY | `Unknown of string ]
(** @canonical Shopify_storefront.Shop_pay_installments_financing_plan_frequency.t *)

type shop_pay_installments_loan =
  [ `INTEREST | `SPLIT_PAY | `ZERO_PERCENT | `Unknown of string ]
(** @canonical Shopify_storefront.Shop_pay_installments_loan.t *)

type shop_pay_payment_request_delivery_method_type =
  [ `SHIPPING | `PICKUP | `Unknown of string ]
(** @canonical Shopify_storefront.Shop_pay_payment_request_delivery_method_type.t *)

type sitemap_type =
  [ `PRODUCT
  | `COLLECTION
  | `PAGE
  | `METAOBJECT
  | `BLOG
  | `ARTICLE
  | `Unknown of string ]
(** @canonical Shopify_storefront.Sitemap_type.t *)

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
(** @canonical Shopify_storefront.Submission_error_code.t *)

type unit_price_measurement_measured_type =
  [ `VOLUME
  | `WEIGHT
  | `LENGTH
  | `AREA
  | `COUNT
  | `UNKNOWN
  | `Unknown of string ]
(** @canonical Shopify_storefront.Unit_price_measurement_measured_type.t *)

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
(** @canonical Shopify_storefront.Unit_price_measurement_measured_unit.t *)

type unit_system = [ `IMPERIAL_SYSTEM | `METRIC_SYSTEM | `Unknown of string ]
(** @canonical Shopify_storefront.Unit_system.t *)

type user_errors_shop_pay_payment_request_session_user_errors_code =
  [ `PAYMENT_REQUEST_INVALID_INPUT
  | `PAYMENT_REQUEST_NOT_FOUND
  | `IDEMPOTENCY_KEY_ALREADY_USED
  | `Unknown of string ]
(** @canonical Shopify_storefront.User_errors_shop_pay_payment_request_session_user_errors_code.t *)

type weight_unit =
  [ `KILOGRAMS | `GRAMS | `POUNDS | `OUNCES | `Unknown of string ]
(** @canonical Shopify_storefront.Weight_unit.t *)

(* Custom scalars. *)

(** @canonical Shopify_storefront.Color.t *)
type color = Color of string [@@unboxed]

(** @canonical Shopify_storefront.Decimal.t *)
type decimal = Decimal of string [@@unboxed]

(** @canonical Shopify_storefront.Html.t *)
type html = Html of string [@@unboxed]

(** @canonical Shopify_storefront.Iso8601_date_time.t *)
type iso8601_date_time = Iso8601_date_time of string [@@unboxed]

(** @canonical Shopify_storefront.Url.t *)
type url = Url of string [@@unboxed]

(** @canonical Shopify_storefront.Unsigned_int64.t *)
type unsigned_int64 = Unsigned_int64 of string [@@unboxed]

(* Input objects. *)

type apple_pay_wallet_content_input =
  [ `ApplePayWalletContentInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Apple_pay_wallet_content_input.t *)

type apple_pay_wallet_header_input =
  [ `ApplePayWalletHeaderInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Apple_pay_wallet_header_input.t *)

type attribute_input = [ `AttributeInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Attribute_input.t *)

type buyer_input = [ `BuyerInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Buyer_input.t *)

type cart_address_input = [ `CartAddressInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_address_input.t *)

type cart_buyer_identity_input =
  [ `CartBuyerIdentityInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_buyer_identity_input.t *)

type cart_delivery_address_input =
  [ `CartDeliveryAddressInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_delivery_address_input.t *)

type cart_delivery_coordinates_preference_input =
  [ `CartDeliveryCoordinatesPreferenceInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_delivery_coordinates_preference_input.t *)

type cart_delivery_input = [ `CartDeliveryInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_delivery_input.t *)

type cart_delivery_preference_input =
  [ `CartDeliveryPreferenceInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_delivery_preference_input.t *)

type cart_direct_payment_method_input =
  [ `CartDirectPaymentMethodInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_direct_payment_method_input.t *)

type cart_free_payment_method_input =
  [ `CartFreePaymentMethodInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_free_payment_method_input.t *)

type cart_input = [ `CartInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_input.t *)

type cart_input_metafield_input =
  [ `CartInputMetafieldInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_input_metafield_input.t *)

type cart_line_input = [ `CartLineInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_line_input.t *)

type cart_line_parent_input = [ `CartLineParentInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_line_parent_input.t *)

type cart_line_update_input = [ `CartLineUpdateInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_line_update_input.t *)

type cart_metafield_delete_input =
  [ `CartMetafieldDeleteInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_metafield_delete_input.t *)

type cart_metafields_set_input =
  [ `CartMetafieldsSetInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_metafields_set_input.t *)

type cart_payment_input = [ `CartPaymentInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_payment_input.t *)

type cart_preferences_input = [ `CartPreferencesInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_preferences_input.t *)

type cart_selectable_address_input =
  [ `CartSelectableAddressInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_selectable_address_input.t *)

type cart_selectable_address_update_input =
  [ `CartSelectableAddressUpdateInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_selectable_address_update_input.t *)

type cart_selected_delivery_option_input =
  [ `CartSelectedDeliveryOptionInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_selected_delivery_option_input.t *)

type cart_wallet_payment_method_input =
  [ `CartWalletPaymentMethodInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Cart_wallet_payment_method_input.t *)

type category_filter = [ `CategoryFilter ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Category_filter.t *)

type customer_access_token_create_input =
  [ `CustomerAccessTokenCreateInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Customer_access_token_create_input.t *)

type customer_activate_input = [ `CustomerActivateInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Customer_activate_input.t *)

type customer_create_input = [ `CustomerCreateInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Customer_create_input.t *)

type customer_reset_input = [ `CustomerResetInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Customer_reset_input.t *)

type customer_update_input = [ `CustomerUpdateInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Customer_update_input.t *)

type delivery_address_input = [ `DeliveryAddressInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Delivery_address_input.t *)

type geo_coordinate_input = [ `GeoCoordinateInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Geo_coordinate_input.t *)

type has_metafields_identifier =
  [ `HasMetafieldsIdentifier ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Has_metafields_identifier.t *)

type image_transform_input = [ `ImageTransformInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Image_transform_input.t *)

type mailing_address_input = [ `MailingAddressInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Mailing_address_input.t *)

type metafield_filter = [ `MetafieldFilter ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Metafield_filter.t *)

type metaobject_handle_input = [ `MetaobjectHandleInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Metaobject_handle_input.t *)

type money_input = [ `MoneyInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Money_input.t *)

type price_range_filter = [ `PriceRangeFilter ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Price_range_filter.t *)

type product_filter = [ `ProductFilter ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Product_filter.t *)

type selected_option_input = [ `SelectedOptionInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Selected_option_input.t *)

type shop_pay_payment_request_delivery_method_input =
  [ `ShopPayPaymentRequestDeliveryMethodInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Shop_pay_payment_request_delivery_method_input.t *)

type shop_pay_payment_request_discount_input =
  [ `ShopPayPaymentRequestDiscountInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Shop_pay_payment_request_discount_input.t *)

type shop_pay_payment_request_image_input =
  [ `ShopPayPaymentRequestImageInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Shop_pay_payment_request_image_input.t *)

type shop_pay_payment_request_input =
  [ `ShopPayPaymentRequestInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Shop_pay_payment_request_input.t *)

type shop_pay_payment_request_line_item_input =
  [ `ShopPayPaymentRequestLineItemInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Shop_pay_payment_request_line_item_input.t *)

type shop_pay_payment_request_shipping_line_input =
  [ `ShopPayPaymentRequestShippingLineInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Shop_pay_payment_request_shipping_line_input.t *)

type shop_pay_payment_request_total_shipping_price_input =
  [ `ShopPayPaymentRequestTotalShippingPriceInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Shop_pay_payment_request_total_shipping_price_input.t *)

type shop_pay_wallet_content_input =
  [ `ShopPayWalletContentInput ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Shop_pay_wallet_content_input.t *)

type taxonomy_metafield_filter =
  [ `TaxonomyMetafieldFilter ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Taxonomy_metafield_filter.t *)

type variant_option_filter = [ `VariantOptionFilter ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Variant_option_filter.t *)

type visitor_consent = [ `VisitorConsent ] Graphql_select.Input.t
(** @canonical Shopify_storefront.Visitor_consent.t *)
