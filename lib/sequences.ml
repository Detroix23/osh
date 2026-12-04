(**
# Osh : sequences.
lib/sequences.
*)

(** Array `a` to list from a start index `i`. *)
let rec array_to_list_from a i =
  let l = Array.length a in
  if l = 0 || i < 0 || i >= l  
  then []
  else a.(i)::(array_to_list_from a (i+1))

(** Array to list. *)
let array_to_list a = array_to_list_from a 0

let rec format_list_body l s = match l with
  | [] -> ""
  | [x] -> x
  | x::xs -> x ^ s ^ (format_list_body xs s)

let format_list l s = "[" ^ (format_list_body l s) ^ "]"
