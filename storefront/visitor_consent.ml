(** The input object [VisitorConsent].

The visitor's consent to data processing purposes for the shop. true means accepting the purposes, false means declining them, and null means that the visitor didn't express a preference. *)

open Graphql_select

type t = Types.visitor_consent

(** [make ()] is the input object with the fields given.

{ul
 {- [preferences]: The visitor accepts or rejects the preferences data processing purpose.}
 {- [analytics]: The visitor accepts or rejects the analytics data processing purpose.}
 {- [marketing]: The visitor accepts or rejects the first and third party marketing data processing purposes.}
 {- [sale_of_data]: The visitor accepts or rejects the sale or sharing of their data with third parties.}} *)
let make ?preferences ?analytics ?marketing ?sale_of_data () : t =
  Input.make
    [
      Input.opt "preferences" Jsont.bool preferences;
      Input.opt "analytics" Jsont.bool analytics;
      Input.opt "marketing" Jsont.bool marketing;
      Input.opt "saleOfData" Jsont.bool sale_of_data;
    ]

(** [clear_preferences t] is [t] with [preferences] set to [null]. *)
let clear_preferences (t : t) : t = Input.clear "preferences" t

(** [clear_analytics t] is [t] with [analytics] set to [null]. *)
let clear_analytics (t : t) : t = Input.clear "analytics" t

(** [clear_marketing t] is [t] with [marketing] set to [null]. *)
let clear_marketing (t : t) : t = Input.clear "marketing" t

(** [clear_sale_of_data t] is [t] with [saleOfData] set to [null]. *)
let clear_sale_of_data (t : t) : t = Input.clear "saleOfData" t
