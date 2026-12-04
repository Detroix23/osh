(**
# Osh : file handling.
lib/files/ml
*)

(** Check directory safely. *)
let is_directory path = Sys.file_exists path && Sys.is_directory path

(** List directory safely. *)
let list_directory directory = 
  if is_directory directory
  then Some(Sys.readdir directory)
  else None
