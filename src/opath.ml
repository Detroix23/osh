(**
 * # OSH : OPath.
 * src/opath.ml
 *)
open Osh.Colors

let env_path = "PATH"
let separator_linux = ":"

let get_path () = Option.map 
  (fun s -> List.map Osh.Paths.create_path (String.split_all ~sep:separator_linux s))
  (Sys.getenv_opt env_path)

let format_count c = String.concat "" [ 
  "("; if c = 1 then (code_col Normal BrightGreen) else (code_col Normal Red);
  (string_of_int c); 
  fin; ") ";
]

let format_opath () = match get_path () with
  | None -> Printf.sprintf "%s(X) `PATH` not set.%s" (code_col Normal Red) fin
  | Some p -> String.concat "\n" (List.map 
    (fun (p, c) -> String.concat "" [ 
      (format_count c);
      (Osh.Paths_format.color p);
      (Osh.Paths_format.icon p); " ";
      (Osh.Paths_format.linux p);
      fin;
    ]) 
    (List.sort 
      (fun (_, c1) (_, c2) -> compare c2 c1) 
      (Osh.Dictionaries.histogram_of_list p)))

let main () = (
  Printf.printf "%s# Osh: OPath (%s`$%s`%s).%s\n\n" 
    (code_full Normal Black White) (code_full Normal BrightBlack White  )
    env_path 
    (code_full Normal Black White) fin;
  print_endline (format_opath ())
)

let () = main ()
