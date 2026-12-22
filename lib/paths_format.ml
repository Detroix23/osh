(** # Osh : paths format.
lib/paths.ml
*)
open Colors

let path_head (p: Paths.path) = String.concat "" [
  (match p.file with 
    | Paths.Directory _ -> code_col Bold Blue
    | Paths.File _ -> code_col Normal BrightGreen
    | Paths.InexistentFile -> code_col Normal Red);
  (Paths.parse_extension p).icon; 
  " ";
  Paths.name p;
  fin;
] 

let files p = String.concat "\n| "
  (("Listing : " ^ path_head p)
  ::match (Files.list_directory p) with
    | Some l -> List.map path_head l
    | None -> [])
