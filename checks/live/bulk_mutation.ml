(* checks/live/bulk_mutation.exe: creates products in a shop with a bulk
   mutation, then deletes those it created. It needs the scope
   write_products, and prints what each line of the results gave, not
   the shop's name. The second product has no title, which Shopify
   refuses: its line gives the refusal.

   The tokens come from the app's client ID and secret when
   SHOPIFY_CLIENT_ID and SHOPIFY_CLIENT_SECRET are set, or else from
   SHOPIFY_ACCESS_TOKEN. *)

module S = Shopify_graphql
open Lwt.Syntax

let mutation =
  {|mutation($product: ProductCreateInput!) {
      productCreate(product: $product) { product { id title } userErrors { field message } } }|}

let titles =
  [ "OCaml bulk mutation check A"; ""; "OCaml bulk mutation check C" ]

let variables =
  List.map
    (fun t ->
      Jsont.Json.(
        object'
          [ mem (name "product") (object' [ mem (name "title") (string t) ]) ]))
    titles

(* A line of the results: its index, and the product it created or the
   messages of its errors. *)
let line =
  let open Jsont.Object in
  let message =
    map Fun.id
    |> mem "message" Jsont.string ~enc:Fun.id
    |> skip_unknown |> finish
  in
  let product =
    map Fun.id |> mem "id" Jsont.string ~enc:Fun.id |> skip_unknown |> finish
  in
  let payload =
    map (fun p e -> (p, e))
    |> mem "product" (Jsont.option product) ~enc:fst
    |> mem "userErrors" (Jsont.list message) ~enc:snd ~dec_absent:[]
    |> skip_unknown |> finish
  in
  let data =
    map Fun.id
    |> mem "productCreate" (Jsont.option payload) ~enc:Fun.id
    |> skip_unknown |> finish
  in
  map (fun n d -> (n, d))
  |> mem "__lineNumber" Jsont.int ~enc:fst
  |> mem "data" (Jsont.option data) ~enc:snd ~dec_absent:None
  |> skip_unknown |> finish

let delete client id =
  let open Graphql_select.Selection in
  let input =
    S.Product_delete_input.make ~id:(Graphql_select.Id.of_string id) ()
  in
  Shopify_lwt.Graphql.mutation
    (Shopify_lwt.Graphql.Client.make client)
    (S.Mutation.product_delete ~input
       (let+ deleted = S.Product_delete_payload.deleted_product_id
        and+ errors =
          S.Product_delete_payload.user_errors S.User_error.message
        in
        (deleted, errors)))

let main () =
  let client = Shopify_lwt.from_env () in
  let* r =
    Shopify_lwt.bulk_mutation client mutation variables Jsont.json
      (fun acc l -> Lwt.return (l :: acc))
      []
  in
  match r with
  | Error e ->
      Format.printf "bulk mutation: %a@." Shopify_api.Bulk.pp_failure e;
      exit 1
  | Ok lines ->
      Printf.printf "bulk mutation: %d lines for %d sets of variables\n"
        (List.length lines) (List.length titles);
      let decoded =
        List.sort compare
          (List.filter_map
             (fun l -> Result.to_option (Jsont.Json.decode line l))
             lines)
      in
      if List.length decoded <> List.length lines then
        print_endline "  some lines not decoded?!";
      let created =
        List.filter_map
          (fun (n, d) ->
            match d with
            | Some (Some (Some id, _)) ->
                Printf.printf "  line %d: created\n" n;
                Some id
            | Some (Some (None, errors)) ->
                Printf.printf "  line %d: refused: %s\n" n
                  (String.concat "; " errors);
                None
            | _ ->
                Printf.printf "  line %d: no data\n" n;
                None)
          decoded
      in
      let* () =
        Lwt_list.iter_s
          (fun id ->
            let+ r = delete client id in
            match r with
            | Ok (Some (Some _, [])) ->
                print_endline "  deleted a product it created"
            | Ok (Some (_, errors)) ->
                Printf.printf "  not deleted: %s\n" (String.concat "; " errors)
            | Ok None -> print_endline "  not deleted: no answer"
            | Error e ->
                Format.printf "  not deleted: %a@."
                  Graphql_select_openapi.Failure.pp e)
          created
      in
      Lwt.return_unit

let () = Lwt_main.run (main ())
