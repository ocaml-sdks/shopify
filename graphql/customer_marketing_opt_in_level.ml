(** The enum [CustomerMarketingOptInLevel].

The possible values for the marketing subscription opt-in level enabled at the time the customer consented to receive marketing information.

The levels are defined by {{:https://www.m3aawg.org/sites/maawg/files/news/M3AAWG_Senders_BCP_Ver3-2015-02.pdf} the M3AAWG best practices guideline document}.

{ul
 {- [`SINGLE_OPT_IN]: After providing their information, the customer receives marketing information without any intermediate steps.}
 {- [`CONFIRMED_OPT_IN]: After providing their information, the customer receives a confirmation and is required to perform an intermediate step before receiving marketing information.}
 {- [`UNKNOWN]: The customer receives marketing information but how they were opted in is unknown.}} *)

type t = Types.customer_marketing_opt_in_level

let to_string : t -> string = function
  | `SINGLE_OPT_IN -> "SINGLE_OPT_IN"
  | `CONFIRMED_OPT_IN -> "CONFIRMED_OPT_IN"
  | `UNKNOWN -> "UNKNOWN"
  | `Unknown s -> s

let of_string : string -> t = function
  | "SINGLE_OPT_IN" -> `SINGLE_OPT_IN
  | "CONFIRMED_OPT_IN" -> `CONFIRMED_OPT_IN
  | "UNKNOWN" -> `UNKNOWN
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CustomerMarketingOptInLevel" ~dec:of_string
         ~enc:to_string Jsont.string))
