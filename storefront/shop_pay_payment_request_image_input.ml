(** The input object [ShopPayPaymentRequestImageInput].

The input fields to create an image for a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_image_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~url () |> clear_alt]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [url]: The source URL of the image.}
 {- [alt]: The alt text of the image.}} *)
let make ~url ?alt () : t =
  Input.make
    [ Input.field "url" Jsont.string url; Input.opt "alt" Jsont.string alt ]

(** [clear_alt t] is [t] with the field [alt] set to [null], whatever [make] gave it. This is not the same as leaving [~alt] out of [make]: see {!make}. *)
let clear_alt (t : t) : t = Input.clear "alt" t
