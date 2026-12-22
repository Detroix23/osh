(**
# Osh : file handling.
lib/files/ml
*)
open Colors

(** Check directory safely. *)
let is_directory path = Sys.file_exists path && Sys.is_directory path

(** List directory safely. *)
let list_directory directory =
  let path = Paths.format_path_linux directory in  
  if is_directory path
  then Some (List.map
    (fun p -> Paths.add_path (Paths.create_path p) directory) 
    (Array.to_list (Sys.readdir path)))
  else None

(** [file p s pf] formats the paths [p] separated by [s] and converted to string by [pf]. *)
let files p s pf = String.concat s
  (match (list_directory p) with
    | Some l -> List.map pf l
    | None -> [])
