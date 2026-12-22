(** # Osh : paths.
lib/paths.ml
*)
open Colors

let separators = ['/'; '\\']

type filesystem_type = 
  | InexistentFile of string
  | File of { name: string; extension: string }
  | Directory of string

let file_name = function 
  | InexistentFile n -> n 
  | File { name=n; extension=e } -> n ^ (if e <> "" then "." else "") ^ e
  | Directory n -> n

let format_filesystem_type = function 
  | InexistentFile n -> "InexistentFile of name=" ^ n
  | File { name=n; extension=e} -> "File of name=" ^ n ^ " extension=" ^ e
  | Directory n -> "Directory of name=" ^ n

(* #`path` structure :
 * `root` : `None` if relative or `Some` (e.g: "/") 
 *)
type path = {
  root: string option;
  path: string list;
  file: filesystem_type;
}

let name p = file_name p.file

let format_path_linux path = match path.root with
  | None -> Sequences.concat_rev "/" path.path
  | Some root -> root ^ (Sequences.concat_rev "/" path.path)

let determine_root raw = 
  if String.length raw = 0
  then None
  (* Linux root. *)
  else if raw.[0] = '/'
  then Some "/"
  else if String.length raw <= 1   
  then None
  (* Windows drive root. *)
  else if raw.[1] = ':'
  then Some (String.sub raw 0 2)
  else None 

let determine_file_type path = match path.path with
  | [] -> InexistentFile ""
  | name::_ -> let raw = format_path_linux path in
    if not (Sys.file_exists raw)
    then InexistentFile name
    else if Sys.is_directory raw
    then Directory name
    else if Sys.is_regular_file raw
    then match String.split_last ~sep:"." name with
      | None -> File { name=name; extension="" }
      | Some (filename, extension) -> File { name=filename; extension=extension }
    else InexistentFile name

let create_path raw = 
  let p = {
    root=determine_root raw;
    path=Sequences.sprune (Sequences.split_on_chars_rev raw separators);
    file=InexistentFile raw;
  } in {
    root=p.root;
    path=p.path;
    file=determine_file_type p 
  }

(** Path to present directory `.`.*)
let here () = create_path "."
(** Path to the parent directory `..`. *)
let up () = create_path ".."


let parse_extension p = match p.file with
  | Directory _ -> Extensions.directory
  | File { extension=e; _ } -> Extensions.get_extension e
  | InexistentFile _ -> Extensions.inexistent

(** `add_path a b` Appends `a` to `b`*)
let add_path a b = let p = {
  root=b.root;
  path=a.path @ b.path;
  file=a.file
} in {
  root=p.root;
  path=p.path;
  file=determine_file_type p;
}
