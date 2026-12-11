(** The object type [MediaPresentation].

A media presentation. *)

open Graphql_select

type t = Types.media_presentation

(** A JSON object representing a presentation view.

{ul
 {- [format]: The format to transform the settings.}} *)
let as_json ~format : (Jsont.json option, t) Selection.t =
  Field.scalar "asJson" "JSON" Field.named
    ~args:
      [
        Field.arg "format" "MediaPresentationFormat!"
          Media_presentation_format.jsont format;
      ]
    Jsont.json

include (
  struct
    let id : (t Id.t, t) Selection.t =
      Field.scalar "id" "ID" Field.(non_null named) Id.jsont
  end :
    sig
      val id : (t Id.t, t) Selection.t
      [@@ocaml.deprecated
        "MediaPresentation IDs are being deprecated. Access the data directly \
         via the asJson field on the Media type."]
      (** A globally-unique ID. *)
    end)

(** [lookup sel ids] is [sel] on the objects of type [MediaPresentation] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"MediaPresentation" sel ids
