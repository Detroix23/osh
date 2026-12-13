(** # Osh : paths.
lib/paths.ml
*)

let separators = ['/'; '\\']

type filesystem_type = 
  | InexistentFile
  | File of { name: string; extension: string }
  | Directory of string

let format_filesystem_type = function 
  | InexistentFile -> "InexistentFile"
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

let format_path_linux path = match path.root with
  | None -> Sequences.concat_rev "/" path.path
  | Some root -> root ^ Sequences.concat_rev "/" path.path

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
  | [] -> InexistentFile
  | name::_ -> let raw = format_path_linux path in
    if not (Sys.file_exists raw)
    then InexistentFile
    else if Sys.is_directory raw
    then Directory name
    else if Sys.is_regular_file raw
    then match String.split_last ~sep:"." name with
      | None -> File { name=name; extension="" }
      | Some (filename, extension) -> File { name=filename; extension=extension }
    else InexistentFile

let create_path raw = 
  let temp_path = ({
    root=determine_root raw;
    path=Sequences.split_on_chars_rev raw separators;
    file=InexistentFile;
  }: path)
  in ({
    root=temp_path.root;
    path=temp_path.path;
    file=determine_file_type temp_path 
  }: path)
