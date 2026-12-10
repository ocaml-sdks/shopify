(** The enum [InventorySetQuantitiesUserErrorCode].

Possible error codes that can be returned by [InventorySetQuantitiesUserError].

{ul
 {- [`INVALID_INVENTORY_ITEM]: The specified inventory item could not be found.}
 {- [`INVALID_LOCATION]: The specified location could not be found.}
 {- [`INVALID_QUANTITY_NEGATIVE]: The quantity can't be negative.}
 {- [`INVALID_REASON]: The specified reason is invalid.}
 {- [`INVALID_REFERENCE_DOCUMENT]: The specified reference document is invalid.}
 {- [`INVALID_QUANTITY_TOO_HIGH]: The total quantity can't be higher than 1,000,000,000.}
 {- [`INVALID_QUANTITY_TOO_LOW]: The total quantity can't be lower than -1,000,000,000.}
 {- [`COMPARE_QUANTITY_REQUIRED]: The compareQuantity argument must be given to each quantity or ignored using ignoreCompareQuantity.}
 {- [`COMPARE_QUANTITY_STALE]: The compareQuantity value does not match persisted value.}
 {- [`CHANGE_FROM_QUANTITY_STALE]: The changeFromQuantity value does not match persisted value.}
 {- [`INVALID_NAME]: The quantity name must be either 'available' or 'on_hand'.}
 {- [`NO_DUPLICATE_INVENTORY_ITEM_ID_GROUP_ID_PAIR]: The combination of inventoryItemId and locationId must be unique.}
 {- [`NON_MUTABLE_INVENTORY_ITEM]: The specified inventory item is not allowed to be adjusted via API. Example: if the inventory item is a parent bundle.}
 {- [`IDEMPOTENCY_CONCURRENT_REQUEST]: This request is currently in progress, please try again.}
 {- [`IDEMPOTENCY_KEY_PARAMETER_MISMATCH]: The same idempotency key cannot be used with different operation parameters.}
 {- [`IDEMPOTENCY_PREVIOUS_ATTEMPT_FAILED]: A previous request with this idempotency key failed. Retry with a new idempotency key.}} *)

type t = Types.inventory_set_quantities_user_error_code

let to_string : t -> string = function
  | `INVALID_INVENTORY_ITEM -> "INVALID_INVENTORY_ITEM"
  | `INVALID_LOCATION -> "INVALID_LOCATION"
  | `INVALID_QUANTITY_NEGATIVE -> "INVALID_QUANTITY_NEGATIVE"
  | `INVALID_REASON -> "INVALID_REASON"
  | `INVALID_REFERENCE_DOCUMENT -> "INVALID_REFERENCE_DOCUMENT"
  | `INVALID_QUANTITY_TOO_HIGH -> "INVALID_QUANTITY_TOO_HIGH"
  | `INVALID_QUANTITY_TOO_LOW -> "INVALID_QUANTITY_TOO_LOW"
  | `COMPARE_QUANTITY_REQUIRED -> "COMPARE_QUANTITY_REQUIRED"
  | `COMPARE_QUANTITY_STALE -> "COMPARE_QUANTITY_STALE"
  | `CHANGE_FROM_QUANTITY_STALE -> "CHANGE_FROM_QUANTITY_STALE"
  | `INVALID_NAME -> "INVALID_NAME"
  | `NO_DUPLICATE_INVENTORY_ITEM_ID_GROUP_ID_PAIR ->
      "NO_DUPLICATE_INVENTORY_ITEM_ID_GROUP_ID_PAIR"
  | `NON_MUTABLE_INVENTORY_ITEM -> "NON_MUTABLE_INVENTORY_ITEM"
  | `IDEMPOTENCY_CONCURRENT_REQUEST -> "IDEMPOTENCY_CONCURRENT_REQUEST"
  | `IDEMPOTENCY_KEY_PARAMETER_MISMATCH -> "IDEMPOTENCY_KEY_PARAMETER_MISMATCH"
  | `IDEMPOTENCY_PREVIOUS_ATTEMPT_FAILED ->
      "IDEMPOTENCY_PREVIOUS_ATTEMPT_FAILED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "INVALID_INVENTORY_ITEM" -> `INVALID_INVENTORY_ITEM
  | "INVALID_LOCATION" -> `INVALID_LOCATION
  | "INVALID_QUANTITY_NEGATIVE" -> `INVALID_QUANTITY_NEGATIVE
  | "INVALID_REASON" -> `INVALID_REASON
  | "INVALID_REFERENCE_DOCUMENT" -> `INVALID_REFERENCE_DOCUMENT
  | "INVALID_QUANTITY_TOO_HIGH" -> `INVALID_QUANTITY_TOO_HIGH
  | "INVALID_QUANTITY_TOO_LOW" -> `INVALID_QUANTITY_TOO_LOW
  | "COMPARE_QUANTITY_REQUIRED" -> `COMPARE_QUANTITY_REQUIRED
  | "COMPARE_QUANTITY_STALE" -> `COMPARE_QUANTITY_STALE
  | "CHANGE_FROM_QUANTITY_STALE" -> `CHANGE_FROM_QUANTITY_STALE
  | "INVALID_NAME" -> `INVALID_NAME
  | "NO_DUPLICATE_INVENTORY_ITEM_ID_GROUP_ID_PAIR" ->
      `NO_DUPLICATE_INVENTORY_ITEM_ID_GROUP_ID_PAIR
  | "NON_MUTABLE_INVENTORY_ITEM" -> `NON_MUTABLE_INVENTORY_ITEM
  | "IDEMPOTENCY_CONCURRENT_REQUEST" -> `IDEMPOTENCY_CONCURRENT_REQUEST
  | "IDEMPOTENCY_KEY_PARAMETER_MISMATCH" -> `IDEMPOTENCY_KEY_PARAMETER_MISMATCH
  | "IDEMPOTENCY_PREVIOUS_ATTEMPT_FAILED" ->
      `IDEMPOTENCY_PREVIOUS_ATTEMPT_FAILED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"InventorySetQuantitiesUserErrorCode" ~dec:of_string
         ~enc:to_string Jsont.string))
