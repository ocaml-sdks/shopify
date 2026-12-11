(** The union [DeliveryAddress].

A delivery address of the buyer that is interacting with the cart. *)

open Graphql_select

type t = Types.delivery_address

(** [on_mailing_address sel] is [sel] on the objects of type [MailingAddress], and [None] on the others. *)
let on_mailing_address (sel : ('a, Types.mailing_address) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MailingAddress" [ "MailingAddress" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node" [ "MailingAddress" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(mailing_address : ('a, Types.mailing_address) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "MailingAddress" [ "MailingAddress" ])
        mailing_address;
    ]
