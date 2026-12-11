(** The enum [CustomerErrorCode].

Error codes returned by the {{:https://shopify.dev/docs/api/storefront/current/objects/CustomerUserError} [CustomerUserError]} object. These codes identify specific validation and processing failures for customer-related mutations, including account creation, updates, password resets, and address management.

{ul
 {- [`BLANK]: The input value is blank.}
 {- [`INVALID]: The input value is invalid.}
 {- [`TAKEN]: The input value is already taken.}
 {- [`TOO_LONG]: The input value is too long.}
 {- [`TOO_SHORT]: The input value is too short.}
 {- [`UNIDENTIFIED_CUSTOMER]: Unidentified customer.}
 {- [`CUSTOMER_DISABLED]: Customer is disabled.}
 {- [`PASSWORD_STARTS_OR_ENDS_WITH_WHITESPACE]: Input password starts or ends with whitespace.}
 {- [`CONTAINS_HTML_TAGS]: Input contains HTML tags.}
 {- [`CONTAINS_URL]: Input contains URL.}
 {- [`TOKEN_INVALID]: Invalid activation token.}
 {- [`ALREADY_ENABLED]: Customer already enabled.}
 {- [`NOT_FOUND]: Address does not exist.}
 {- [`BAD_DOMAIN]: Input email contains an invalid domain name.}
 {- [`INVALID_MULTIPASS_REQUEST]: Multipass token is not valid.}} *)

type t = Types.customer_error_code

let to_string : t -> string = function
  | `BLANK -> "BLANK"
  | `INVALID -> "INVALID"
  | `TAKEN -> "TAKEN"
  | `TOO_LONG -> "TOO_LONG"
  | `TOO_SHORT -> "TOO_SHORT"
  | `UNIDENTIFIED_CUSTOMER -> "UNIDENTIFIED_CUSTOMER"
  | `CUSTOMER_DISABLED -> "CUSTOMER_DISABLED"
  | `PASSWORD_STARTS_OR_ENDS_WITH_WHITESPACE ->
      "PASSWORD_STARTS_OR_ENDS_WITH_WHITESPACE"
  | `CONTAINS_HTML_TAGS -> "CONTAINS_HTML_TAGS"
  | `CONTAINS_URL -> "CONTAINS_URL"
  | `TOKEN_INVALID -> "TOKEN_INVALID"
  | `ALREADY_ENABLED -> "ALREADY_ENABLED"
  | `NOT_FOUND -> "NOT_FOUND"
  | `BAD_DOMAIN -> "BAD_DOMAIN"
  | `INVALID_MULTIPASS_REQUEST -> "INVALID_MULTIPASS_REQUEST"
  | `Unknown s -> s

let of_string : string -> t = function
  | "BLANK" -> `BLANK
  | "INVALID" -> `INVALID
  | "TAKEN" -> `TAKEN
  | "TOO_LONG" -> `TOO_LONG
  | "TOO_SHORT" -> `TOO_SHORT
  | "UNIDENTIFIED_CUSTOMER" -> `UNIDENTIFIED_CUSTOMER
  | "CUSTOMER_DISABLED" -> `CUSTOMER_DISABLED
  | "PASSWORD_STARTS_OR_ENDS_WITH_WHITESPACE" ->
      `PASSWORD_STARTS_OR_ENDS_WITH_WHITESPACE
  | "CONTAINS_HTML_TAGS" -> `CONTAINS_HTML_TAGS
  | "CONTAINS_URL" -> `CONTAINS_URL
  | "TOKEN_INVALID" -> `TOKEN_INVALID
  | "ALREADY_ENABLED" -> `ALREADY_ENABLED
  | "NOT_FOUND" -> `NOT_FOUND
  | "BAD_DOMAIN" -> `BAD_DOMAIN
  | "INVALID_MULTIPASS_REQUEST" -> `INVALID_MULTIPASS_REQUEST
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CustomerErrorCode" ~dec:of_string ~enc:to_string
         Jsont.string))
