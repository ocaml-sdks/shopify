(** The enum [StagedUploadHttpMethodType].

The possible HTTP methods that can be used when sending a request to upload a file using information from a {{:https://shopify.dev/api/admin-graphql/latest/objects/StagedMediaUploadTarget} StagedMediaUploadTarget}.

{ul
 {- [`POST]: The POST HTTP method.}
 {- [`PUT]: The PUT HTTP method.}} *)

type t = Types.staged_upload_http_method_type

let to_string : t -> string = function
  | `POST -> "POST"
  | `PUT -> "PUT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "POST" -> `POST
  | "PUT" -> `PUT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"StagedUploadHttpMethodType" ~dec:of_string
         ~enc:to_string Jsont.string))
