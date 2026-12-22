(**
* # OSH : LOL.
*)
open Osh.Colors

let rec fitr s l f = if String.length s >= l
  then s
  else f ^ (fitr s (l - String.length f) f) 

let main () = (
  Printf.lprintf "%s # Osh : colors. %s\n" [code_full Bold Black BrightWhite; fin];

  print_endline "\n## 4-bits : style * foreground * background\n\n";
  ControlSequenceRegister.print_all_combinations " ";

  print_endline "\n## 8-bits : foreground, background\n\n";
  for r = 0 to 5 do for g = 0 to 5 do for b = 0 to 5 do 
    let c = rgb (r * 51) (g * 51) (b * 51) in 
    Printf.printf "%s[38;5;%s(%d;%d;%d)]%s " 
      (code_fg8 c) (fitr (string_of_int (int8_of_rgb c)) 3 " ") r g b fin;
  done done done;
  for r = 0 to 5 do for g = 0 to 5 do for b = 0 to 5 do 
    let c = rgb (r * 51) (g * 51) (b * 51) in 
    Printf.printf "%s[38;5;%s(%d;%d;%d)]%s " 
      (code_bg8 c) (fitr (string_of_int (int8_of_rgb c)) 3 " ") r g b fin;
  done done done;

  print_endline "\n## 24-bits : foreground, background\n\n";
  for r = 0 to 5 do for g = 0 to 5 do for b = 0 to 5 do 
    let c = rgb (r * 51) (g * 51) (b * 51) in 
    Printf.printf "%s[38;5;%d;%d;%d]%s " (code_fg24 c) r g b fin;
  done done done;
   for r = 0 to 5 do for g = 0 to 5 do for b = 0 to 5 do 
    let c = rgb (r * 51) (g * 51) (b * 51) in 
    Printf.printf "%s[38;5;%d;%d;%d]%s " (code_bg24 c) r g b fin;
  done done done;

  print_endline "\n## 24-bits HSV \n\n";
  let nx = 120 in
  let ny = 30 in
  (for y = 0 to (ny) do
    for x = 0 to (nx) do
        Printf.printf "%s %s" (code_bg24 (rgb_of_hsv { 
          hue=(float_of_int x) /. (float_of_int nx);
          saturation=(float_of_int y) /. (float_of_int ny);
          value=1.0;
        })) fin
      done;
      print_newline ()
  done;
  for y = 0 to (ny) do
    for x = 0 to (nx) do
        Printf.printf "%s %s" (code_bg24 (rgb_of_hsv { 
          hue=(float_of_int x) /. (float_of_int nx);
          saturation=1.0;
          value=(float_of_int (ny - y)) /. (float_of_int ny);
        })) fin
      done;
      print_newline ()
  done);

  print_endline "\n## 8-bits HSV \n\n";
  let nx = 120 in
  let ny = 30 in
  (for y = 0 to (ny) do
    for x = 0 to (nx) do
        Printf.printf "%s %s" (code_bg8 (rgb_of_hsv { 
          hue=(float_of_int x) /. (float_of_int nx);
          saturation=(float_of_int y) /. (float_of_int ny);
          value=1.0;
        })) fin
      done;
      print_newline ()
  done;
  for y = 0 to (ny) do
    for x = 0 to (nx) do
        Printf.printf "%s %s" (code_bg8 (rgb_of_hsv { 
          hue=(float_of_int x) /. (float_of_int nx);
          saturation=1.0;
          value=(float_of_int (ny - y)) /. (float_of_int ny);
        })) fin
      done;
      print_newline ()
  done);

  print_endline "\nEnd"
)

let () = main ()
