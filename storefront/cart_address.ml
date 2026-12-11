(** The union [CartAddress].

A delivery address of the buyer that is interacting with the cart. *)

open Graphql_select

type t = Types.cart_address

(** [on_cart_delivery_address sel] is [sel] on the objects of type [CartDeliveryAddress], and [None] on the others. *)
let on_cart_delivery_address
    (sel : ('a, Types.cart_delivery_address) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CartDeliveryAddress" [ "CartDeliveryAddress" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(cart_delivery_address :
       ('a, Types.cart_delivery_address) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "CartDeliveryAddress" [ "CartDeliveryAddress" ])
        cart_delivery_address;
    ]
