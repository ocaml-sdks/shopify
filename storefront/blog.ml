(** The object type [Blog].

A blog container for {{:https://shopify.dev/docs/api/storefront/current/objects/Article} [Article]} objects. Stores can have multiple blogs, for example to organize content by topic or purpose.

Each blog provides access to its articles, contributing {{:https://shopify.dev/docs/api/storefront/current/objects/ArticleAuthor} [ArticleAuthor]} objects, and {{:https://shopify.dev/docs/api/storefront/current/objects/SEO} [SEO]} information. You can retrieve articles individually {{:https://shopify.dev/docs/api/storefront/current/objects/Blog#field-Blog.fields.articleByHandle} by handle} or as a {{:https://shopify.dev/docs/api/storefront/current/objects/Blog#field-Blog.fields.articles} paginated list}. *)

open Graphql_select

type t = Types.blog

(** Find an article by its handle.

{ul
 {- [handle]: The handle of the article.}} *)
let article_by_handle ~handle (sel : ('a, Types.article) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "articleByHandle" "Article" Field.named
    ~args:[ Field.arg "handle" "String!" Jsont.string handle ]
    sel

(** List of the blog's articles.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [query]: Apply one or multiple filters to the query. | name | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | | author | | blog_title | | created_at | | tag | | tag_not | | updated_at | Refer to the detailed {{:https://shopify.dev/api/usage/search-syntax} search syntax} for more information about using filters.}} *)
let articles ?first ?after ?last ?before ?reverse ?sort_key ?query
    (sel : ('a, Types.article_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "articles" "ArticleConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "ArticleSortKeys" Article_sort_keys.jsont sort_key;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** The authors who have contributed to the blog. *)
let authors (sel : ('a, Types.article_author) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "authors" "ArticleAuthor"
    Field.(non_null (list (non_null named)))
    sel

(** The date and time when the blog was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** A human-friendly unique string for the Blog automatically generated from its title. *)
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

(** The blog's SEO information. *)
let seo (sel : ('a, Types.seo) Selection.t) : ('a option, t) Selection.t =
  Field.obj "seo" "SEO" Field.named sel

(** The blog’s title. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** [articles] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [query]: Apply one or multiple filters to the query. | name | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | | author | | blog_title | | created_at | | tag | | tag_not | | updated_at | Refer to the detailed {{:https://shopify.dev/api/usage/search-syntax} search syntax} for more information about using filters.}} *)
let articles_paged ?first ?after ?reverse ?sort_key ?query
    (sel : ('a, Types.article) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Blog"
    (fun after ->
      articles ?first ?after ?reverse ?sort_key ?query (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Blog] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Blog" sel ids
