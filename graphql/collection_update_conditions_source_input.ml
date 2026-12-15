(** The input object [CollectionUpdateConditionsSourceInput].

The input fields for updating a shareable collection source. *)

open Graphql_select

type t = Types.collection_update_conditions_source_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~id () |> clear_title]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [id]: The ID of the source to update.}
 {- [title]: The title of the source.}
 {- [description]: An optional description of the source.}
 {- [inclusion]: The inclusion rules for the source.}
 {- [exclusion]: The exclusion rules for the source.}} *)
let make ~id ?title ?description ?inclusion ?exclusion () : t =
  Input.make
    [
      Input.field "id" Id.jsont id;
      Input.opt "title" Jsont.string title;
      Input.opt "description" Jsont.string description;
      Input.opt "inclusion" Input.jsont
        (inclusion : Types.collection_update_source_inclusion_input option);
      Input.opt "exclusion" Input.jsont
        (exclusion : Types.collection_update_source_exclusion_input option);
    ]

(** [clear_title t] is [t] with the field [title] set to [null], whatever [make] gave it. This is not the same as leaving [~title] out of [make]: see {!make}. *)
let clear_title (t : t) : t = Input.clear "title" t

(** [clear_description t] is [t] with the field [description] set to [null], whatever [make] gave it. This is not the same as leaving [~description] out of [make]: see {!make}. *)
let clear_description (t : t) : t = Input.clear "description" t

(** [clear_inclusion t] is [t] with the field [inclusion] set to [null], whatever [make] gave it. This is not the same as leaving [~inclusion] out of [make]: see {!make}. *)
let clear_inclusion (t : t) : t = Input.clear "inclusion" t

(** [clear_exclusion t] is [t] with the field [exclusion] set to [null], whatever [make] gave it. This is not the same as leaving [~exclusion] out of [make]: see {!make}. *)
let clear_exclusion (t : t) : t = Input.clear "exclusion" t
