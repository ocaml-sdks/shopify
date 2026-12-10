(** The enum [WebhookSubscriptionFormat].

The supported formats for webhook subscriptions. *)

type t = Types.webhook_subscription_format

let to_string : t -> string = function
  | `JSON -> "JSON"
  | `XML -> "XML"
  | `Unknown s -> s

let of_string : string -> t = function
  | "JSON" -> `JSON
  | "XML" -> `XML
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"WebhookSubscriptionFormat" ~dec:of_string ~enc:to_string
         Jsont.string))
