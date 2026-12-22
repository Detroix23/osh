(** # Osh : paths format.
lib/paths.ml
*)
open Colors

let color (p: Paths.path) = match p.file with 
  | Paths.Directory _ -> code_col Bold Blue
  | Paths.File _ -> code_col Normal BrightGreen
  | Paths.InexistentFile _ -> code_col Normal Red

let icon p = (Paths.parse_extension p).icon

(** Formats last member of given path with color and icon. *)
let path_head p = String.concat "" [
  color p;
  icon p; " ";
  Paths.name p;
  fin;
] 

let linux = Paths.format_path_linux

(** Format given path with maximum details. *)
let path_debug p = Printf.sprintf 
  "+ %s \n| root=%s, \n| path=%s, \n| file=%s, \n| head=%s\n"  
  (Paths.format_path_linux p)
  (match p.root with None -> "None" | Some r -> "Some " ^ r)
  (Sequences.format_list "; " (List.map (fun s -> "`"^s^"`") p.path))
  (Paths.format_filesystem_type p.file)
  (path_head p)
