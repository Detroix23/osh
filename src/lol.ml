(**
 * # OSH : Lol.
 * src/lol.ml
 *)

let get_paths () = match Array.to_list Sys.argv with
  | [_] | [] -> [Osh.Paths.here ()]
  | _::ps -> List.map Osh.Paths.create_path ps

let main () = (
  print_endline (String.concat "\n" (
    List.map 
      (fun p -> Osh.Files.files p "\n" Osh.Paths_format.path_head) 
      (get_paths ())
  ));
)

let () = main ()
