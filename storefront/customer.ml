(** The object type [Customer].

A customer account with the shop. Includes data such as contact information, {{:https://shopify.dev/docs/api/storefront/current/objects/MailingAddress} addresses} and marketing preferences for logged-in customers, so they don't have to provide these details at every checkout.

Access the customer through the {{:https://shopify.dev/docs/api/storefront/current/queries/customer} [customer]} query using a customer access token obtained from the {{:https://shopify.dev/docs/api/storefront/current/mutations/customerAccessTokenCreate} [customerAccessTokenCreate]} mutation.

The object implements the {{:https://shopify.dev/docs/api/storefront/current/interfaces/HasMetafields} [HasMetafields]} interface, enabling retrieval of {{:https://shopify.dev/docs/apps/build/custom-data} custom data} associated with the customer. *)

open Graphql_select

type t = Types.customer

(** Indicates whether the customer has consented to be sent marketing material via email. *)
let accepts_marketing : (bool, t) Selection.t =
  Field.scalar "acceptsMarketing" "Boolean" Field.(non_null named) Jsont.bool

(** A list of addresses for the customer.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let addresses ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.mailing_address_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "addresses" "MailingAddressConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
      ]
    sel

(** The URL of the customer's avatar image. *)
let avatar_url : (string option, t) Selection.t =
  Field.scalar "avatarUrl" "String" Field.named Jsont.string

(** The date and time when the customer was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The customer’s default address. *)
let default_address (sel : ('a, Types.mailing_address) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "defaultAddress" "MailingAddress" Field.named sel

(** The customer’s name, email or phone number. *)
let display_name : (string, t) Selection.t =
  Field.scalar "displayName" "String" Field.(non_null named) Jsont.string

(** The customer’s email address. *)
let email : (string option, t) Selection.t =
  Field.scalar "email" "String" Field.named Jsont.string

(** The customer’s first name. *)
let first_name : (string option, t) Selection.t =
  Field.scalar "firstName" "String" Field.named Jsont.string

(** A unique ID for the customer. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The customer’s last name. *)
let last_name : (string option, t) Selection.t =
  Field.scalar "lastName" "String" Field.named Jsont.string

(** A {{:https://shopify.dev/docs/apps/build/custom-data} custom field}, including its [namespace] and [key], that's associated with a Shopify resource for the purposes of adding and storing additional information.

{ul
 {- [namespace]: The container the metafield belongs to. If omitted, the app-reserved namespace will be used.}
 {- [key]: The identifier for the metafield.}} *)
let metafield ?namespace ~key (sel : ('a, Types.metafield) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "metafield" "Metafield" Field.named
    ~args:
      [
        Field.opt "namespace" "String" Jsont.string namespace;
        Field.arg "key" "String!" Jsont.string key;
      ]
    sel

(** A list of {{:/docs/apps/build/custom-data} custom fields} that a merchant associates with a Shopify resource.

{ul
 {- [identifiers]: The list of metafields to retrieve by namespace and key.

The input must not contain more than [250] values.}} *)
let metafields ~(identifiers : Types.has_metafields_identifier list)
    (sel : ('a, Types.metafield) Selection.t) : ('a option list, t) Selection.t
    =
  Field.obj "metafields" "Metafield"
    Field.(non_null (list named))
    ~args:
      [
        Field.arg "identifiers" "[HasMetafieldsIdentifier!]!"
          (Jsont.list Input.jsont) identifiers;
      ]
    sel

(** The number of orders that the customer has made at the store in their lifetime. *)
let number_of_orders : (Types.unsigned_int64, t) Selection.t =
  Field.scalar "numberOfOrders" "UnsignedInt64"
    Field.(non_null named)
    Unsigned_int64.jsont

(** The orders associated with the customer.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [query]: Apply one or multiple filters to the query. | name | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | | created_at | | processed_at | Refer to the detailed {{:https://shopify.dev/api/usage/search-syntax} search syntax} for more information about using filters.}} *)
let orders ?first ?after ?last ?before ?reverse ?sort_key ?query
    (sel : ('a, Types.order_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "orders" "OrderConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "OrderSortKeys" Order_sort_keys.jsont sort_key;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** The customer’s phone number. *)
let phone : (string option, t) Selection.t =
  Field.scalar "phone" "String" Field.named Jsont.string

(** The social login provider associated with the customer. *)
let social_login_provider (sel : ('a, Types.social_login_provider) Selection.t)
    : ('a option, t) Selection.t =
  Field.obj "socialLoginProvider" "SocialLoginProvider" Field.named sel

(** A comma separated list of tags that have been added to the customer. Additional access scope required: unauthenticated_read_customer_tags. *)
let tags : (string list, t) Selection.t =
  Field.scalar "tags" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** The date and time when the customer information was updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time
