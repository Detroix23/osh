(**
* # OSH : LOL.
*)

open Osh.Colors

let main () = (
  Printf.lprintf "%s # Osh : LOL. %s" [full Bold Black BrightWhite; fin];

  print_endline "## Colors";
  ControlSequenceRegister.print_all_combinations " ";

  print_endline "## CLI.";
  print_endline (Osh.Sequences.format_list Osh.Arguments.arguments "; ");

  print_endline "## Paths.";
  List.iter 
    (fun i ->   
      let p = Osh.Paths.create_path i in
      Printf.printf 
        "- %s : %s (root=%s, path=%s, file=%s)\n" 
        i 
        (Osh.Paths.format_path_linux p)
        (match p.root with None -> "None" | Some r -> "Some " ^ r)
        (Osh.Sequences.format_list p.path " ")
        (Osh.Paths.format_filesystem_type p.file)
    )
    ["./qsd/sqd"; "."; "/home/detroix23/Code/osh"];

  print_endline "## File listing.";
  Array.iter 
    (fun e -> Printf.printf "%s \n" e) 
    (match (Osh.Files.list_directory ".") with
      | Some l -> l
      | None -> [|"Not found."|]);
    
  print_endline "End"
)

let () = main ()
