(* checks/live/throttle.exe: sends queries that together cost about twice
   what a shop's bucket of points holds, to see Shopify throttle some and the
   client send them again once the bucket has refilled. It reads products
   and changes no data. It prints how many queries were throttled and how
   long the whole took, not the shop's data.

   The tokens come from the app's client ID and secret when
   SHOPIFY_CLIENT_ID and SHOPIFY_CLIENT_SECRET are set, or else from
   SHOPIFY_ACCESS_TOKEN. *)

module S = Shopify_graphql
open Lwt.Syntax

(* The IDs of [n] products, with those of up to [m] variants of each: the
   cost that Shopify asks for grows with both. *)
let query n m =
  S.Query.products ~first:n
    (Graphql_select.Connection.nodes
       Graphql_select.Selection.(
         let+ id = S.Product.id
         and+ variants =
           S.Product.variants ~first:m
             (Graphql_select.Connection.nodes S.Product_variant.id)
         in
         (id, variants)))

(* The cost of a query, as Shopify gives it in its answer, sent as a plain
   request so that the answer's [extensions.cost] can be read. *)
let cost client q =
  let body = Graphql_select.Request.to_json (Graphql_select.Query.request q) in
  let op =
    Openapi_runtime.make ~meth:`POST ~path:Shopify_api.path
      ~body:(Openapi_runtime.Json_body (Jsont.json, body))
      ~response:Openapi_runtime.Text ()
  in
  Lwt.map
    (function Ok body -> Shopify_api.Cost.of_body body | Error _ -> None)
    (Shopify_lwt.Runner.run client op)

let main () =
  let throttled = ref 0 in
  let log : Openapi_runner.Log.event -> unit = function
    | Retry _ -> incr throttled
    | _ -> ()
  in
  let client = Shopify_lwt.from_env ~log () in
  let graphql = Shopify_lwt.Graphql.Client.make client in
  (* The costliest of a few sizes that Shopify takes, under its limit of
     1,000 points for one query. *)
  let sizes =
    [
      (250, 250); (250, 100); (250, 50); (250, 20); (250, 10); (100, 10); (50, 5);
    ]
  in
  let rec pick = function
    | [] ->
        print_endline
          "no query size with a cost that Shopify reports under 1,000";
        exit 1
    | (n, m) :: rest -> (
        let* c = cost client (query n m) in
        match c with
        | Some c when c.requested <= 1000. -> Lwt.return ((n, m), c)
        | Some c ->
            Printf.printf
              "  %d products, %d variants each: %.0f points, too many\n" n m
              c.requested;
            pick rest
        | None ->
            Printf.printf
              "  %d products, %d variants each: no cost in the answer\n" n m;
            pick rest)
  in
  let* (n, m), c = pick sizes in
  let concurrent =
    min 50 (int_of_float (Float.ceil (2. *. c.maximum /. c.requested)) + 1)
  in
  Printf.printf
    "bucket: %.0f points, %.0f a second; a query of %d products and %d \
     variants each: %.0f points\n"
    c.maximum c.restore_rate n m c.requested;
  Printf.printf "%d of them at once: %.0f points\n" concurrent
    (float concurrent *. c.requested);
  throttled := 0;
  let start = Unix.gettimeofday () in
  let+ results =
    Lwt_list.map_p
      (fun _ -> Shopify_lwt.Graphql.query graphql (query n m))
      (List.init concurrent Fun.id)
  in
  let ok = List.length (List.filter Result.is_ok results) in
  Printf.printf "answered: %d of %d; sent again: %d times; in %.0f s\n" ok
    concurrent !throttled
    (Unix.gettimeofday () -. start);
  List.iter
    (function
      | Ok _ -> ()
      | Error f ->
          Format.printf "  failed: %a@." Graphql_select_openapi.Failure.pp f)
    results;
  if !throttled = 0 then print_endline "none throttled?!"

let () = Lwt_main.run (main ())
