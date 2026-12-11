let version = Version.version
let path = "/graphql.json"

(* The shop's host, for [fn]'s errors. *)
let host fn shop =
  let shop = String.trim shop in
  let label c = Char.equal c '-' || ('a' <= c && c <= 'z') || ('0' <= c && c <= '9') in
  let host_ok = shop <> "" && String.for_all (fun c -> label c || Char.equal c '.') shop in
  if not host_ok || shop.[0] = '.' || shop.[0] = '-' || shop.[String.length shop - 1] = '.' then
    invalid_arg (Printf.sprintf "Shopify_api.%s: not a shop: %s" fn shop);
  if String.contains shop '.' then shop else shop ^ ".myshopify.com"

let base_url ?(version = version) shop = Printf.sprintf "https://%s/admin/api/%s" (host "base_url" shop) version
let token_endpoint shop = Printf.sprintf "https://%s/admin/oauth/access_token" (host "token_endpoint" shop)

let app ~client_id ~client_secret shop =
  Openapi_oauth2.client ~client_secret ~token_endpoint:(token_endpoint shop) client_id

let token_headers (t : Openapi_oauth2.token) = [ ("X-Shopify-Access-Token", t.access_token) ]

module Cost = struct
  type t = { requested : float; actual : float option; maximum : float; available : float; restore_rate : float }

  let num = Jsont.number
  let throttle_status = Jsont.Object.map (fun maximum available restore_rate -> (maximum, available, restore_rate))
    |> Jsont.Object.mem "maximumAvailable" num ~enc:(fun (m, _, _) -> m)
    |> Jsont.Object.mem "currentlyAvailable" num ~enc:(fun (_, a, _) -> a)
    |> Jsont.Object.mem "restoreRate" num ~enc:(fun (_, _, r) -> r)
    |> Jsont.Object.skip_unknown |> Jsont.Object.finish

  let jsont =
    Jsont.Object.map ~kind:"Shopify cost" (fun requested actual (maximum, available, restore_rate) ->
        { requested; actual = Option.join actual; maximum; available; restore_rate })
    |> Jsont.Object.mem "requestedQueryCost" num ~enc:(fun c -> c.requested)
    (* null in a throttled response, since the query did not run *)
    |> Jsont.Object.opt_mem "actualQueryCost" (Jsont.option num) ~enc:(fun c -> Some c.actual)
    |> Jsont.Object.mem "throttleStatus" throttle_status ~enc:(fun c -> (c.maximum, c.available, c.restore_rate))
    |> Jsont.Object.skip_unknown |> Jsont.Object.finish

  let extensions =
    Jsont.Object.map Fun.id
    |> Jsont.Object.opt_mem "cost" jsont ~enc:Fun.id
    |> Jsont.Object.skip_unknown |> Jsont.Object.finish

  let response =
    Jsont.Object.map (fun e -> Option.join e)
    |> Jsont.Object.opt_mem "extensions" extensions ~enc:(fun e -> Some e)
    |> Jsont.Object.skip_unknown |> Jsont.Object.finish

  let of_body body = match Jsont_bytesrw.decode_string response body with Ok c -> c | Error _ -> None

  let wait c =
    if c.restore_rate <= 0. || c.requested > c.maximum then None
    else
      let missing = c.requested -. c.available in
      if missing <= 0. then None else Some (missing /. c.restore_rate)
end

let classify ~now ~status ~headers body =
  match Graphql_select_openapi.classify Openapi_runner.Retry.default_rules.classify ~now ~status ~headers body with
  | Rate_limit ({ delay = None; _ } as r) -> (
      match Option.bind (Cost.of_body body) Cost.wait with
      | Some d -> Openapi_runner.Retry.Rate_limit { r with delay = Some d }
      | None -> Openapi_runner.Retry.Rate_limit r)
  | v -> v

let env_get getenv v = match getenv v with Some s when String.trim s <> "" -> Some (String.trim s) | _ -> None

let base_url_from_env ?(getenv = Sys.getenv_opt) () =
  match (env_get getenv "SHOPIFY_BASE_URL", env_get getenv "SHOPIFY_SHOP") with
  | Some b, _ -> b
  | None, Some shop -> (
      try base_url shop with Invalid_argument _ -> failwith ("Shopify: SHOPIFY_SHOP is not a shop: " ^ shop))
  | None, None -> failwith "Shopify: set SHOPIFY_SHOP to the shop, such as my-store"

