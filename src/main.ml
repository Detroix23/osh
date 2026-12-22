(**
 * # OSH : Main.
 * src/main.ml
 *)

let executables = [
  "main"; "lol"; "ocat"; "opath";
  "test_colors"; "test_paths";
]

let main () = (
  print_endline "\n# Osh : main. ";
  print_endline "\n## Help.";

  print_endline "**Executables** :";
  print_endline ("- `" ^ String.concat "`\n- " executables);

  print_endline "End"
);;

main ();;
