(** The object type [ApiVersion].

A version of the Shopify API. Each version has a unique handle in date-based format (YYYY-MM) or [unstable] for the development version.

Shopify guarantees supported versions are stable. Unsupported versions include unstable and release candidate versions. Use the {{:https://shopify.dev/docs/api/storefront/current/queries/publicApiVersions} [publicApiVersions]} query to retrieve all available versions. Learn more about {{:https://shopify.dev/docs/api/usage/versioning} Shopify API versioning}. *)

open Graphql_select

type t = Types.api_version

(** The human-readable name of the version. *)
let display_name : (string, t) Selection.t =
  Field.scalar "displayName" "String" Field.(non_null named) Jsont.string

(** The unique identifier of an ApiVersion. All supported API versions have a date-based (YYYY-MM) or [unstable] handle. *)
let handle : (string, t) Selection.t =
  Field.scalar "handle" "String" Field.(non_null named) Jsont.string

(** Whether the version is actively supported by Shopify. Supported API versions are guaranteed to be stable. Unsupported API versions include unstable, release candidate, and end-of-life versions that are marked as unsupported. For more information, refer to {{:https://shopify.dev/api/usage/versioning} Versioning}. *)
let supported : (bool, t) Selection.t =
  Field.scalar "supported" "Boolean" Field.(non_null named) Jsont.bool