module Api = struct
  include Openapi_runner.Env_api (struct
    let name = "SHOPIFY"

    let base_url =
      (* A value that is not a shop leaves no base URL, rather than fail
         when the program starts. *)
      match Sys.getenv_opt "SHOPIFY_SHOP" with
      | Some shop -> ( try Some (base_url shop) with Invalid_argument _ -> None)
      | None -> None

    let credentials = [ ("SHOPIFY_ACCESS_TOKEN", fun v -> Openapi_runner.Headers [ ("X-Shopify-Access-Token", v) ]) ]
    let headers = []
  end)

  let retry_rules = { Openapi_runner.Retry.default_rules with classify; rate_limit_delay = 1. }

  (* The settings of the runners' [Client.from_env]: the shop's base URL,
     from [getenv] too, or a failure that names SHOPIFY_SHOP, rather than
     the runner's at the first request. *)
  let config_from_env ?getenv ?timeout ?retry ?log ?user_agent () =
    let c = config_from_env ?getenv ?timeout ?retry ?log ?user_agent () in
    match c.base_url with Some _ -> c | None -> { c with base_url = Some (base_url_from_env ?getenv ()) }
end

(* The scheme, host and port of [url], for [fn]'s errors. *)
let origin fn url =
  let fail () = failwith (Printf.sprintf "Shopify_api.%s: not a URL: %s" fn url) in
  match String.index_from_opt url 0 ':' with
  | Some i when i + 2 < String.length url && url.[i + 1] = '/' && url.[i + 2] = '/' -> (
      match String.index_from_opt url (i + 3) '/' with
      | Some j when j > i + 3 -> String.sub url 0 j
      | Some _ -> fail ()
      | None -> if String.length url > i + 3 then url else fail ())
  | _ -> fail ()


let app_from_env ?(getenv = Sys.getenv_opt) ?timeout ?retry ?log ?user_agent () =
  let get = env_get getenv in
  let fail m = failwith ("Shopify_api.app_from_env: " ^ m) in
  match (get "SHOPIFY_CLIENT_ID", get "SHOPIFY_CLIENT_SECRET") with
  | None, None -> None
  | Some _, None -> fail "set SHOPIFY_CLIENT_SECRET too"
  | None, Some _ -> fail "set SHOPIFY_CLIENT_ID too"
  | Some client_id, Some client_secret ->
      let base_url = base_url_from_env ~getenv () in
      let token_endpoint =
        match get "SHOPIFY_BASE_URL" with
        | Some b -> origin "app_from_env" b ^ "/admin/oauth/access_token"
        | None -> token_endpoint (Option.get (get "SHOPIFY_SHOP"))
      in
      (* The settings that [Api.config_from_env] reads, from the same
         variables, but for the credentials, which the app's tokens
         replace. *)
      let getenv v = if String.equal v "SHOPIFY_ACCESS_TOKEN" then Some "unused" else getenv v in
      let config =
        Api.config_from_env ~getenv ~timeout:(Option.value timeout ~default:Api.timeout) ?retry ?log ?user_agent ()
      in
      Some
        ( Openapi_oauth2.client ~client_secret ~token_endpoint client_id,
          { config with auth = Openapi_runner.Headers []; base_url = Some base_url } )

module Webhook = struct
  let signature ~secret body = Openapi_runtime.base64_encode (Openapi_runtime.Sha256.hmac ~key:secret body)

  let verify ~secret ~hmac body =
    (* A base64 HMAC-SHA256 is 44 characters: anything else is not one,
       whatever the time taken to say so. *)
    Openapi_runtime.Sha256.equal (signature ~secret body) (String.trim hmac)

  type delivery = {
    topic : string;
    shop_domain : string;
    webhook_id : string;
    event_id : string option;
    api_version : string option;
    triggered_at : Ptime.t option;
    name : string option;
    body : string;
  }

  type error = [ `Missing_header of string | `Bad_signature ]

  let header headers name =
    let name = String.lowercase_ascii name in
    List.find_map
      (fun (n, v) -> if String.equal (String.lowercase_ascii n) name then Some (String.trim v) else None)
      headers

  let receive ?previous_secret ~secret ~headers body =
    let required n k = match header headers n with Some v when v <> "" -> k v | _ -> Error (`Missing_header n) in
    required "X-Shopify-Hmac-Sha256" @@ fun hmac ->
    let signed =
      verify ~secret ~hmac body
      || match previous_secret with Some secret -> verify ~secret ~hmac body | None -> false
    in
    if not signed then Error `Bad_signature
    else
      required "X-Shopify-Topic" @@ fun topic ->
      required "X-Shopify-Shop-Domain" @@ fun shop_domain ->
      required "X-Shopify-Webhook-Id" @@ fun webhook_id ->
      let triggered_at =
        Option.bind (header headers "X-Shopify-Triggered-At") (fun s ->
            match Ptime.of_rfc3339 s with Ok (t, _, _) -> Some t | Error _ -> None)
      in
      Ok
        {
          topic;
          shop_domain;
          webhook_id;
          event_id = header headers "X-Shopify-Event-Id";
          api_version = header headers "X-Shopify-API-Version";
          triggered_at;
          name = header headers "X-Shopify-Name";
          body;
        }

  let pp_error ppf : error -> unit = function
    | `Missing_header h -> Format.fprintf ppf "the delivery has no %s header" h
    | `Bad_signature -> Format.fprintf ppf "the delivery's signature is not the app's"

  let payload codec d = Jsont_bytesrw.decode_string codec d.body

  let graphql_id_jsont =
    Jsont.Object.map ~kind:"payload" Fun.id
    |> Jsont.Object.opt_mem "admin_graphql_api_id" Jsont.string
    |> Jsont.Object.skip_unknown |> Jsont.Object.finish

  let graphql_id d =
    match payload graphql_id_jsont d with
    | Ok (Some s) when String.starts_with ~prefix:"gid://shopify/" s -> Some (Graphql_select.Id.of_string s)
    | _ -> None

  module Compliance = struct
    type customer = { id : int64 option; email : string option; phone : string option }

    type t =
      | Customers_data_request of {
          shop_id : int64;
          shop_domain : string;
          customer : customer;
          orders_requested : int64 list;
          data_request_id : int64 option;
        }
      | Customers_redact of { shop_id : int64; shop_domain : string; customer : customer; orders_to_redact : int64 list }
      | Shop_redact of { shop_id : int64; shop_domain : string }

    let nullable c = Jsont.option c

    let customer =
      Jsont.Object.map ~kind:"customer" (fun id email phone -> { id; email; phone })
      |> Jsont.Object.mem "id" (nullable Jsont.int64) ~dec_absent:None
      |> Jsont.Object.mem "email" (nullable Jsont.string) ~dec_absent:None
      |> Jsont.Object.mem "phone" (nullable Jsont.string) ~dec_absent:None
      |> Jsont.Object.skip_unknown |> Jsont.Object.finish

    let data_request_id =
      Jsont.Object.map ~kind:"data request" Fun.id
      |> Jsont.Object.mem "id" (nullable Jsont.int64) ~dec_absent:None
      |> Jsont.Object.skip_unknown |> Jsont.Object.finish

    let ids = Jsont.list Jsont.int64

    let jsont topic =
      let open Jsont.Object in
      let shop f = map ~kind:topic f |> mem "shop_id" Jsont.int64 |> mem "shop_domain" Jsont.string in
      let finish m = m |> skip_unknown |> finish in
      match topic with
      | "customers/data_request" ->
          Some
            (shop (fun shop_id shop_domain customer orders_requested data_request ->
                 Customers_data_request
                   { shop_id; shop_domain; customer; orders_requested; data_request_id = Option.join data_request })
            |> mem "customer" customer
            |> mem "orders_requested" ids ~dec_absent:[]
            |> opt_mem "data_request" data_request_id
            |> finish)
      | "customers/redact" ->
          Some
            (shop (fun shop_id shop_domain customer orders_to_redact ->
                 Customers_redact { shop_id; shop_domain; customer; orders_to_redact })
            |> mem "customer" customer
            |> mem "orders_to_redact" ids ~dec_absent:[]
            |> finish)
      | "shop/redact" -> Some (shop (fun shop_id shop_domain -> Shop_redact { shop_id; shop_domain }) |> finish)
      | _ -> None

    let of_delivery d = Option.map (fun codec -> payload codec d) (jsont d.topic)
  end
end

module Graphql (Runner : Openapi_runner.RUNNER) = struct
  module G = Graphql_select_openapi.Make (Runner)

  let run = G.run
  let query client ?base_url ?(path = path) ?compact ?operation_name q = G.query client ?base_url ~path ?compact ?operation_name q

  let mutation client ?base_url ?(path = path) ?compact ?operation_name m =
    G.mutation client ?base_url ~path ?compact ?operation_name m

  let fold_connection client ?base_url ?(path = path) ?operation_name ?variables ?cursor ~query data ~connection f acc =
    G.fold_connection client ?base_url ~path ?operation_name ?variables ?cursor ~query data ~connection f acc

  let fold_pages client ?base_url ?(path = path) ?compact ?operation_name ?after query f acc =
    G.fold_pages client ?base_url ~path ?compact ?operation_name ?after query f acc

  let fold_next client ?base_url ?(path = path) ?compact ?operation_name page f acc =
    G.fold_next client ?base_url ~path ?compact ?operation_name page f acc

  let drain client ?base_url ?(path = path) ?compact ?operation_name page =
    G.drain client ?base_url ~path ?compact ?operation_name page

  let drain_all client ?base_url ?(path = path) ?compact ?operation_name ?batch pages =
    G.drain_all client ?base_url ~path ?compact ?operation_name ?batch pages

  let lookup client ?base_url ?(path = path) ?compact ?operation_name ?batch nodes ids =
    G.lookup client ?base_url ~path ?compact ?operation_name ?batch nodes ids
end

module Bulk = struct
  module S = Shopify_graphql

  type operation = {
    id : S.Bulk_operation.t Graphql_select.Id.t;
    status : S.Types.bulk_operation_status;
    error_code : S.Types.bulk_operation_error_code option;
    object_count : string;
    url : string option;
    partial_data_url : string option;
  }

  type failure =
    [ Graphql_select_openapi.failure
    | `User_errors of (string list option * string) list
    | `Not_found
    | `No_upload_target
    | `Bulk_failed of operation ]

  type target = { url : string; parameters : (string * string) list }

  let operation =
    let open Graphql_select.Selection in
    let url = Option.map (fun (S.Types.Url u) -> u) in
    let+ id = S.Bulk_operation.id
    and+ status = S.Bulk_operation.status
    and+ error_code = S.Bulk_operation.error_code
    and+ (S.Types.Unsigned_int64 object_count) = S.Bulk_operation.object_count
    and+ u = S.Bulk_operation.url
    and+ partial = S.Bulk_operation.partial_data_url in
    { id; status; error_code; object_count; url = url u; partial_data_url = url partial }

  let start query =
    let open Graphql_select.Selection in
    Graphql_select_openapi.Mutation.op ~path
      (S.Mutation.bulk_operation_run_query ~query
         (let+ op = S.Bulk_operation_run_query_payload.bulk_operation operation
          and+ errors =
            S.Bulk_operation_run_query_payload.user_errors
              (let+ field = S.Bulk_operation_user_error.field and+ message = S.Bulk_operation_user_error.message in
               (field, message))
          in
          (op, errors)))

  let user_errors payload field message =
    payload
      (let open Graphql_select.Selection in
       let+ field = field and+ message = message in
       (field, message))

  let run_mutation ?client_identifier ~mutation staged_upload_path =
    let open Graphql_select.Selection in
    Graphql_select_openapi.Mutation.op ~path
      (S.Mutation.bulk_operation_run_mutation ~mutation ~staged_upload_path ?client_identifier
         (let+ op = S.Bulk_operation_run_mutation_payload.bulk_operation operation
          and+ errors =
            user_errors S.Bulk_operation_run_mutation_payload.user_errors S.Bulk_mutation_user_error.field
              S.Bulk_mutation_user_error.message
          in
          (op, errors)))

  let stage ?(filename = "bulk_op_vars") () =
    let open Graphql_select.Selection in
    let target =
      let+ url = S.Staged_media_upload_target.url
      and+ parameters =
        S.Staged_media_upload_target.parameters
          (let+ name = S.Staged_upload_parameter.name and+ value = S.Staged_upload_parameter.value in
           (name, value))
      in
      (Option.map (fun (S.Types.Url u) -> u) url, parameters)
    in
    Graphql_select_openapi.Mutation.op ~path
      (S.Mutation.staged_uploads_create
         ~input:
           [
             S.Staged_upload_input.make ~resource:`BULK_MUTATION_VARIABLES ~filename ~mime_type:"text/jsonl"
               ~http_method:`POST ();
           ]
         (let+ targets = S.Staged_uploads_create_payload.staged_targets target
          and+ errors = user_errors S.Staged_uploads_create_payload.user_errors S.User_error.field S.User_error.message in
          (targets, errors)))

  let staged r =
    match r with
    | Error e -> Error (e :> failure)
    | Ok None -> Error `No_upload_target
    | Ok (Some (_, (_ :: _ as errors))) -> Error (`User_errors errors)
    | Ok (Some (targets, [])) -> (
        match Option.value targets ~default:[] with
        | [ (Some url, parameters) ] when List.mem_assoc "key" parameters -> Ok { url; parameters }
        | _ -> Error `No_upload_target)

  let staged_upload_path t = List.assoc "key" t.parameters

  let jsonl codec l =
    String.concat ""
      (List.map
         (fun v ->
           match Jsont_bytesrw.encode_string ~format:Jsont.Minify codec v with
           | Ok s -> s ^ "\n"
           | Error e -> invalid_arg ("Shopify_api.Bulk.jsonl: " ^ e))
         l)

  (* The target's parameters, then the file, last, as Shopify asks: a form
     for Google's storage, which the signed parameters authorize. *)
  let upload t data =
    let parts =
      List.map (fun (n, v) -> Openapi_runtime.Multipart.text n v) t.parameters
      @ [ ("file", Openapi_runtime.Multipart.file ~filename:"bulk_op_vars.jsonl" ~content_type:"text/jsonl" data) ]
    in
    Openapi_runtime.make ~meth:`POST ~base_url:t.url ~path:"" ~body:(Openapi_runtime.Multipart_body parts)
      ~response:Openapi_runtime.Text ()

  let started = function
    | Ok (Some (Some op, [])) -> Ok op
    | Ok (Some (_, (_ :: _ as errors))) -> Error (`User_errors errors)
    | Ok (Some (None, [])) | Ok None -> Error `Not_found
    | Error e -> Error (e :> failure)

  let status id = Graphql_select_openapi.Query.op ~path (S.Query.bulk_operation ~id operation)

  let finished (r : (operation option, Graphql_select.Error.t) result) : (operation, failure) result option =
    match r with
    | Error e -> Some (Error (e :> failure))
    | Ok None -> Some (Error `Not_found)
    | Ok (Some op) -> (
        match op.status with
        | `COMPLETED -> Some (Ok op)
        | `CREATED | `RUNNING | `CANCELING -> None
        | `CANCELED | `EXPIRED | `FAILED | `Unknown _ -> Some (Error (`Bulk_failed op)))

  let download url = Openapi_runtime.make ~meth:`GET ~base_url:url ~path:"" ~response:Openapi_runtime.Text ()
  let max_line = 16 * 1024 * 1024
  let lines codec = Openapi_runner.Stream.json_lines ~max_size:max_line codec

  let pp_failure ppf : failure -> unit = function
    | #Graphql_select_openapi.failure as f -> Graphql_select_openapi.pp_failure ppf f
    | `User_errors l ->
        Format.fprintf ppf "the bulk operation was refused: %s"
          (String.concat "; "
             (List.map
                (fun (field, m) -> match field with Some (_ :: _ as f) -> String.concat "." f ^ ": " ^ m | _ -> m)
                l))
    | `Not_found -> Format.fprintf ppf "no such bulk operation"
    | `No_upload_target -> Format.fprintf ppf "Shopify gave no target for the bulk mutation's variables"
    | `Bulk_failed op ->
        Format.fprintf ppf "the bulk operation %s"
          (match op.status with
          | `CANCELED -> "was canceled"
          | `EXPIRED -> "expired"
          | `FAILED -> (
              "failed"
              ^ match op.error_code with Some c -> " (" ^ S.Bulk_operation_error_code.to_string c ^ ")" | None -> "")
          | s -> "ended as " ^ S.Bulk_operation_status.to_string s)
end
