(** The enum [DeliveryAddressValidationStrategy].

Controls how delivery addresses are validated during cart operations. The default validation checks only the country code, while strict validation verifies all address fields against Shopify's checkout rules and rejects invalid addresses.

Used by {{:https://shopify.dev/docs/api/storefront/current/input-objects/DeliveryAddressInput} [DeliveryAddressInput]} when setting buyer identity preferences, and by {{:https://shopify.dev/docs/api/storefront/current/input-objects/CartSelectableAddressInput} [CartSelectableAddressInput]} and {{:https://shopify.dev/docs/api/storefront/current/input-objects/CartSelectableAddressUpdateInput} [CartSelectableAddressUpdateInput]} when managing cart delivery addresses.

{ul
 {- [`COUNTRY_CODE_ONLY]: Only the country code is validated.}
 {- [`STRICT]: Strict validation is performed, i.e. all fields in the address are validated according to Shopify's checkout rules. If the address fails validation, the cart will not be updated. Doesn't apply to addresses copied with [copyFromCustomerAddressId], which are copied as-is. Validation can be requested on later delivery address updates and always occurs in checkout.}} *)

type t = Types.delivery_address_validation_strategy

let to_string : t -> string = function
  | `COUNTRY_CODE_ONLY -> "COUNTRY_CODE_ONLY"
  | `STRICT -> "STRICT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "COUNTRY_CODE_ONLY" -> `COUNTRY_CODE_ONLY
  | "STRICT" -> `STRICT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DeliveryAddressValidationStrategy" ~dec:of_string
         ~enc:to_string Jsont.string))
