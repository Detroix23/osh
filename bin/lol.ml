(**
* # OSH : LOL.
*)
open Osh.Colors

let main () = (
  Printf.lprintf "%s # Osh : LOL. %s\n" [full Bold Black BrightWhite; fin];

  print_endline "## Colors";
  ControlSequenceRegister.print_all_combinations " ";

  print_endline "## CLI.";
  print_endline (Osh.Sequences.format_list Osh.Arguments.arguments "; ");

  print_endline "## Paths.";
  let test_raw_path i =   
    let p = Osh.Paths.create_path i in
    Printf.printf 
      "+ %s : %s \n| root=%s, \n| path=%s, \n| file=%s, \n| head=%s\n" 
      i 
      (Osh.Paths.format_path_linux p)
      (match p.root with None -> "None" | Some r -> "Some " ^ r)
      (Osh.Sequences.format_list p.path " ")
      (Osh.Paths.format_filesystem_type p.file)
      (Osh.Paths.format_path_head p) in 
    List.iter test_raw_path [
      "./qsd/sqd"; "."; "/home/detroix23/Code/osh"; "./bin/lol.ml";
    ];

  let test_path_sum p = Printf.printf 
    "+ %s \n| root=%s, \n| path=%s, \n| file=%s, \n| head=%s\n" 
    (Osh.Paths.format_path_linux p)
    (match p.root with None -> "None" | Some r -> "Some " ^ r)
    (Osh.Sequences.format_list p.path " ")
    (Osh.Paths.format_filesystem_type p.file)
    (Osh.Paths.format_path_head p) in
    let r1 = Osh.Paths.create_path "/home/detroix23/Code/osh" in
    let p1 = Osh.Paths.create_path "bin/lol.ml" in
    test_path_sum (Osh.Paths.add_path p1 r1);


  print_endline "\n## File listing.";
  print_endline "Protype : \n";

  let format_files p = String.concat "\n| "
    (("Listing : " ^ Osh.Paths.format_path_head p)
    ::match (Osh.Files.list_directory p) with
      | Some l -> List.map Osh.Paths.format_path_head l
      | None -> []) in
    print_endline (format_files Osh.Paths.here);
    
  print_endline "End"
)

let () = main ()
