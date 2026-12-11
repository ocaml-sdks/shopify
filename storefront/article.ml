(** The object type [Article].

A post that belongs to a {{:https://shopify.dev/docs/api/storefront/current/objects/Blog} [Blog]}. Each article includes content with optional HTML formatting, an excerpt for previews, {{:https://shopify.dev/docs/api/storefront/current/objects/ArticleAuthor} [ArticleAuthor]} information, and an associated {{:https://shopify.dev/docs/api/storefront/current/objects/Image} [Image]}.

Articles can be organized with tags and include {{:https://shopify.dev/docs/api/storefront/current/objects/SEO} [SEO]} metadata. You can manage {{:https://shopify.dev/docs/api/storefront/current/objects/Comment} comments} when the blog's comment policy enables them. *)

open Graphql_select

type t = Types.article

include (
  struct
    let author (sel : ('a, Types.article_author) Selection.t) :
        ('a, t) Selection.t =
      Field.obj "author" "ArticleAuthor" Field.(non_null named) sel
  end :
    sig
      val author : ('a, Types.article_author) Selection.t -> ('a, t) Selection.t
      [@@ocaml.deprecated "Use `authorV2` instead."]
      (** The article's author. *)
    end)

(** The article's author. *)
let author_v2 (sel : ('a, Types.article_author) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "authorV2" "ArticleAuthor" Field.named sel

(** The blog that the article belongs to. *)
let blog (sel : ('a, Types.blog) Selection.t) : ('a, t) Selection.t =
  Field.obj "blog" "Blog" Field.(non_null named) sel

(** List of comments posted on the article.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let comments ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.comment_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "comments" "CommentConnection"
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

(** Stripped content of the article, single line with HTML tags removed.

{ul
 {- [truncate_at]: Truncates a string after the given length.}} *)
let content ?truncate_at () : (string, t) Selection.t =
  Field.scalar "content" "String"
    Field.(non_null named)
    ~args:[ Field.opt "truncateAt" "Int" Scalar.small_int truncate_at ]
    Jsont.string

(** The content of the article, complete with HTML formatting. *)
let content_html : (Types.html, t) Selection.t =
  Field.scalar "contentHtml" "HTML" Field.(non_null named) Html.jsont

(** Stripped excerpt of the article, single line with HTML tags removed.

{ul
 {- [truncate_at]: Truncates a string after the given length.}} *)
let excerpt ?truncate_at () : (string option, t) Selection.t =
  Field.scalar "excerpt" "String" Field.named
    ~args:[ Field.opt "truncateAt" "Int" Scalar.small_int truncate_at ]
    Jsont.string

(** The excerpt of the article, complete with HTML formatting. *)
let excerpt_html : (Types.html option, t) Selection.t =
  Field.scalar "excerptHtml" "HTML" Field.named Html.jsont

(** A human-friendly unique string for the Article automatically generated from its title. *)
let handle : (string, t) Selection.t =
  Field.scalar "handle" "String" Field.(non_null named) Jsont.string

(** A globally-unique ID. *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The image associated with the article. *)
let image (sel : ('a, Types.image) Selection.t) : ('a option, t) Selection.t =
  Field.obj "image" "Image" Field.named sel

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

(** The date and time when the article was published. *)
let published_at : (Ptime.t, t) Selection.t =
  Field.scalar "publishedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The article’s SEO information. *)
let seo (sel : ('a, Types.seo) Selection.t) : ('a option, t) Selection.t =
  Field.obj "seo" "SEO" Field.named sel

(** A categorization that an article can be tagged with. *)
let tags : (string list, t) Selection.t =
  Field.scalar "tags" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** The article’s name. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** URL parameters to be added to a page URL to track the origin of on-site search traffic for {{:https://help.shopify.com/manual/reports-and-analytics/shopify-reports/report-types/default-reports/behaviour-reports} analytics reporting}. Returns a result when accessed through the {{:https://shopify.dev/docs/api/storefront/current/queries/search} search} or {{:https://shopify.dev/docs/api/storefront/current/queries/predictiveSearch} predictiveSearch} queries, otherwise returns null. *)
let tracking_parameters : (string option, t) Selection.t =
  Field.scalar "trackingParameters" "String" Field.named Jsont.string

(** [comments] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let comments_paged ?first ?after ?reverse
    (sel : ('a, Types.comment) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Article"
    (fun after -> comments ?first ?after ?reverse (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Article] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Article" sel ids
