(** The input object [ShopPayPaymentRequestImageInput].

The input fields to create an image for a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_image_input

(** [make ()] is the input object with the fields given.

{ul
 {- [url]: The source URL of the image.}
 {- [alt]: The alt text of the image.}} *)
let make ~url ?alt () : t =
  Input.make
    [ Input.field "url" Jsont.string url; Input.opt "alt" Jsont.string alt ]

(** [clear_alt t] is [t] with [alt] set to [null]. *)
let clear_alt (t : t) : t = Input.clear "alt" t
