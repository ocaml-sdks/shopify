(** The object type [PaginatedSitemapResources].

Type for paginating through multiple sitemap's resources. *)

open Graphql_select

type t = Types.paginated_sitemap_resources

(** Whether there are more pages to fetch following the current page. *)
let has_next_page : (bool, t) Selection.t =
  Field.scalar "hasNextPage" "Boolean" Field.(non_null named) Jsont.bool

(** List of sitemap resources for the current page. Note: The number of items varies between 0 and 250 per page. *)
let items (sel : ('a, Types.sitemap_resource_interface) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "items" "SitemapResourceInterface"
    Field.(non_null (list (non_null named)))
    sel
