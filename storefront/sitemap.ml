(** The object type [Sitemap].

Contains all fields required to generate sitemaps. *)

open Graphql_select

type t = Types.sitemap

(** The number of sitemap's pages for a given type. *)
let pages_count (sel : ('a, Types.count) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "pagesCount" "Count" Field.named sel

(** A list of sitemap's resources for a given type.

Important Notes:

{ul
{- The number of items per page varies from 0 to 250.}
{- Empty pages (0 items) may occur and do not necessarily indicate the end of results.}
{- Always check [hasNextPage] to determine if more pages are available.}}

Requests for sitemap resources might be throttled. When a request is throttled, [resources] returns [null] with an error whose [extensions.code] is [THROTTLED], and the HTTP status is still 200. To detect throttling, check [extensions.code] rather than the error message. Treat a throttled page as failed rather than empty, and retry later.

{ul
 {- [page]: The page number to fetch.}} *)
let resources ~page (sel : ('a, Types.paginated_sitemap_resources) Selection.t)
    : ('a option, t) Selection.t =
  Field.obj "resources" "PaginatedSitemapResources" Field.named
    ~args:[ Field.arg "page" "Int!" Scalar.small_int page ]
    sel
