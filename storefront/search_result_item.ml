(** The union [SearchResultItem].

A search result that matches the search query. *)

open Graphql_select

type t = Types.search_result_item

(** [on_article sel] is [sel] on the objects of type [Article], and [None] on the others. *)
let on_article (sel : ('a, Types.article) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Article" [ "Article" ] sel

(** [on_page sel] is [sel] on the objects of type [Page], and [None] on the others. *)
let on_page (sel : ('a, Types.page) Selection.t) : ('a option, t) Selection.t =
  Field.on "Page" [ "Page" ] sel

(** [on_product sel] is [sel] on the objects of type [Product], and [None] on the others. *)
let on_product (sel : ('a, Types.product) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Product" [ "Product" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(article : ('a, Types.article) Selection.t option)
    ?(page : ('a, Types.page) Selection.t option)
    ?(product : ('a, Types.product) Selection.t option) ~(other : string -> 'a)
    () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map (Field.case "Article" [ "Article" ]) article;
      Option.map (Field.case "Page" [ "Page" ]) page;
      Option.map (Field.case "Product" [ "Product" ]) product;
    ]
