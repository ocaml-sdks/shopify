(** The enum [MetafieldDefinitionSortKeys].

The set of valid sort keys for the MetafieldDefinition query.

{ul
 {- [`CREATED_AT]: Sort by the [created_at] value.}
 {- [`ID]: Sort by the [id] value.}
 {- [`NAME]: Sort by the [name] value.}
 {- [`PINNED_POSITION]: Sort by the [pinned_position] value.}
 {- [`RELEVANCE]: Sort by relevance to the search terms when the [query] parameter is specified on the connection. Don't use this sort key when no search query is specified.}} *)

type t = Types.metafield_definition_sort_keys

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `ID -> "ID"
  | `NAME -> "NAME"
  | `PINNED_POSITION -> "PINNED_POSITION"
  | `RELEVANCE -> "RELEVANCE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | "ID" -> `ID
  | "NAME" -> `NAME
  | "PINNED_POSITION" -> `PINNED_POSITION
  | "RELEVANCE" -> `RELEVANCE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MetafieldDefinitionSortKeys" ~dec:of_string
         ~enc:to_string Jsont.string))
