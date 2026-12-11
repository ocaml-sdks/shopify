(** The object type [Page].

A {{:https://help.shopify.com/manual/online-store/add-edit-pages} custom content page} on a merchant's store. Pages display HTML-formatted content, such as "About Us", contact details, or store policies.

Each page has a unique {{:https://shopify.dev/docs/api/storefront/current/objects/Page#field-Page.fields.handle} [handle]} for URL routing and includes {{:https://shopify.dev/docs/api/storefront/current/objects/SEO} [SEO]} information for search engine optimization. Pages support {{:https://shopify.dev/docs/api/storefront/current/objects/Metafield} [Metafield]} attachments for storing additional custom data. *)

open Graphql_select

type t = Types.page

(** The description of the page, complete with HTML formatting. *)
let body : (Types.html, t) Selection.t =
  Field.scalar "body" "HTML" Field.(non_null named) Html.jsont

(** Summary of the page body. *)
let body_summary : (string, t) Selection.t =
  Field.scalar "bodySummary" "String" Field.(non_null named) Jsont.string

(** The timestamp of the page creation. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** A human-friendly unique string for the page automatically generated from its title. *)
let handle : (string, t) Selection.t =
  Field.scalar "handle" "String" Field.(non_null named) Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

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

(** The URL used for viewing the resource on the shop's Online Store. Returns [null] if the resource is currently not published to the Online Store sales channel. *)
let online_store_url : (Types.url option, t) Selection.t =
  Field.scalar "onlineStoreUrl" "URL" Field.named Url.jsont

(** The page's SEO information. *)
let seo (sel : ('a, Types.seo) Selection.t) : ('a option, t) Selection.t =
  Field.obj "seo" "SEO" Field.named sel

(** The title of the page. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** URL parameters to be added to a page URL to track the origin of on-site search traffic for {{:https://help.shopify.com/manual/reports-and-analytics/shopify-reports/report-types/default-reports/behaviour-reports} analytics reporting}. Returns a result when accessed through the {{:https://shopify.dev/docs/api/storefront/current/queries/search} search} or {{:https://shopify.dev/docs/api/storefront/current/queries/predictiveSearch} predictiveSearch} queries, otherwise returns null. *)
let tracking_parameters : (string option, t) Selection.t =
  Field.scalar "trackingParameters" "String" Field.named Jsont.string

(** The timestamp of the latest page update. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [Page] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Page" sel ids
