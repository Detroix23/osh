(** # Osh : CLI colors.
lib/cli/colors.ml
*)

let esc = "\027"

type color_type = Black | Red | Green | Yellow | Blue | Magenta | Cyan | White

let color = function
  | Black -> 0
  | Red -> 1
  | Green -> 2
  | Yellow -> 3
  | Blue -> 4
  | Magenta -> 5
  | Cyan -> 6
  | White -> 7
    
type style = Normal | Bold



let color_code a b = 
  esc ^ "[" ^ string_of_int a 
  ^ (if b <> 0 then ";" ^ string_of_int b else "")
  ^ "m"

(** Colors *)
module C = struct
  let fin = color_code 0 0
  let green0 = color_code 0 32
  let blue0 = color_code 0 34
  let blue1 = color_code 1 34
end

