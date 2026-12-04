(**
 * # OSH : Main.
 *)

let main () = (
  print_endline "# Osh.";

  print_endline "## CLI.";
  print_endline (Osh.Sequences.format_list Osh.Arguments.arguments "; ");

  print_endline "## File listing.";
  Array.iter 
    (fun e -> Printf.printf "%s \n" e) 
    (match (Osh.Files.list_directory ".") with
      | Some l -> l
      | None -> [|"Not found."|]);
    

  print_endline "End"
);;

main ();;
