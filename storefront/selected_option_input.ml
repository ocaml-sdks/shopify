(** The input object [SelectedOptionInput].

The input fields required for a selected option. *)

open Graphql_select

type t = Types.selected_option_input

(** [make ()] is the input object with the fields given.

{ul
 {- [name]: The product option’s name.}
 {- [value]: The product option’s value.}} *)
let make ~name ~value () : t =
  Input.make
    [
      Input.field "name" Jsont.string name;
      Input.field "value" Jsont.string value;
    ]
