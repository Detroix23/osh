(**
* # OSH : LOL.
*)

let main () = (
  print_endline "# Osh : LOL.";

  print_endline "## CLI.";
  print_endline (Osh.Sequences.format_list Osh.Arguments.arguments "; ");

  print_endline "## Paths.";
  let i = "./qsd/sqd" in 
  let p = Osh.Paths.create_file i in
  Printf.printf "- %s : %s\n" i (match p with 
    | Ok v -> Osh.Paths.format_file v
    | Error e -> e);

  print_endline "## File listing.";
  Array.iter 
    (fun e -> Printf.printf "%s \n" e) 
    (match (Osh.Files.list_directory ".") with
      | Some l -> l
      | None -> [|"Not found."|]);
    
  print_endline "End"
)

let () = main ()
