(** The enum [ProductRecommendationIntent].

The recommendation intent that is used to generate product recommendations. You can use intent to generate product recommendations according to different strategies.

{ul
 {- [`RELATED]: Offer customers a mix of products that are similar or complementary to a product for which recommendations are to be fetched. An example is substitutable products that display in a You may also like section.}
 {- [`COMPLEMENTARY]: Offer customers products that are complementary to a product for which recommendations are to be fetched. An example is add-on products that display in a Pair it with section.}} *)

type t = Types.product_recommendation_intent

let to_string : t -> string = function
  | `RELATED -> "RELATED"
  | `COMPLEMENTARY -> "COMPLEMENTARY"
  | `Unknown s -> s

let of_string : string -> t = function
  | "RELATED" -> `RELATED
  | "COMPLEMENTARY" -> `COMPLEMENTARY
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProductRecommendationIntent" ~dec:of_string
         ~enc:to_string Jsont.string))
