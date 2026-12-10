(** The enum [ProductVariantInventoryPolicy].

The valid values for the inventory policy of a product variant once it is out of stock.

{ul
 {- [`DENY]: Customers can't buy this product variant after it's out of stock.}
 {- [`CONTINUE]: Customers can buy this product variant after it's out of stock.}} *)

type t = Types.product_variant_inventory_policy

let to_string : t -> string = function
  | `DENY -> "DENY"
  | `CONTINUE -> "CONTINUE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "DENY" -> `DENY
  | "CONTINUE" -> `CONTINUE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProductVariantInventoryPolicy" ~dec:of_string
         ~enc:to_string Jsont.string))
