(** The root of queries, [QueryRoot].

The entry point for all Storefront API queries. Provides access to shop resources including products, collections, carts, and customer data, as well as content like articles and pages. This query acts as the public, top-level type from which all queries must start.

Use individual queries like {{:https://shopify.dev/docs/api/storefront/current/queries/product} [product]} or {{:https://shopify.dev/docs/api/storefront/current/queries/collection} [collection]} to fetch specific resources by ID or handle. Use plural queries like {{:https://shopify.dev/docs/api/storefront/current/queries/products} [products]} or {{:https://shopify.dev/docs/api/storefront/current/queries/collections} [collections]} to retrieve paginated lists with optional filtering and sorting. The {{:https://shopify.dev/docs/api/storefront/current/queries/search} [search]} and {{:https://shopify.dev/docs/api/storefront/current/queries/predictiveSearch} [predictiveSearch]} queries enable storefront search functionality.

Explore queries interactively with the {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/api-exploration} GraphiQL explorer and sample query kit}. *)

open Graphql_select
include Graphql_select.Query

(** Returns an {{:https://shopify.dev/docs/api/storefront/current/objects/Article} [Article]} by its ID. Each article belongs to a {{:https://shopify.dev/docs/api/storefront/current/objects/Blog} [Blog]} and includes content in both plain text and HTML formats, {{:https://shopify.dev/docs/api/storefront/current/objects/ArticleAuthor} [ArticleAuthor]} information, {{:https://shopify.dev/docs/api/storefront/current/objects/Comment} [Comment]} objects, tags, and {{:https://shopify.dev/docs/api/storefront/current/objects/SEO} [SEO]} data.

{ul
 {- [id]: The ID of the [Article].}} *)
let article ~id (sel : ('a, Types.article) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "article" "Article" Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** Returns a paginated list of {{:https://shopify.dev/docs/api/storefront/current/objects/Article} [Article]} objects from the shop's {{:https://shopify.dev/docs/api/storefront/current/objects/Blog} [Blog]} objects. Each article is a blog post containing content, author information, tags, and optional images.

Use the [query] argument to filter results by author, blog title, tags, or date fields. Sort results using the [sortKey] argument and reverse them with the [reverse] argument.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [query]: Apply one or multiple filters to the query. | name | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | | author | | blog_title | | created_at | | tag | | tag_not | | updated_at | Refer to the detailed {{:https://shopify.dev/api/usage/search-syntax} search syntax} for more information about using filters.}} *)
let articles ?first ?after ?last ?before ?reverse ?sort_key ?query
    (sel : ('a, Types.article_connection) Selection.t) :
    ('a, Types.query) Selection.t =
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

(** Retrieves a {{:https://shopify.dev/docs/api/storefront/current/objects/Blog} [Blog]} by its handle or ID. A blog organizes {{:https://shopify.dev/docs/api/storefront/current/objects/Article} [Article]} objects for the online store and includes author information, {{:https://shopify.dev/docs/api/storefront/current/objects/SEO} [SEO]} settings, and custom {{:https://shopify.dev/docs/api/storefront/current/objects/Metafield} [Metafield]} objects.

{ul
 {- [handle]: The handle of the [Blog].}
 {- [id]: The ID of the [Blog].}} *)
let blog ?handle ?id (sel : ('a, Types.blog) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "blog" "Blog" Field.named
    ~args:
      [
        Field.opt "handle" "String" Jsont.string handle;
        Field.opt "id" "ID" Id.jsont id;
      ]
    sel

include (
  struct
    let blog_by_handle ~handle (sel : ('a, Types.blog) Selection.t) :
        ('a option, Types.query) Selection.t =
      Field.obj "blogByHandle" "Blog" Field.named
        ~args:[ Field.arg "handle" "String!" Jsont.string handle ]
        sel
  end :
    sig
      val blog_by_handle :
        handle:string ->
        ('a, Types.blog) Selection.t ->
        ('a option, Types.query) Selection.t
      [@@ocaml.deprecated "Use `blog` instead."]
      (** Retrieves a {{:https://shopify.dev/docs/api/storefront/current/objects/Blog} [Blog]} by its handle. A blog organizes {{:https://shopify.dev/docs/api/storefront/current/objects/Article} [Article]} objects for the online store and includes author information, {{:https://shopify.dev/docs/api/storefront/current/objects/SEO} [SEO]} settings, and custom {{:https://shopify.dev/docs/api/storefront/current/objects/Metafield} [Metafield]} objects.

{ul
 {- [handle]: The handle of the blog.}} *)
    end)

(** Returns a paginated list of the shop's {{:https://shopify.dev/docs/api/storefront/current/objects/Blog} [Blog]} objects. Each blog serves as a container for {{:https://shopify.dev/docs/api/storefront/current/objects/Article} [Article]} objects.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [query]: Apply one or multiple filters to the query. | name | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | | created_at | | handle | | title | | updated_at | Refer to the detailed {{:https://shopify.dev/api/usage/search-syntax} search syntax} for more information about using filters.}} *)
let blogs ?first ?after ?last ?before ?reverse ?sort_key ?query
    (sel : ('a, Types.blog_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "blogs" "BlogConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "BlogSortKeys" Blog_sort_keys.jsont sort_key;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** Returns a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} [Cart]} by its ID. The cart contains the merchandise lines a buyer intends to purchase, along with estimated costs, applied discounts, gift cards, and delivery options.

Use the {{:https://shopify.dev/docs/api/storefront/latest/queries/cart#returns-Cart.fields.checkoutUrl} [checkoutUrl]} field to redirect buyers to Shopify's web checkout when they're ready to complete their purchase. For more information, refer to {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/cart/manage} Manage a cart with the Storefront API}.

{ul
 {- [id]: The ID of the cart.}} *)
let cart ~id (sel : ('a, Types.cart) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "cart" "Cart" Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** A poll for the status of the cart checkout completion and order creation.

{ul
 {- [attempt_id]: The ID of the attempt.}} *)
let cart_completion_attempt ~attempt_id
    (sel : ('a, Types.cart_completion_attempt_result) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "cartCompletionAttempt" "CartCompletionAttemptResult" Field.named
    ~args:[ Field.arg "attemptId" "String!" Jsont.string attempt_id ]
    sel

(** Retrieves a single {{:https://shopify.dev/docs/api/storefront/current/objects/Collection} [Collection]} by its ID or handle. Use the {{:https://shopify.dev/docs/api/storefront/current/objects/Collection#field-Collection.fields.products} [products]} field to access items in the collection.

{ul
 {- [id]: The ID of the [Collection].}
 {- [handle]: The handle of the [Collection].}} *)
let collection ?id ?handle (sel : ('a, Types.collection) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "collection" "Collection" Field.named
    ~args:
      [
        Field.opt "id" "ID" Id.jsont id;
        Field.opt "handle" "String" Jsont.string handle;
      ]
    sel

include (
  struct
    let collection_by_handle ~handle (sel : ('a, Types.collection) Selection.t)
        : ('a option, Types.query) Selection.t =
      Field.obj "collectionByHandle" "Collection" Field.named
        ~args:[ Field.arg "handle" "String!" Jsont.string handle ]
        sel
  end :
    sig
      val collection_by_handle :
        handle:string ->
        ('a, Types.collection) Selection.t ->
        ('a option, Types.query) Selection.t
      [@@ocaml.deprecated "Use `collection` instead."]
      (** Retrieves a {{:https://shopify.dev/docs/api/storefront/current/objects/Collection} [Collection]} by its URL-friendly handle. Handles are automatically generated from collection titles but merchants can customize them.

{ul
 {- [handle]: The handle of the collection.}} *)
    end)

(** Returns a paginated list of the shop's {{:https://shopify.dev/docs/api/storefront/current/objects/Collection} collections}. Each [Collection] object includes a nested connection to its {{:https://shopify.dev/docs/api/storefront/current/objects/Collection#field-Collection.fields.products} products}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [query]: Apply one or multiple filters to the query. | name | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | | collection_type | | title | | updated_at | Refer to the detailed {{:https://shopify.dev/api/usage/search-syntax} search syntax} for more information about using filters.}} *)
let collections ?first ?after ?last ?before ?reverse ?sort_key ?query
    (sel : ('a, Types.collection_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "collections" "CollectionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "CollectionSortKeys" Collection_sort_keys.jsont
          sort_key;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** Retrieves the {{:https://shopify.dev/docs/api/storefront/current/objects/Customer} [Customer]} associated with the provided access token. Use the {{:https://shopify.dev/docs/api/storefront/current/mutations/customerAccessTokenCreate} [customerAccessTokenCreate]} mutation to obtain an access token using legacy customer account authentication (email and password).

The returned customer includes data such as contact information, {{:https://shopify.dev/docs/api/storefront/current/objects/MailingAddress} addresses}, {{:https://shopify.dev/docs/api/storefront/current/objects/Order} orders}, and {{:https://shopify.dev/docs/apps/build/custom-data} custom data} associated with the customer.

{ul
 {- [customer_access_token]: The customer access token.}} *)
let customer ~customer_access_token (sel : ('a, Types.customer) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "customer" "Customer" Field.named
    ~args:
      [
        Field.arg "customerAccessToken" "String!" Jsont.string
          customer_access_token;
      ]
    sel

(** Returns the shop's localization settings. Use this query to build {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/markets} country and language selectors} for your storefront.

The {{:https://shopify.dev/docs/api/storefront/latest/queries/localization#returns-Localization.fields.country} [country]} and {{:https://shopify.dev/docs/api/storefront/latest/queries/localization#returns-Localization.fields.language} [language]} fields reflect the active localized experience. To change the context, use the {{:https://shopify.dev/docs/api/storefront#directives} [@inContext]} directive with your desired country or language code. *)
let localization (sel : ('a, Types.localization) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "localization" "Localization" Field.(non_null named) sel

(** Returns shop locations that support in-store pickup. Use the [near] argument with {{:https://shopify.dev/docs/api/storefront/current/input-objects/GeoCoordinateInput} [GeoCoordinateInput]} to sort results by proximity to the customer's location.

When sorting by distance, set [sortKey] to {{:https://shopify.dev/docs/api/storefront/current/queries/locations#arguments-sortKey.enums.DISTANCE} [DISTANCE]} and provide coordinates using the {{:https://shopify.dev/docs/api/storefront/current/queries/locations#arguments-near} [near]} argument.

Learn more about {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/products-collections/local-pickup} supporting local pickup on storefronts}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [near]: Used to sort results based on proximity to the provided location.}} *)
let locations ?first ?after ?last ?before ?reverse ?sort_key ?near
    (sel : ('a, Types.location_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "locations" "LocationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "LocationSortKeys" Location_sort_keys.jsont sort_key;
        Field.opt "near" "GeoCoordinateInput" Input.jsont
          (near : Types.geo_coordinate_input option);
      ]
    sel

(** Retrieves a {{:https://shopify.dev/docs/api/storefront/current/objects/Menu} [Menu]} by its handle. Menus are {{:https://help.shopify.com/manual/online-store/menus-and-links} hierarchical navigation structures} that merchants configure for their storefront, such as header and footer navigation.

Each menu contains {{:https://shopify.dev/docs/api/storefront/current/objects/MenuItem} [MenuItem]} objects that can nest up to three levels deep, with each item linking to {{:https://shopify.dev/docs/api/storefront/current/objects/Collection} collections}, {{:https://shopify.dev/docs/api/storefront/current/objects/Product} products}, {{:https://shopify.dev/docs/api/storefront/current/objects/Page} pages}, {{:https://shopify.dev/docs/api/storefront/current/objects/Blog} blogs}, or external URLs.

{ul
 {- [handle]: The navigation menu's handle.}} *)
let menu ~handle (sel : ('a, Types.menu) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "menu" "Menu" Field.named
    ~args:[ Field.arg "handle" "String!" Jsont.string handle ]
    sel

(** Retrieves a single {{:https://shopify.dev/docs/api/storefront/current/objects/Metaobject} [Metaobject]} by either its {{:https://shopify.dev/docs/api/storefront/current/queries/metaobject#arguments-id} [global ID]} or its {{:https://shopify.dev/docs/api/storefront/current/queries/metaobject#arguments-handle} [handle]}.

Note: When using the handle, you must also provide the metaobject type because handles are only unique within a type.

{ul
 {- [id]: The ID of the metaobject.}
 {- [handle]: The handle and type of the metaobject.}} *)
let metaobject ?id ?handle (sel : ('a, Types.metaobject) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "metaobject" "Metaobject" Field.named
    ~args:
      [
        Field.opt "id" "ID" Id.jsont id;
        Field.opt "handle" "MetaobjectHandleInput" Input.jsont
          (handle : Types.metaobject_handle_input option);
      ]
    sel

(** Returns a paginated list of {{:https://shopify.dev/docs/api/storefront/current/objects/Metaobject} [Metaobject]} entries for a specific type. Metaobjects are {{:https://shopify.dev/docs/apps/build/metaobjects} custom data structures} that extend Shopify's data model with merchant-defined or app-defined content like size charts, product highlights, or custom sections.

The required [type] argument specifies which metaobject type to retrieve. You can sort results by [id], [updated_at] or [created_at] using the [sortKey] argument.

{ul
 {- [type_]: The type of metaobject to retrieve.}
 {- [sort_key]: The key of a field to sort with. Supports "id", "updated_at" and "created_at".}
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let metaobjects ~type_ ?sort_key ?first ?after ?last ?before ?reverse
    (sel : ('a, Types.metaobject_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "metaobjects" "MetaobjectConnection"
    Field.(non_null named)
    ~args:
      [
        Field.arg "type" "String!" Jsont.string type_;
        Field.opt "sortKey" "String" Jsont.string sort_key;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
      ]
    sel

(** Retrieves any object that implements the {{:https://shopify.dev/docs/api/storefront/current/interfaces/Node} [Node]} interface by its globally-unique ID. Use inline fragments to access type-specific fields on the returned object.

This query follows the {{:https://relay.dev/graphql/objectidentification.htm#sec-Node-Interface} Relay specification} and is commonly used for refetching objects when you have their ID but need updated data.

{ul
 {- [id]: The ID of the Node to return.}} *)
let node ~id (sel : ('a, Types.node) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "node" "Node" Field.named
    ~args:[ Field.arg "id" "ID!" Id.jsont id ]
    sel

(** Retrieves multiple objects by their global IDs in a single request. Any object that implements the {{:https://shopify.dev/docs/api/storefront/current/interfaces/Node} [Node]} interface can be fetched, including {{:https://shopify.dev/docs/api/storefront/current/objects/Product} products}, {{:https://shopify.dev/docs/api/storefront/current/objects/Collection} collections}, and {{:https://shopify.dev/docs/api/storefront/current/objects/Page} pages}.

Use inline fragments to access type-specific fields on the returned objects. The input accepts up to 250 IDs.

{ul
 {- [ids]: The IDs of the Nodes to return.

The input must not contain more than [250] values.}} *)
let nodes ~ids (sel : ('a, Types.node) Selection.t) :
    ('a option list, Types.query) Selection.t =
  Field.obj "nodes" "Node"
    Field.(non_null (list named))
    ~args:[ Field.arg "ids" "[ID!]!" (Jsont.list Id.jsont) ids ]
    sel

(** Retrieves a {{:https://shopify.dev/docs/api/storefront/current/objects/Page} [Page]} by its {{:https://shopify.dev/docs/api/storefront/current/queries/page#arguments-handle} [handle]} or {{:https://shopify.dev/docs/api/storefront/current/queries/page#arguments-id} [id]}. Pages are static content pages that merchants display outside their product catalog, such as "About Us," "Contact," or policy pages.

The returned page includes information such as the {{:https://shopify.dev/docs/api/storefront/current/queries/page#returns-Page.fields.body} HTML body content}, {{:https://shopify.dev/docs/api/storefront/current/objects/SEO} [SEO]} information, and any associated {{:https://shopify.dev/docs/api/storefront/current/objects/Metafield} [Metafield]} objects.

{ul
 {- [handle]: The handle of the [Page].}
 {- [id]: The ID of the [Page].}} *)
let page ?handle ?id (sel : ('a, Types.page) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "page" "Page" Field.named
    ~args:
      [
        Field.opt "handle" "String" Jsont.string handle;
        Field.opt "id" "ID" Id.jsont id;
      ]
    sel

include (
  struct
    let page_by_handle ~handle (sel : ('a, Types.page) Selection.t) :
        ('a option, Types.query) Selection.t =
      Field.obj "pageByHandle" "Page" Field.named
        ~args:[ Field.arg "handle" "String!" Jsont.string handle ]
        sel
  end :
    sig
      val page_by_handle :
        handle:string ->
        ('a, Types.page) Selection.t ->
        ('a option, Types.query) Selection.t
      [@@ocaml.deprecated "Use `page` instead."]
      (** Retrieves a {{:https://shopify.dev/docs/api/storefront/current/objects/Page} [Page]} by its handle.

{ul
 {- [handle]: The handle of the page.}} *)
    end)

(** Returns a paginated list of the shop's content {{:https://shopify.dev/docs/api/storefront/current/objects/Page} pages}. Pages are custom HTML content like "About Us", "Contact", or policy information that merchants display outside their product catalog.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [query]: Apply one or multiple filters to the query. | name | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | | created_at | | handle | | title | | updated_at | Refer to the detailed {{:https://shopify.dev/api/usage/search-syntax} search syntax} for more information about using filters.}} *)
let pages ?first ?after ?last ?before ?reverse ?sort_key ?query
    (sel : ('a, Types.page_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "pages" "PageConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "PageSortKeys" Page_sort_keys.jsont sort_key;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** Settings related to payments. *)
let payment_settings (sel : ('a, Types.payment_settings) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "paymentSettings" "PaymentSettings" Field.(non_null named) sel

(** Returns suggested results as customers type in a search field, enabling type-ahead search experiences. The query matches {{:https://shopify.dev/docs/api/storefront/current/objects/Product} products}, {{:https://shopify.dev/docs/api/storefront/current/objects/Collection} collections}, {{:https://shopify.dev/docs/api/storefront/current/objects/Page} pages}, and {{:https://shopify.dev/docs/api/storefront/current/objects/Article} articles} based on partial search terms, and also provides {{:https://shopify.dev/docs/api/storefront/current/objects/SearchQuerySuggestion} search query suggestions} to help customers refine their search.

You can filter results by resource type and limit the quantity. The {{:https://shopify.dev/docs/api/storefront/current/queries/predictiveSearch#arguments-limitScope} [limitScope]} argument controls whether limits apply across all result types or per type. Use {{:https://shopify.dev/docs/api/storefront/current/queries/predictiveSearch#arguments-unavailableProducts} [unavailableProducts]} to control how out-of-stock products appear in results.

{ul
 {- [limit]: Limits the number of results based on [limit_scope]. The value can range from 1 to 10, and the default is 10.}
 {- [limit_scope]: Decides the distribution of results.}
 {- [query]: The search query.}
 {- [types]: The types of resources to search for.

The input must not contain more than [250] values.}
 {- [unavailable_products]: Specifies how unavailable products are displayed in the search results.}} *)
let predictive_search ?limit ?limit_scope ~query ?types ?unavailable_products
    (sel : ('a, Types.predictive_search_result) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "predictiveSearch" "PredictiveSearchResult" Field.named
    ~args:
      [
        Field.opt "limit" "Int" Scalar.small_int limit;
        Field.opt "limitScope" "PredictiveSearchLimitScope"
          Predictive_search_limit_scope.jsont limit_scope;
        Field.arg "query" "String!" Jsont.string query;
        Field.opt "types" "[PredictiveSearchType!]"
          (Jsont.list Predictive_search_type.jsont)
          types;
        Field.opt "unavailableProducts" "SearchUnavailableProductsType"
          Search_unavailable_products_type.jsont unavailable_products;
      ]
    sel

(** Retrieves a single {{:https://shopify.dev/docs/api/storefront/current/objects/Product} [Product]} by its ID or handle. Use this query to build product detail pages, access variant and pricing information, or fetch product media and {{:https://shopify.dev/docs/api/storefront/current/objects/Metafield} metafields}. See some {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/products-collections/getting-started} examples of querying products}.

{ul
 {- [id]: The ID of the [Product].}
 {- [handle]: The handle of the [Product].}} *)
let product ?id ?handle (sel : ('a, Types.product) Selection.t) :
    ('a option, Types.query) Selection.t =
  Field.obj "product" "Product" Field.named
    ~args:
      [
        Field.opt "id" "ID" Id.jsont id;
        Field.opt "handle" "String" Jsont.string handle;
      ]
    sel

include (
  struct
    let product_by_handle ~handle (sel : ('a, Types.product) Selection.t) :
        ('a option, Types.query) Selection.t =
      Field.obj "productByHandle" "Product" Field.named
        ~args:[ Field.arg "handle" "String!" Jsont.string handle ]
        sel
  end :
    sig
      val product_by_handle :
        handle:string ->
        ('a, Types.product) Selection.t ->
        ('a option, Types.query) Selection.t
      [@@ocaml.deprecated "Use `product` instead."]
      (** Retrieves a {{:https://shopify.dev/docs/api/storefront/current/objects/Product} [Product]} by its handle. The handle is a URL-friendly identifier that's automatically generated from the product's title. If no product exists with the specified handle, returns [null].

{ul
 {- [handle]: A unique, human-readable string of the product's title. A handle can contain letters, hyphens ([-]), and numbers, but no spaces. The handle is used in the online store URL for the product.}} *)
    end)

(** Returns recommended products for a given product, identified by either ID or handle. Use the {{:https://shopify.dev/docs/api/storefront/current/enums/ProductRecommendationIntent} [intent]} argument to control the recommendation strategy.

Shopify {{:https://shopify.dev/docs/storefronts/themes/product-merchandising/recommendations} auto-generates related recommendations} based on sales data, product descriptions, and collection relationships. Complementary recommendations require {{:https://help.shopify.com/manual/online-store/storefront-search/search-and-discovery-recommendations} manual configuration} through the Shopify Search & Discovery app. Returns up to ten {{:https://shopify.dev/docs/api/storefront/current/objects/Product} [Product]} objects.

{ul
 {- [product_id]: The id of the product.}
 {- [product_handle]: The handle of the product.}
 {- [intent]: The recommendation intent that is used to generate product recommendations. You can use intent to generate product recommendations on various pages across the channels, according to different strategies.}} *)
let product_recommendations ?product_id ?product_handle ?intent
    (sel : ('a, Types.product) Selection.t) :
    ('a list option, Types.query) Selection.t =
  Field.obj "productRecommendations" "Product"
    Field.(list (non_null named))
    ~args:
      [
        Field.opt "productId" "ID" Id.jsont product_id;
        Field.opt "productHandle" "String" Jsont.string product_handle;
        Field.opt "intent" "ProductRecommendationIntent"
          Product_recommendation_intent.jsont intent;
      ]
    sel

(** Returns a paginated list of all tags that have been added to {{:https://shopify.dev/docs/api/storefront/current/objects/Product} products} in the shop. Useful for building tag-based product filtering or navigation in a storefront.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}} *)
let product_tags ~first (sel : ('a, Types.string_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "productTags" "StringConnection"
    Field.(non_null named)
    ~args:[ Field.arg "first" "Int!" Scalar.small_int first ]
    sel

(** Returns a list of product types from the shop's {{:https://shopify.dev/docs/api/storefront/current/objects/Product} [Product]} objects that are published to your app. Use this query to build {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/products-collections/filter-products} filtering interfaces} or navigation menus based on product categorization.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}} *)
let product_types ~first (sel : ('a, Types.string_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "productTypes" "StringConnection"
    Field.(non_null named)
    ~args:[ Field.arg "first" "Int!" Scalar.small_int first ]
    sel

(** Returns a paginated list of the shop's {{:https://shopify.dev/docs/api/storefront/current/objects/Product} products}.

For full-text storefront search, use the {{:https://shopify.dev/docs/api/storefront/current/queries/search} [search]} query instead.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [query]: You can apply one or multiple filters to a query. | name | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | | available_for_sale | Filter by products that have at least one product variant available for sale. | | created_at | Filter by the date and time when the product was created. | | | - [created_at:>'2020-10-21T23:39:20Z']<br/> - [created_at:<now]<br/> - [created_at:<=2024] | | product_type | Filter by a comma-separated list of {{:https://help.shopify.com/en/manual/products/details/product-type} product types}. | | | [product_type:snowboard] | | tag | Filter products by the product {{:https://shopify.dev/docs/api/storefront/latest/objects/Product#field-tags} [tags]} field. | | | [tag:my_tag] | | tag_not | Filter by products that don't have the specified product {{:https://shopify.dev/docs/api/storefront/latest/objects/Product#field-tags} tags}. | | | [tag_not:my_tag] | | title | Filter by the product {{:https://shopify.dev/docs/api/storefront/latest/objects/Product#field-title} [title]} field. | | | [title:The Minimal Snowboard] | | updated_at | Filter by the date and time when the product was last updated. | | | - [updated_at:>'2020-10-21T23:39:20Z']<br/> - [updated_at:<now]<br/> - [updated_at:<=2024] | | variants.price | Filter by the price of the product's variants. | | vendor | Filter by the product {{:https://shopify.dev/docs/api/storefront/latest/objects/Product#field-vendor} [vendor]} field. | | | - [vendor:Snowdevil]<br/> - [vendor:Snowdevil OR vendor:Icedevil] | Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let products ?first ?after ?last ?before ?reverse ?sort_key ?query
    (sel : ('a, Types.product_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "products" "ProductConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "ProductSortKeys" Product_sort_keys.jsont sort_key;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** Returns all public Storefront {{:https://shopify.dev/docs/api/storefront/current/objects/ApiVersion} API versions}, including supported, release candidate, and unstable versions. *)
let public_api_versions (sel : ('a, Types.api_version) Selection.t) :
    ('a list, Types.query) Selection.t =
  Field.obj "publicApiVersions" "ApiVersion"
    Field.(non_null (list (non_null named)))
    sel

(** Returns paginated search results for {{:https://shopify.dev/docs/api/storefront/current/objects/Product} [Product]}, {{:https://shopify.dev/docs/api/storefront/current/objects/Page} [Page]}, and {{:https://shopify.dev/docs/api/storefront/current/objects/Article} [Article]} resources based on a query string. Results are sorted by relevance by default.

The response includes the total result count and available product filters for building {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/products-collections/filter-products} faceted search interfaces}. A search returns up to 1,000 results. When product results are included, a search returns up to 2 pages or articles, on the first page of results only. To get more pages and articles, run a separate search with [types: [PAGE, ARTICLE]]. Product results match partial words automatically. For page and article results, use the {{:https://shopify.dev/docs/api/storefront/current/enums/SearchPrefixQueryType} [prefix]} argument to match partial words on the last search term, so that a query like "winter snow" can match pages that contain "snowboard" or "snowshoe".

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [query]: The search query.}
 {- [prefix]: For page and article results, specifies whether to match partial words on the last search term. Product results match partial words automatically.}
 {- [product_filters]: Returns a subset of products matching all product filters.

The input must not contain more than [250] values.}
 {- [types]: The types of resources to search for.

The input must not contain more than [250] values.}
 {- [unavailable_products]: Specifies how unavailable products or variants are displayed in the search results.}} *)
let search ?first ?after ?last ?before ?reverse ?sort_key ~query ?prefix
    ?product_filters ?types ?unavailable_products
    (sel : ('a, Types.search_result_item_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "search" "SearchResultItemConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "sortKey" "SearchSortKeys" Search_sort_keys.jsont sort_key;
        Field.arg "query" "String!" Jsont.string query;
        Field.opt "prefix" "SearchPrefixQueryType"
          Search_prefix_query_type.jsont prefix;
        Field.opt "productFilters" "[ProductFilter!]" (Jsont.list Input.jsont)
          (product_filters : Types.product_filter list option);
        Field.opt "types" "[SearchType!]" (Jsont.list Search_type.jsont) types;
        Field.opt "unavailableProducts" "SearchUnavailableProductsType"
          Search_unavailable_products_type.jsont unavailable_products;
      ]
    sel

(** Returns the {{:https://shopify.dev/docs/api/storefront/current/objects/Shop} [Shop]} associated with the storefront access token. The [Shop] object provides general store information such as the shop name, description, and primary domain.

Use this query to access data like store policies, {{:https://shopify.dev/docs/api/storefront/current/objects/PaymentSettings} [PaymentSettings]}, {{:https://shopify.dev/docs/api/storefront/current/objects/Brand} [Brand]} configuration, and shipping destinations. It also exposes {{:https://shopify.dev/docs/api/storefront/current/objects/ShopPayInstallmentsPricing} [ShopPayInstallmentsPricing]} and {{:https://shopify.dev/docs/api/storefront/current/objects/SocialLoginProvider} [SocialLoginProvider]} options for customer accounts. *)
let shop (sel : ('a, Types.shop) Selection.t) : ('a, Types.query) Selection.t =
  Field.obj "shop" "Shop" Field.(non_null named) sel

(** Returns sitemap data for a specific resource type, enabling headless storefronts to generate XML sitemaps for search engine optimization. The query provides a page count and paginated access to resources like {{:https://shopify.dev/docs/api/storefront/current/objects/Product} [Product]}, {{:https://shopify.dev/docs/api/storefront/current/objects/Collection} [Collection]}, {{:https://shopify.dev/docs/api/storefront/current/objects/Page} [Page]}, and {{:https://shopify.dev/docs/api/storefront/current/objects/Blog} [Blog]} objects.

When paginating through resources, the number of items per page varies from 0 to 250, and empty pages can occur without indicating the end of results. Always check {{:https://shopify.dev/docs/api/storefront/current/objects/PaginatedSitemapResources#field-PaginatedSitemapResources.fields.hasNextPage} [hasNextPage]} to determine if more pages are available. Requests for sitemap resources might be throttled; see {{:https://shopify.dev/docs/api/storefront/current/objects/Sitemap#field-Sitemap.fields.resources} [resources]} for how throttled requests are reported.

{ul
 {- [type_]: The type of the resource for the sitemap.}} *)
let sitemap ~type_ (sel : ('a, Types.sitemap) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "sitemap" "Sitemap"
    Field.(non_null named)
    ~args:[ Field.arg "type" "SitemapType!" Sitemap_type.jsont type_ ]
    sel

(** Returns a paginated list of {{:https://shopify.dev/docs/api/storefront/current/objects/UrlRedirect} [UrlRedirect]} objects configured for the shop. Each redirect maps an old path to a target location.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [last]: Returns up to the last [n] elements from the list.}
 {- [before]: Returns the elements that come before the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [query]: Apply one or multiple filters to the query. | name | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | | created_at | | path | | target | Refer to the detailed {{:https://shopify.dev/api/usage/search-syntax} search syntax} for more information about using filters.}} *)
let url_redirects ?first ?after ?last ?before ?reverse ?query
    (sel : ('a, Types.url_redirect_connection) Selection.t) :
    ('a, Types.query) Selection.t =
  Field.obj "urlRedirects" "UrlRedirectConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "reverse" "Boolean" Jsont.bool reverse;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** [articles] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [query]: Apply one or multiple filters to the query. | name | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | | author | | blog_title | | created_at | | tag | | tag_not | | updated_at | Refer to the detailed {{:https://shopify.dev/api/usage/search-syntax} search syntax} for more information about using filters.}} *)
let articles_paged ?first ?after ?reverse ?sort_key ?query
    (sel : ('a, Types.article) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      articles ?first ?after ?reverse ?sort_key ?query (Connection.page sel))
    after

(** [blogs] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [query]: Apply one or multiple filters to the query. | name | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | | created_at | | handle | | title | | updated_at | Refer to the detailed {{:https://shopify.dev/api/usage/search-syntax} search syntax} for more information about using filters.}} *)
let blogs_paged ?first ?after ?reverse ?sort_key ?query
    (sel : ('a, Types.blog) Selection.t) : ('a Page.t, Types.query) Selection.t
    =
  Page.root
    (fun after ->
      blogs ?first ?after ?reverse ?sort_key ?query (Connection.page sel))
    after

(** [collections] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [query]: Apply one or multiple filters to the query. | name | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | | collection_type | | title | | updated_at | Refer to the detailed {{:https://shopify.dev/api/usage/search-syntax} search syntax} for more information about using filters.}} *)
let collections_paged ?first ?after ?reverse ?sort_key ?query
    (sel : ('a, Types.collection) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      collections ?first ?after ?reverse ?sort_key ?query (Connection.page sel))
    after

(** [locations] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [near]: Used to sort results based on proximity to the provided location.}} *)
let locations_paged ?first ?after ?reverse ?sort_key ?near
    (sel : ('a, Types.location) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      locations ?first ?after ?reverse ?sort_key ?near (Connection.page sel))
    after

(** [metaobjects] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [type_]: The type of metaobject to retrieve.}
 {- [sort_key]: The key of a field to sort with. Supports "id", "updated_at" and "created_at".}
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}} *)
let metaobjects_paged ~type_ ?sort_key ?first ?after ?reverse
    (sel : ('a, Types.metaobject) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      metaobjects ~type_ ?sort_key ?first ?after ?reverse (Connection.page sel))
    after

(** [pages] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [query]: Apply one or multiple filters to the query. | name | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | | created_at | | handle | | title | | updated_at | Refer to the detailed {{:https://shopify.dev/api/usage/search-syntax} search syntax} for more information about using filters.}} *)
let pages_paged ?first ?after ?reverse ?sort_key ?query
    (sel : ('a, Types.page) Selection.t) : ('a Page.t, Types.query) Selection.t
    =
  Page.root
    (fun after ->
      pages ?first ?after ?reverse ?sort_key ?query (Connection.page sel))
    after

(** [products] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [query]: You can apply one or multiple filters to a query. | name | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | | available_for_sale | Filter by products that have at least one product variant available for sale. | | created_at | Filter by the date and time when the product was created. | | | - [created_at:>'2020-10-21T23:39:20Z']<br/> - [created_at:<now]<br/> - [created_at:<=2024] | | product_type | Filter by a comma-separated list of {{:https://help.shopify.com/en/manual/products/details/product-type} product types}. | | | [product_type:snowboard] | | tag | Filter products by the product {{:https://shopify.dev/docs/api/storefront/latest/objects/Product#field-tags} [tags]} field. | | | [tag:my_tag] | | tag_not | Filter by products that don't have the specified product {{:https://shopify.dev/docs/api/storefront/latest/objects/Product#field-tags} tags}. | | | [tag_not:my_tag] | | title | Filter by the product {{:https://shopify.dev/docs/api/storefront/latest/objects/Product#field-title} [title]} field. | | | [title:The Minimal Snowboard] | | updated_at | Filter by the date and time when the product was last updated. | | | - [updated_at:>'2020-10-21T23:39:20Z']<br/> - [updated_at:<now]<br/> - [updated_at:<=2024] | | variants.price | Filter by the price of the product's variants. | | vendor | Filter by the product {{:https://shopify.dev/docs/api/storefront/latest/objects/Product#field-vendor} [vendor]} field. | | | - [vendor:Snowdevil]<br/> - [vendor:Snowdevil OR vendor:Icedevil] | Learn more about {{:https://shopify.dev/api/usage/search-syntax} Shopify API search syntax}.}} *)
let products_paged ?first ?after ?reverse ?sort_key ?query
    (sel : ('a, Types.product) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      products ?first ?after ?reverse ?sort_key ?query (Connection.page sel))
    after

(** [search] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [sort_key]: Sort the underlying list by the given key.}
 {- [query]: The search query.}
 {- [prefix]: For page and article results, specifies whether to match partial words on the last search term. Product results match partial words automatically.}
 {- [product_filters]: Returns a subset of products matching all product filters.

The input must not contain more than [250] values.}
 {- [types]: The types of resources to search for.

The input must not contain more than [250] values.}
 {- [unavailable_products]: Specifies how unavailable products or variants are displayed in the search results.}} *)
let search_paged ?first ?after ?reverse ?sort_key ~query ?prefix
    ?product_filters ?types ?unavailable_products
    (sel : ('a, Types.search_result_item) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      search ?first ?after ?reverse ?sort_key ~query ?prefix ?product_filters
        ?types ?unavailable_products (Connection.page sel))
    after

(** [url_redirects] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [first]: Returns up to the first [n] elements from the list.}
 {- [after]: Returns the elements that come after the specified cursor.}
 {- [reverse]: Reverse the order of the underlying list.}
 {- [query]: Apply one or multiple filters to the query. | name | description | acceptable_values | default_value | example_use | | ---- | ---- | ---- | ---- | ---- | | created_at | | path | | target | Refer to the detailed {{:https://shopify.dev/api/usage/search-syntax} search syntax} for more information about using filters.}} *)
let url_redirects_paged ?first ?after ?reverse ?query
    (sel : ('a, Types.url_redirect) Selection.t) :
    ('a Page.t, Types.query) Selection.t =
  Page.root
    (fun after ->
      url_redirects ?first ?after ?reverse ?query (Connection.page sel))
    after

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
