(* checks/live/throttle.exe: sends queries that together cost more than
   a shop's bucket of points holds, to see Shopify throttle some and the
   client send them again once the bucket has refilled. It reads products
   and changes no data. It prints how many queries were throttled and how
   long the whole took, not the shop's data.

   The tokens come from the app's client ID and secret when
   SHOPIFY_CLIENT_ID and SHOPIFY_CLIENT_SECRET are set, or else from
   SHOPIFY_ACCESS_TOKEN. *)

module S = Shopify_graphql
open Lwt.Syntax

let concurrent = 6

(* The IDs of [n] products, with those of up to 50 variants of each: the
   cost that Shopify asks for grows with [n]. *)
let query n =
  S.Query.products ~first:n
    (Graphql_select.Connection.nodes
       Graphql_select.Selection.(
         let+ id = S.Product.id
         and+ variants = S.Product.variants ~first:50 (Graphql_select.Connection.nodes S.Product_variant.id) in
         (id, variants)))

(* The cost that Shopify gives in its refusal of a query that costs too
   much: "Query cost is 2003, which exceeds the single query max cost
   limit (1000)." *)
let refused_cost (f : Graphql_select_openapi.failure) =
  List.find_map
    (fun (e : Graphql_select.Response.error) -> try Some (Scanf.sscanf e.message "Query cost is %d" Fun.id) with _ -> None)
    (Graphql_select_openapi.failure_errors f)

let main () =
  let throttled = ref 0 in
  let log : Openapi_runner.Log.event -> unit = function Retry _ -> incr throttled | _ -> () in
  let client = Shopify_lwt.from_env ~log () in
  (* A first query that costs too much, whose refusal says its cost; then
     one of about 900 points, under the limit of 1,000 for one query. *)
  let* r = Shopify_lwt.Graphql.query client (query 250) in
  let n =
    match r with
    | Error f -> (
        match refused_cost f with
        | Some c -> max 1 (250 * 900 / c)
        | None ->
            Format.printf "the first query: %a@." Graphql_select_openapi.pp_failure f;
            exit 1)
    | Ok _ ->
        print_endline "the first query was not refused: its cost is under 1,000, which the check does not expect";
        exit 1
  in
  Printf.printf "a query of %d products, about 900 points; %d of them at once\n" n concurrent;
  throttled := 0;
  let start = Unix.gettimeofday () in
  let+ results = Lwt_list.map_p (fun _ -> Shopify_lwt.Graphql.query client (query n)) (List.init concurrent Fun.id) in
  let ok = List.length (List.filter Result.is_ok results) in
  Printf.printf "answered: %d of %d; sent again: %d times; in %.0f s\n" ok concurrent !throttled
    (Unix.gettimeofday () -. start);
  List.iter
    (function Ok _ -> () | Error f -> Format.printf "  failed: %a@." Graphql_select_openapi.pp_failure f)
    results;
  if !throttled = 0 then print_endline "none throttled?!"

let () = Lwt_main.run (main ())
