(** The union [Merchandise].

A {{:https://shopify.dev/docs/api/storefront/current/objects/ProductVariant} [ProductVariant]} that a buyer intends to purchase at checkout. *)

open Graphql_select

type t = Types.merchandise

(** [on_product_variant sel] is [sel] on the objects of type [ProductVariant], and [None] on the others. *)
let on_product_variant (sel : ('a, Types.product_variant) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProductVariant" [ "ProductVariant" ] sel

(** [on_has_metafields sel] is [sel] on the objects that implement [HasMetafields], and [None] on the others. *)
let on_has_metafields (sel : ('a, Types.has_metafields) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "HasMetafields" [ "ProductVariant" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node" [ "ProductVariant" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(product_variant : ('a, Types.product_variant) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "ProductVariant" [ "ProductVariant" ])
        product_variant;
    ]
