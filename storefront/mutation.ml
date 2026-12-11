(** The root of mutations, [Mutation].

The schema’s entry-point for mutations. This acts as the public, top-level API from which all mutation queries must start. *)

open Graphql_select
include Graphql_select.Mutation

(** Updates the attributes on a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]}. Attributes are custom key-value pairs that store additional information, such as gift messages, special instructions, or order notes.

{ul
 {- [attributes]: An array of key-value pairs that contains additional information about the cart.

The input must not contain more than [250] values.}
 {- [cart_id]: The ID of the cart.}} *)
let cart_attributes_update ~(attributes : Types.attribute_input list) ~cart_id
    (sel : ('a, Types.cart_attributes_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartAttributesUpdate" "CartAttributesUpdatePayload" Field.named
    ~args:
      [
        Field.arg "attributes" "[AttributeInput!]!" (Jsont.list Input.jsont)
          attributes;
        Field.arg "cartId" "ID!" Id.jsont cart_id;
      ]
    sel

(** Updates the billing address on the cart.

{ul
 {- [cart_id]: The ID of the cart.}
 {- [billing_address]: The customer's billing address.}} *)
let cart_billing_address_update ~cart_id ?billing_address
    (sel : ('a, Types.cart_billing_address_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartBillingAddressUpdate" "CartBillingAddressUpdatePayload"
    Field.named
    ~args:
      [
        Field.arg "cartId" "ID!" Id.jsont cart_id;
        Field.opt "billingAddress" "MailingAddressInput" Input.jsont
          (billing_address : Types.mailing_address_input option);
      ]
    sel

(** Updates the buyer identity on a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]}, including contact information, location, and checkout preferences. The buyer's country determines {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/markets/international-pricing} international pricing} and should match their shipping address.

Use this mutation to associate a logged-in customer via access token, set a B2B company location, or configure checkout preferences like delivery method. Preferences prefill checkout fields but don't sync back to the cart if overwritten at checkout.

{ul
 {- [cart_id]: The ID of the cart.}
 {- [buyer_identity]: The customer associated with the cart. Used to determine {{:https://shopify.dev/custom-storefronts/internationalization/international-pricing} international pricing}. Buyer identity should match the customer's shipping address.}} *)
let cart_buyer_identity_update ~cart_id
    ~(buyer_identity : Types.cart_buyer_identity_input)
    (sel : ('a, Types.cart_buyer_identity_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartBuyerIdentityUpdate" "CartBuyerIdentityUpdatePayload"
    Field.named
    ~args:
      [
        Field.arg "cartId" "ID!" Id.jsont cart_id;
        Field.arg "buyerIdentity" "CartBuyerIdentityInput!" Input.jsont
          buyer_identity;
      ]
    sel

(** Creates a clone of the specified cart with all personally identifiable information removed.

{ul
 {- [cart_id]: The ID of the cart to clone.}} *)
let cart_clone ~cart_id (sel : ('a, Types.cart_clone_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartClone" "CartClonePayload" Field.named
    ~args:[ Field.arg "cartId" "ID!" Id.jsont cart_id ]
    sel

(** Creates a new {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]} for a buyer session. You can optionally initialize the cart with merchandise lines, discount codes, gift card codes, buyer identity for international pricing, and custom attributes.

The returned cart includes a [checkoutUrl] that directs the buyer to complete their purchase.

{ul
 {- [input]: The fields used to create a cart.}} *)
let cart_create ?input (sel : ('a, Types.cart_create_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartCreate" "CartCreatePayload" Field.named
    ~args:
      [
        Field.opt "input" "CartInput" Input.jsont
          (input : Types.cart_input option);
      ]
    sel

(** Adds delivery addresses to a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]}. A cart can have up to 20 delivery addresses. One address can be marked as selected for checkout, and addresses can optionally be marked as one-time use so they aren't saved to the customer's account.

{ul
 {- [cart_id]: The ID of the cart.}
 {- [addresses]: A list of delivery addresses to add to the cart.

The input must not contain more than [250] values.}} *)
let cart_delivery_addresses_add ~cart_id
    ~(addresses : Types.cart_selectable_address_input list)
    (sel : ('a, Types.cart_delivery_addresses_add_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartDeliveryAddressesAdd" "CartDeliveryAddressesAddPayload"
    Field.named
    ~args:
      [
        Field.arg "cartId" "ID!" Id.jsont cart_id;
        Field.arg "addresses" "[CartSelectableAddressInput!]!"
          (Jsont.list Input.jsont) addresses;
      ]
    sel

(** Removes delivery addresses from a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]} by their IDs, allowing batch removal in a single request.

{ul
 {- [cart_id]: The ID of the cart.}
 {- [address_ids]: A list of delivery addresses by handle to remove from the cart.

The input must not contain more than [250] values.}} *)
let cart_delivery_addresses_remove ~cart_id ~address_ids
    (sel : ('a, Types.cart_delivery_addresses_remove_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartDeliveryAddressesRemove" "CartDeliveryAddressesRemovePayload"
    Field.named
    ~args:
      [
        Field.arg "cartId" "ID!" Id.jsont cart_id;
        Field.arg "addressIds" "[ID!]!" (Jsont.list Id.jsont) address_ids;
      ]
    sel

(** Replaces all delivery addresses on a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]} with a new set of addresses in a single operation. Unlike {{:https://shopify.dev/docs/api/storefront/current/mutations/cartDeliveryAddressesUpdate} [cartDeliveryAddressesUpdate]}, which modifies existing addresses, this mutation removes all current addresses and sets the provided list as the new delivery addresses.

One address can be marked as selected, and each address can be flagged for one-time use or configured with a specific validation strategy.

{ul
 {- [cart_id]: The ID of the cart.}
 {- [addresses]: A list of delivery addresses to replace on the cart.

The input must not contain more than [250] values.}} *)
let cart_delivery_addresses_replace ~cart_id
    ~(addresses : Types.cart_selectable_address_input list)
    (sel : ('a, Types.cart_delivery_addresses_replace_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartDeliveryAddressesReplace" "CartDeliveryAddressesReplacePayload"
    Field.named
    ~args:
      [
        Field.arg "cartId" "ID!" Id.jsont cart_id;
        Field.arg "addresses" "[CartSelectableAddressInput!]!"
          (Jsont.list Input.jsont) addresses;
      ]
    sel

(** Updates one or more delivery addresses on a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]}. Each address can be modified to change its details, set it as the pre-selected address for checkout, or mark it for one-time use so it isn't saved to the customer's account.

{ul
 {- [cart_id]: The ID of the cart.}
 {- [addresses]: The delivery addresses to update.

The input must not contain more than [250] values.}} *)
let cart_delivery_addresses_update ~cart_id
    ~(addresses : Types.cart_selectable_address_update_input list)
    (sel : ('a, Types.cart_delivery_addresses_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartDeliveryAddressesUpdate" "CartDeliveryAddressesUpdatePayload"
    Field.named
    ~args:
      [
        Field.arg "cartId" "ID!" Id.jsont cart_id;
        Field.arg "addresses" "[CartSelectableAddressUpdateInput!]!"
          (Jsont.list Input.jsont) addresses;
      ]
    sel

(** Updates the discount codes applied to a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]}. This mutation replaces all existing discount codes with the provided list, so pass an empty array to remove all codes. Discount codes are case-insensitive.

After updating, check each {{:https://shopify.dev/docs/api/storefront/current/objects/CartDiscountCode} [CartDiscountCode]} in the cart's {{:https://shopify.dev/docs/api/storefront/current/objects/Cart#field-Cart.fields.discountCodes} [discountCodes]} field to see whether the code is applicable to the cart's current contents.

{ul
 {- [cart_id]: The ID of the cart.}
 {- [discount_codes]: The case-insensitive discount codes that the customer added at checkout.

The input must not contain more than [250] values.}} *)
let cart_discount_codes_update ~cart_id ~discount_codes
    (sel : ('a, Types.cart_discount_codes_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartDiscountCodesUpdate" "CartDiscountCodesUpdatePayload"
    Field.named
    ~args:
      [
        Field.arg "cartId" "ID!" Id.jsont cart_id;
        Field.arg "discountCodes" "[String!]!" (Jsont.list Jsont.string)
          discount_codes;
      ]
    sel

(** Adds gift card codes to a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]} without replacing any codes already applied. Gift card codes are case-insensitive.

To replace all gift card codes instead of adding to them, use {{:https://shopify.dev/docs/api/storefront/current/mutations/cartGiftCardCodesUpdate} [cartGiftCardCodesUpdate]}.

{ul
 {- [cart_id]: The ID of the cart.}
 {- [gift_card_codes]: The case-insensitive gift card codes to add.

The input must not contain more than [250] values.}} *)
let cart_gift_card_codes_add ~cart_id ~gift_card_codes
    (sel : ('a, Types.cart_gift_card_codes_add_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartGiftCardCodesAdd" "CartGiftCardCodesAddPayload" Field.named
    ~args:
      [
        Field.arg "cartId" "ID!" Id.jsont cart_id;
        Field.arg "giftCardCodes" "[String!]!" (Jsont.list Jsont.string)
          gift_card_codes;
      ]
    sel

(** Removes gift cards from a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]} using their IDs. You can retrieve the IDs of applied gift cards from the cart's {{:https://shopify.dev/docs/api/storefront/current/objects/Cart#field-Cart.fields.appliedGiftCards} [appliedGiftCards]} field.

{ul
 {- [cart_id]: The ID of the cart.}
 {- [applied_gift_card_ids]: The gift cards to remove.

The input must not contain more than [250] values.}} *)
let cart_gift_card_codes_remove ~cart_id ~applied_gift_card_ids
    (sel : ('a, Types.cart_gift_card_codes_remove_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartGiftCardCodesRemove" "CartGiftCardCodesRemovePayload"
    Field.named
    ~args:
      [
        Field.arg "cartId" "ID!" Id.jsont cart_id;
        Field.arg "appliedGiftCardIds" "[ID!]!" (Jsont.list Id.jsont)
          applied_gift_card_ids;
      ]
    sel

(** Updates the gift card codes applied to the cart. Unlike {{:https://shopify.dev/docs/api/storefront/current/mutations/cartGiftCardCodesAdd} [cartGiftCardCodesAdd]}, which adds codes without replacing existing ones, this mutation sets the gift card codes for the cart. Gift card codes are case-insensitive.

{ul
 {- [cart_id]: The ID of the cart.}
 {- [gift_card_codes]: The case-insensitive gift card codes.

The input must not contain more than [250] values.}} *)
let cart_gift_card_codes_update ~cart_id ~gift_card_codes
    (sel : ('a, Types.cart_gift_card_codes_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartGiftCardCodesUpdate" "CartGiftCardCodesUpdatePayload"
    Field.named
    ~args:
      [
        Field.arg "cartId" "ID!" Id.jsont cart_id;
        Field.arg "giftCardCodes" "[String!]!" (Jsont.list Jsont.string)
          gift_card_codes;
      ]
    sel

(** Adds one or more merchandise lines to an existing {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]}. Each line specifies the {{:https://shopify.dev/docs/api/storefront/current/objects/ProductVariant} product variant} to purchase. Quantity defaults to [1] if not provided.

You can add up to 250 lines in a single request. Use {{:https://shopify.dev/docs/api/storefront/current/input-objects/CartLineInput} [CartLineInput]} to configure each line's merchandise, quantity, selling plan, custom attributes, and any parent relationships for nested line items such as warranties or add-ons.

{ul
 {- [cart_id]: The ID of the cart.}
 {- [lines]: A list of merchandise lines to add to the cart.

The input must not contain more than [250] values.}} *)
let cart_lines_add ~cart_id ~(lines : Types.cart_line_input list)
    (sel : ('a, Types.cart_lines_add_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartLinesAdd" "CartLinesAddPayload" Field.named
    ~args:
      [
        Field.arg "cartId" "ID!" Id.jsont cart_id;
        Field.arg "lines" "[CartLineInput!]!" (Jsont.list Input.jsont) lines;
      ]
    sel

(** Removes one or more merchandise lines from a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]}. Accepts up to 250 line IDs per request. Returns the updated cart along with any errors or warnings.

{ul
 {- [cart_id]: The ID of the cart.}
 {- [line_ids]: The merchandise line IDs to remove. Mutually exclusive with [viewKeys].

The input must not contain more than [250] values.}
 {- [view_keys]: The merchandise line [view_key] values to remove, as exposed in Liquid via the cart line [view_key] filter. Mutually exclusive with [lineIds].

The input must not contain more than [250] values.}} *)
let cart_lines_remove ~cart_id ?line_ids ?view_keys
    (sel : ('a, Types.cart_lines_remove_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartLinesRemove" "CartLinesRemovePayload" Field.named
    ~args:
      [
        Field.arg "cartId" "ID!" Id.jsont cart_id;
        Field.opt "lineIds" "[ID!]" (Jsont.list Id.jsont) line_ids;
        Field.opt "viewKeys" "[String!]" (Jsont.list Jsont.string) view_keys;
      ]
    sel

(** Updates one or more merchandise lines on a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]}. You can modify the quantity, swap the merchandise, change custom attributes, or update the selling plan for each line. You can update a maximum of 250 lines per request.

Omitting the {{:https://shopify.dev/docs/api/storefront/current/mutations/cartLinesUpdate#arguments-lines.fields.attributes} [attributes]} field or setting it to null preserves existing line attributes. Pass an empty array to clear all attributes from a line.

{ul
 {- [cart_id]: The ID of the cart.}
 {- [lines]: The merchandise lines to update.

The input must not contain more than [250] values.}} *)
let cart_lines_update ~cart_id ~(lines : Types.cart_line_update_input list)
    (sel : ('a, Types.cart_lines_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartLinesUpdate" "CartLinesUpdatePayload" Field.named
    ~args:
      [
        Field.arg "cartId" "ID!" Id.jsont cart_id;
        Field.arg "lines" "[CartLineUpdateInput!]!" (Jsont.list Input.jsont)
          lines;
      ]
    sel

(** Deletes a cart metafield.

Note: This mutation won't trigger {{:https://shopify.dev/docs/api/functions} Shopify Functions}. The changes won't be available to Shopify Functions until the buyer goes to checkout or performs another cart interaction that triggers the functions.

{ul
 {- [input]: The input fields used to delete a cart metafield.}} *)
let cart_metafield_delete ~(input : Types.cart_metafield_delete_input)
    (sel : ('a, Types.cart_metafield_delete_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartMetafieldDelete" "CartMetafieldDeletePayload" Field.named
    ~args:[ Field.arg "input" "CartMetafieldDeleteInput!" Input.jsont input ]
    sel

(** Sets {{:https://shopify.dev/docs/api/storefront/current/objects/Metafield} [Metafield]} values on a cart, creating new metafields or updating existing ones. Accepts up to 25 metafields per request.

Cart metafields can automatically copy to order metafields when an order is created, if there's a matching order metafield definition with the {{:https://shopify.dev/docs/apps/build/metafields/use-metafield-capabilities#cart-to-order-copyable} cart to order copyable} capability enabled.

Note: This mutation doesn't trigger {{:https://shopify.dev/docs/api/functions} Shopify Functions}. Changes aren't available to Shopify Functions until the buyer goes to checkout or performs another cart interaction that triggers the functions.

{ul
 {- [metafields]: The list of Cart metafield values to set. Maximum of 25.

The input must not contain more than [250] values.}} *)
let cart_metafields_set ~(metafields : Types.cart_metafields_set_input list)
    (sel : ('a, Types.cart_metafields_set_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartMetafieldsSet" "CartMetafieldsSetPayload" Field.named
    ~args:
      [
        Field.arg "metafields" "[CartMetafieldsSetInput!]!"
          (Jsont.list Input.jsont) metafields;
      ]
    sel

(** Updates the note on a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]}. The note is a text field that stores additional information, such as a personalized message from the buyer or special instructions for the order.

{ul
 {- [cart_id]: The ID of the cart.}
 {- [note]: The note on the cart.}} *)
let cart_note_update ~cart_id ~note
    (sel : ('a, Types.cart_note_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartNoteUpdate" "CartNoteUpdatePayload" Field.named
    ~args:
      [
        Field.arg "cartId" "ID!" Id.jsont cart_id;
        Field.arg "note" "String!" Jsont.string note;
      ]
    sel

(** Update the customer's payment method that will be used to checkout.

{ul
 {- [cart_id]: The ID of the cart.}
 {- [payment]: The payment information for the cart that will be used at checkout.}} *)
let cart_payment_update ~cart_id ~(payment : Types.cart_payment_input)
    (sel : ('a, Types.cart_payment_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartPaymentUpdate" "CartPaymentUpdatePayload" Field.named
    ~args:
      [
        Field.arg "cartId" "ID!" Id.jsont cart_id;
        Field.arg "payment" "CartPaymentInput!" Input.jsont payment;
      ]
    sel

(** Prepare the cart for cart checkout completion.

{ul
 {- [cart_id]: The ID of the cart.}} *)
let cart_prepare_for_completion ~cart_id
    (sel : ('a, Types.cart_prepare_for_completion_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartPrepareForCompletion" "CartPrepareForCompletionPayload"
    Field.named
    ~args:[ Field.arg "cartId" "ID!" Id.jsont cart_id ]
    sel

(** Removes personally identifiable information from the cart.

{ul
 {- [cart_id]: The ID of the cart.}} *)
let cart_remove_personal_data ~cart_id
    (sel : ('a, Types.cart_remove_personal_data_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartRemovePersonalData" "CartRemovePersonalDataPayload" Field.named
    ~args:[ Field.arg "cartId" "ID!" Id.jsont cart_id ]
    sel

(** Updates the selected delivery option for one or more {{:https://shopify.dev/docs/api/storefront/current/objects/CartDeliveryGroup} [CartDeliveryGroup]} objects in a cart. Each delivery group represents items that ship to an address or that the buyer picks up at a store, and offers delivery options with different costs and methods.

Use this mutation when a customer chooses their preferred shipping method during checkout. The {{:https://shopify.dev/docs/api/storefront/current/input-objects/CartSelectedDeliveryOptionInput#field-CartSelectedDeliveryOptionInput.fields.deliveryOptionHandle} [deliveryOptionHandle]} identifies which {{:https://shopify.dev/docs/api/storefront/current/objects/CartDeliveryOption} [CartDeliveryOption]} to select for each delivery group.

{ul
 {- [cart_id]: The ID of the cart.}
 {- [selected_delivery_options]: The selected delivery options.

The input must not contain more than [250] values.}} *)
let cart_selected_delivery_options_update ~cart_id
    ~(selected_delivery_options :
       Types.cart_selected_delivery_option_input list)
    (sel :
      ('a, Types.cart_selected_delivery_options_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartSelectedDeliveryOptionsUpdate"
    "CartSelectedDeliveryOptionsUpdatePayload" Field.named
    ~args:
      [
        Field.arg "cartId" "ID!" Id.jsont cart_id;
        Field.arg "selectedDeliveryOptions"
          "[CartSelectedDeliveryOptionInput!]!" (Jsont.list Input.jsont)
          selected_delivery_options;
      ]
    sel

(** Submit the cart for checkout completion.

{ul
 {- [cart_id]: The ID of the cart.}
 {- [attempt_token]: The attemptToken is used to guarantee an idempotent result. If more than one call uses the same attemptToken within a short period of time, only one will be accepted.}} *)
let cart_submit_for_completion ~cart_id ~attempt_token
    (sel : ('a, Types.cart_submit_for_completion_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "cartSubmitForCompletion" "CartSubmitForCompletionPayload"
    Field.named
    ~args:
      [
        Field.arg "cartId" "ID!" Id.jsont cart_id;
        Field.arg "attemptToken" "String!" Jsont.string attempt_token;
      ]
    sel

(** For legacy customer accounts only.

Creates a {{:https://shopify.dev/docs/api/storefront/current/objects/CustomerAccessToken} [CustomerAccessToken]} using the customer's email and password. The access token is required to read or modify the {{:https://shopify.dev/docs/api/storefront/current/objects/Customer} [Customer]} object, such as updating account information or managing addresses.

The token has an expiration time. Use {{:https://shopify.dev/docs/api/storefront/current/mutations/customerAccessTokenRenew} [customerAccessTokenRenew]} to extend the token before it expires, or create a new token if it's already expired.

Caution: This mutation handles customer credentials. Always transmit requests over HTTPS and never log or expose the password.

{ul
 {- [input]: The fields used to create a customer access token.}} *)
let customer_access_token_create
    ~(input : Types.customer_access_token_create_input)
    (sel : ('a, Types.customer_access_token_create_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "customerAccessTokenCreate" "CustomerAccessTokenCreatePayload"
    Field.named
    ~args:
      [ Field.arg "input" "CustomerAccessTokenCreateInput!" Input.jsont input ]
    sel

(** Creates a {{:https://shopify.dev/docs/api/storefront/current/objects/CustomerAccessToken} [CustomerAccessToken]} using a {{:https://shopify.dev/docs/api/multipass} multipass token} instead of email and password. This enables single sign-on for customers who authenticate through an external system.

If the customer doesn't exist in Shopify, then a new customer record is created automatically. If the customer exists but the record is disabled, then the customer record is re-enabled.

Caution: Multipass tokens are only valid for 15 minutes and can only be used once. Generate tokens on-the-fly when needed rather than in advance.

{ul
 {- [multipass_token]: A valid {{:https://shopify.dev/api/multipass} multipass token} to be authenticated.}} *)
let customer_access_token_create_with_multipass ~multipass_token
    (sel :
      ( 'a,
        Types.customer_access_token_create_with_multipass_payload )
      Selection.t) : ('a option, Types.mutation) Selection.t =
  Field.obj "customerAccessTokenCreateWithMultipass"
    "CustomerAccessTokenCreateWithMultipassPayload" Field.named
    ~args:[ Field.arg "multipassToken" "String!" Jsont.string multipass_token ]
    sel

(** Permanently destroys a {{:https://shopify.dev/docs/api/storefront/current/objects/CustomerAccessToken} [CustomerAccessToken]}. Use this mutation when a customer explicitly signs out or when you need to revoke the token. Use {{:https://shopify.dev/docs/api/storefront/current/mutations/customerAccessTokenCreate} [customerAccessTokenCreate]} to generate a new token with the customer's credentials.

Caution: This action is irreversible. The customer needs to sign in again to obtain a new access token.

{ul
 {- [customer_access_token]: The access token used to identify the customer.}} *)
let customer_access_token_delete ~customer_access_token
    (sel : ('a, Types.customer_access_token_delete_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "customerAccessTokenDelete" "CustomerAccessTokenDeletePayload"
    Field.named
    ~args:
      [
        Field.arg "customerAccessToken" "String!" Jsont.string
          customer_access_token;
      ]
    sel

(** Extends the validity of a {{:https://shopify.dev/docs/api/storefront/current/objects/CustomerAccessToken} [CustomerAccessToken]} before it expires. The renewed token maintains authenticated access to customer operations.

Renewal must happen before the token's {{:https://shopify.dev/docs/api/storefront/current/objects/CustomerAccessToken#field-CustomerAccessToken.fields.expiresAt} [expiresAt]} time. If a token has already expired, then use {{:https://shopify.dev/docs/api/storefront/current/mutations/customerAccessTokenCreate} [customerAccessTokenCreate]} to generate a new token with the customer's credentials.

Caution: Store access tokens securely. Never store tokens in plain text or insecure locations, and avoid exposing them in URLs or logs.

{ul
 {- [customer_access_token]: The access token used to identify the customer.}} *)
let customer_access_token_renew ~customer_access_token
    (sel : ('a, Types.customer_access_token_renew_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "customerAccessTokenRenew" "CustomerAccessTokenRenewPayload"
    Field.named
    ~args:
      [
        Field.arg "customerAccessToken" "String!" Jsont.string
          customer_access_token;
      ]
    sel

(** Activates a customer account using an activation token received from the {{:https://shopify.dev/docs/api/storefront/current/mutations/customerCreate} [customerCreate]} mutation. The customer sets their password during activation and receives a {{:https://shopify.dev/docs/api/storefront/current/objects/CustomerAccessToken} [CustomerAccessToken]} for authenticated access.

For a simpler approach that doesn't require parsing the activation URL, use {{:https://shopify.dev/docs/api/storefront/current/mutations/customerActivateByUrl} [customerActivateByUrl]} instead.

Caution: This mutation handles customer credentials. Always use HTTPS and never log or expose the password or access token.

{ul
 {- [id]: Specifies the customer to activate.}
 {- [input]: The fields used to activate a customer.}} *)
let customer_activate ~id ~(input : Types.customer_activate_input)
    (sel : ('a, Types.customer_activate_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "customerActivate" "CustomerActivatePayload" Field.named
    ~args:
      [
        Field.arg "id" "ID!" Id.jsont id;
        Field.arg "input" "CustomerActivateInput!" Input.jsont input;
      ]
    sel

(** Activates a customer account using the full activation URL from the {{:https://shopify.dev/docs/api/storefront/current/mutations/customerCreate} [customerCreate]} mutation. This approach simplifies activation by accepting the complete URL directly, eliminating the need to parse it for the customer ID and activation token. Returns a {{:https://shopify.dev/docs/api/storefront/current/objects/CustomerAccessToken} [CustomerAccessToken]} for authenticating subsequent requests.

Caution: Store the returned access token securely. It grants access to the customer's account data.

{ul
 {- [activation_url]: The customer activation URL.}
 {- [password]: A new password set during activation.}} *)
let customer_activate_by_url ~activation_url ~password
    (sel : ('a, Types.customer_activate_by_url_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "customerActivateByUrl" "CustomerActivateByUrlPayload" Field.named
    ~args:
      [
        Field.arg "activationUrl" "URL!" Url.jsont activation_url;
        Field.arg "password" "String!" Jsont.string password;
      ]
    sel

(** Creates a new {{:https://shopify.dev/docs/api/storefront/current/objects/MailingAddress} [MailingAddress]} for a {{:https://shopify.dev/docs/api/storefront/current/objects/Customer} [Customer]}. Use the customer's {{:https://shopify.dev/docs/api/storefront/current/mutations/customerAddressCreate#arguments-customerAccessToken} access token} to identify them. Successful creation returns the new address.

Each customer can have multiple addresses.

{ul
 {- [customer_access_token]: The access token used to identify the customer.}
 {- [address]: The customer mailing address to create.}} *)
let customer_address_create ~customer_access_token
    ~(address : Types.mailing_address_input)
    (sel : ('a, Types.customer_address_create_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "customerAddressCreate" "CustomerAddressCreatePayload" Field.named
    ~args:
      [
        Field.arg "customerAccessToken" "String!" Jsont.string
          customer_access_token;
        Field.arg "address" "MailingAddressInput!" Input.jsont address;
      ]
    sel

(** Permanently deletes a specific {{:https://shopify.dev/docs/api/storefront/current/objects/MailingAddress} [MailingAddress]} for a {{:https://shopify.dev/docs/api/storefront/current/objects/Customer} [Customer]}. Requires a valid {{:https://shopify.dev/docs/api/storefront/current/mutations/customerAddressDelete#arguments-customerAccessToken} customer access token} to authenticate the request.

Caution: This action is irreversible. You can't recover the deleted address.

{ul
 {- [id]: Specifies the address to delete.}
 {- [customer_access_token]: The access token used to identify the customer.}} *)
let customer_address_delete ~id ~customer_access_token
    (sel : ('a, Types.customer_address_delete_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "customerAddressDelete" "CustomerAddressDeletePayload" Field.named
    ~args:
      [
        Field.arg "id" "ID!" Id.jsont id;
        Field.arg "customerAccessToken" "String!" Jsont.string
          customer_access_token;
      ]
    sel

(** Updates an existing {{:https://shopify.dev/docs/api/storefront/current/objects/MailingAddress} [MailingAddress]} for a {{:https://shopify.dev/docs/api/storefront/current/objects/Customer} [Customer]}. Requires a {{:https://shopify.dev/docs/api/storefront/current/mutations/customerAddressUpdate#arguments-customerAccessToken} customer access token} to identify the customer, an ID to specify which address to modify, and an {{:https://shopify.dev/docs/api/storefront/current/input-objects/MailingAddressInput} [address]} with the updated fields.

Successful update returns the updated {{:https://shopify.dev/docs/api/storefront/current/objects/MailingAddress} [MailingAddress]}.

{ul
 {- [customer_access_token]: The access token used to identify the customer.}
 {- [id]: Specifies the customer address to update.}
 {- [address]: The customer’s mailing address.}} *)
let customer_address_update ~customer_access_token ~id
    ~(address : Types.mailing_address_input)
    (sel : ('a, Types.customer_address_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "customerAddressUpdate" "CustomerAddressUpdatePayload" Field.named
    ~args:
      [
        Field.arg "customerAccessToken" "String!" Jsont.string
          customer_access_token;
        Field.arg "id" "ID!" Id.jsont id;
        Field.arg "address" "MailingAddressInput!" Input.jsont address;
      ]
    sel

(** Creates a new {{:https://shopify.dev/docs/api/storefront/current/objects/Customer} [Customer]} account with the provided contact information and login credentials. The customer can then sign in for things such as accessing their account, viewing order history, and managing saved addresses.

Caution: This mutation creates customer credentials. Ensure passwords are collected securely and never logged or exposed in client-side code.

{ul
 {- [input]: The fields used to create a new customer.}} *)
let customer_create ~(input : Types.customer_create_input)
    (sel : ('a, Types.customer_create_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "customerCreate" "CustomerCreatePayload" Field.named
    ~args:[ Field.arg "input" "CustomerCreateInput!" Input.jsont input ]
    sel

(** Updates the default address of an existing {{:https://shopify.dev/docs/api/storefront/current/objects/Customer} [Customer]}. Requires a {{:https://shopify.dev/docs/api/storefront/current/mutations/customerDefaultAddressUpdate#arguments-customerAccessToken} customer access token} to identify the customer and an address ID to specify which address to set as the new default.

{ul
 {- [customer_access_token]: The access token used to identify the customer.}
 {- [address_id]: ID of the address to set as the new default for the customer.}} *)
let customer_default_address_update ~customer_access_token ~address_id
    (sel : ('a, Types.customer_default_address_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "customerDefaultAddressUpdate" "CustomerDefaultAddressUpdatePayload"
    Field.named
    ~args:
      [
        Field.arg "customerAccessToken" "String!" Jsont.string
          customer_access_token;
        Field.arg "addressId" "ID!" Id.jsont address_id;
      ]
    sel

(** Sends a reset password email to the customer. The email contains a reset password URL and token that you can pass to the {{:https://shopify.dev/docs/api/storefront/current/mutations/customerResetByUrl} [customerResetByUrl]} or {{:https://shopify.dev/docs/api/storefront/current/mutations/customerReset} [customerReset]} mutation to reset the customer's password.

{ul
 {- [email]: The email address of the customer to recover.}} *)
let customer_recover ~email
    (sel : ('a, Types.customer_recover_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "customerRecover" "CustomerRecoverPayload" Field.named
    ~args:[ Field.arg "email" "String!" Jsont.string email ]
    sel

(** Resets a customer's password using the reset token from a password recovery email. On success, returns the updated {{:https://shopify.dev/docs/api/storefront/current/objects/Customer} [Customer]} and a new {{:https://shopify.dev/docs/api/storefront/current/objects/CustomerAccessToken} [CustomerAccessToken]} for immediate authentication.

Use the {{:https://shopify.dev/docs/api/storefront/current/mutations/customerRecover} [customerRecover]} mutation to send the password recovery email that provides the reset token. Alternatively, use {{:https://shopify.dev/docs/api/storefront/current/mutations/customerResetByUrl} [customerResetByUrl]} if you have the full reset URL instead of the customer ID and token.

Caution: This mutation handles sensitive customer credentials. Validate password requirements on the client before submission.

{ul
 {- [id]: Specifies the customer to reset.}
 {- [input]: The fields used to reset a customer’s password.}} *)
let customer_reset ~id ~(input : Types.customer_reset_input)
    (sel : ('a, Types.customer_reset_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "customerReset" "CustomerResetPayload" Field.named
    ~args:
      [
        Field.arg "id" "ID!" Id.jsont id;
        Field.arg "input" "CustomerResetInput!" Input.jsont input;
      ]
    sel

(** Resets a customer's password using the reset URL from a password recovery email. The reset URL is generated by the {{:https://shopify.dev/docs/api/storefront/current/mutations/customerRecover} [customerRecover]} mutation.

On success, returns the updated {{:https://shopify.dev/docs/api/storefront/current/objects/Customer} [Customer]} and a new {{:https://shopify.dev/docs/api/storefront/current/objects/CustomerAccessToken} [CustomerAccessToken]} for immediate authentication.

Caution: This mutation handles customer credentials. Ensure the new password is transmitted securely and never logged or exposed in client-side code.

{ul
 {- [reset_url]: The customer's reset password url.}
 {- [password]: New password that will be set as part of the reset password process.}} *)
let customer_reset_by_url ~reset_url ~password
    (sel : ('a, Types.customer_reset_by_url_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "customerResetByUrl" "CustomerResetByUrlPayload" Field.named
    ~args:
      [
        Field.arg "resetUrl" "URL!" Url.jsont reset_url;
        Field.arg "password" "String!" Jsont.string password;
      ]
    sel

(** Updates a {{:https://shopify.dev/docs/api/storefront/current/objects/Customer} customer's} personal information such as name, password, and marketing preferences. Requires a valid {{:https://shopify.dev/docs/api/storefront/current/objects/CustomerAccessToken} [CustomerAccessToken]} to authenticate the customer making the update.

If the customer's password is updated, then all previous access tokens become invalid. The mutation returns a new access token in the payload to maintain the customer's session.

Caution: Password changes invalidate all existing access tokens. Ensure your app handles the new token returned in the response to avoid logging the customer out.

{ul
 {- [customer_access_token]: The access token used to identify the customer.}
 {- [customer]: The customer object input.}} *)
let customer_update ~customer_access_token
    ~(customer : Types.customer_update_input)
    (sel : ('a, Types.customer_update_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "customerUpdate" "CustomerUpdatePayload" Field.named
    ~args:
      [
        Field.arg "customerAccessToken" "String!" Jsont.string
          customer_access_token;
        Field.arg "customer" "CustomerUpdateInput!" Input.jsont customer;
      ]
    sel

(** Creates a {{:https://shopify.dev/docs/api/storefront/current/objects/ShopPayPaymentRequestSession} Shop Pay payment request session} for processing payments. The session includes a checkout URL where customers complete their purchase and a token for subsequent operations like submitting the payment.

The [sourceIdentifier] must be unique across all orders to ensure accurate reconciliation.

For a complete integration guide including the JavaScript SDK setup and checkout flow, refer to the {{:https://shopify.dev/docs/api/commerce-components/pay} Shop Component API documentation}. For implementation steps, see the {{:https://shopify.dev/docs/api/commerce-components/pay/development-journey} development journey guide}. For common error scenarios, see the {{:https://shopify.dev/docs/api/commerce-components/pay/troubleshooting-guide} troubleshooting guide}.

{ul
 {- [source_identifier]: A unique identifier for the payment request session.}} *)
let shop_pay_payment_request_session_create ~source_identifier
    (sel :
      ('a, Types.shop_pay_payment_request_session_create_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "shopPayPaymentRequestSessionCreate"
    "ShopPayPaymentRequestSessionCreatePayload" Field.named
    ~args:
      [ Field.arg "sourceIdentifier" "String!" Jsont.string source_identifier ]
    sel

(** Finalizes a {{:https://shopify.dev/docs/api/storefront/current/objects/ShopPayPaymentRequestSession} Shop Pay payment request session}. Call this mutation after creating a session with {{:https://shopify.dev/docs/api/storefront/current/mutations/shopPayPaymentRequestSessionCreate} [shopPayPaymentRequestSessionCreate]}.

The {{:https://shopify.dev/docs/api/storefront/current/mutations/shopPayPaymentRequestSessionSubmit#arguments-idempotencyKey} [idempotencyKey]} argument ensures the payment transaction occurs only once, preventing duplicate charges. On success, returns a {{:https://shopify.dev/docs/api/storefront/current/objects/ShopPayPaymentRequestReceipt} [ShopPayPaymentRequestReceipt]} with the processing status and a receipt token.

For a complete integration guide including the JavaScript SDK setup and checkout flow, refer to the {{:https://shopify.dev/docs/api/commerce-components/pay} Shop Component API documentation}. For implementation steps, see the {{:https://shopify.dev/docs/api/commerce-components/pay/development-journey} development journey guide}. For common error scenarios, see the {{:https://shopify.dev/docs/api/commerce-components/pay/troubleshooting-guide} troubleshooting guide}.

{ul
 {- [token]: A token representing a payment session request.}
 {- [payment_request]: The final payment request object.}
 {- [idempotency_key]: The idempotency key is used to guarantee an idempotent result.}
 {- [order_name]: The order name to be used for the order created from the payment request.}} *)
let shop_pay_payment_request_session_submit ~token
    ~(payment_request : Types.shop_pay_payment_request_input) ~idempotency_key
    ?order_name
    (sel :
      ('a, Types.shop_pay_payment_request_session_submit_payload) Selection.t) :
    ('a option, Types.mutation) Selection.t =
  Field.obj "shopPayPaymentRequestSessionSubmit"
    "ShopPayPaymentRequestSessionSubmitPayload" Field.named
    ~args:
      [
        Field.arg "token" "String!" Jsont.string token;
        Field.arg "paymentRequest" "ShopPayPaymentRequestInput!" Input.jsont
          payment_request;
        Field.arg "idempotencyKey" "String!" Jsont.string idempotency_key;
        Field.opt "orderName" "String" Jsont.string order_name;
      ]
    sel

(** [in_context q] is [q] with the directive [@inContext] on its operation.

Contextualizes data based on the additional information provided by the directive. For example, you can use the [@inContext(country: CA)] directive to {{:https://shopify.dev/custom-storefronts/internationalization/international-pricing} query a product's price} in a storefront within the context of Canada.

{ul
 {- [channel_id]: The channel ID used for context. Overrides the channel from API credentials.}
 {- [country]: The country code for context. For example, [CA].}
 {- [language]: The language code for context. For example, [EN].}
 {- [preferred_location_id]: The identifier of the customer's preferred location.}
 {- [buyer]: The buyer's identity.}
 {- [visitor_consent]: The visitor's consent preferences for data processing purposes.}} *)
let in_context ?channel_id ?country ?language ?preferred_location_id ?buyer
    ?visitor_consent (q : 'a t) : 'a t =
  Field.directive "inContext"
    [
      Field.opt "channelId" "ID" Id.jsont channel_id;
      Field.opt "country" "CountryCode" Country_code.jsont country;
      Field.opt "language" "LanguageCode" Language_code.jsont language;
      Field.opt "preferredLocationId" "ID" Id.jsont preferred_location_id;
      Field.opt "buyer" "BuyerInput" Input.jsont
        (buyer : Types.buyer_input option);
      Field.opt "visitorConsent" "VisitorConsent" Input.jsont
        (visitor_consent : Types.visitor_consent option);
    ]
    q
