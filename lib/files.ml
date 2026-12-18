(**
# Osh : file handling.
lib/files/ml
*)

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
