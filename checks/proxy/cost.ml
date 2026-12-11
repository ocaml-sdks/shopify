(* checks/proxy/cost.exe: typed queries of the Admin API, each with the
   cost that Graphql_select.Cost.shopify estimates and its request body,
   one to a line, for run.sh to send to the public proxy of Shopify's
   documentation and compare with the cost that Shopify reports. *)

module S = Shopify_graphql
module C = Graphql_select.Connection
open Graphql_select.Selection

let rule = Graphql_select.Cost.shopify ()

let show name q =
  let body = Graphql_select.Request.to_json (Graphql_select.Query.request q) in
  let s =
    match Jsont_bytesrw.encode_string Jsont.json body with
    | Ok s -> s
    | Error e -> failwith e
  in
  Printf.printf "%s\t%d\t%s\n" name (Graphql_select.Cost.estimate rule q) s

let product =
  let+ t = S.Product.title
  and+ h = S.Product.handle
  and+ s = S.Product.status in
  (t, h, s)

let () =
  show "shop"
    (S.Query.shop
       (let+ n = S.Shop.name
        and+ a = S.Shop.plan S.Shop_plan.public_display_name in
        (n, a)));
  show "products 10" (S.Query.products ~first:10 (C.nodes product));
  show "products 50 + featuredMedia + seo"
    (S.Query.products ~first:50
       (C.nodes
          (let+ p = product
           and+ m =
             S.Product.featured_media
               (S.Media.preview S.Media_preview_image.status)
           and+ s = S.Product.seo S.Seo.title in
           (p, m, s))));
  show "products 20, variants 10"
    (S.Query.products ~first:20
       (C.nodes
          (let+ p = product
           and+ v =
             S.Product.variants ~first:10
               (C.nodes
                  (let+ t = S.Product_variant.title
                   and+ p = S.Product_variant.price in
                   (t, p)))
           in
           (p, v))));
  show "collections 5, products 25, variants 5"
    (S.Query.collections ~first:5
       (C.nodes
          (let+ t = S.Collection.title
           and+ p =
             S.Collection.products ~first:25
               (C.nodes
                  (let+ p = product
                   and+ v =
                     S.Product.variants ~first:5 (C.nodes S.Product_variant.sku)
                   in
                   (p, v)))
           in
           (t, p))));
  show "product lookup x3"
    (S.Product.lookup product
       (List.map Graphql_select.Id.of_string
          [
            "gid://shopify/Product/1";
            "gid://shopify/Product/2";
            "gid://shopify/Product/3";
          ]));
  show "node, a product or a collection's products"
    (S.Query.node
       ~id:(Graphql_select.Id.of_string "gid://shopify/Product/1")
       (let+ p = S.Node.on_product (S.Product.seo S.Seo.title)
        and+ c =
          S.Node.on_collection
            (S.Collection.products ~first:10 (C.nodes S.Product.title))
        in
        (p, c)));
  show "two roots"
    (let+ a = S.Query.products ~first:10 (C.nodes S.Product.id)
     and+ b = S.Query.collections ~first:3 (C.nodes S.Collection.id) in
     (a, b));
  show "orders 10, line items 20, customer"
    (S.Query.orders ~first:10
       (C.nodes
          (let+ n = S.Order.name
           and+ c = S.Order.customer S.Customer.display_name
           and+ l =
             S.Order.line_items ~first:20
               (C.nodes
                  (let+ t = S.Line_item.title and+ q = S.Line_item.quantity in
                   (t, q)))
           in
           (n, c, l))))
