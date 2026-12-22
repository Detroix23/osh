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

let rec concat_rev s l = match l with 
  | [] -> ""
  | [x] -> x
  | x::xs -> (concat_rev s xs) ^ s ^ x

(** Array to list. *)
let array_to_list a = array_to_list_from a 0

(** `format_list s l` stringify the list `l` separated by string `s`. *)
let format_list s l = "[" ^ (String.concat s l) ^ "]"

let rec split_on_chars_rev_from s cs i m =
  if i >= String.length s 
  then [m]
  else if List.mem s.[i] cs 
  then (split_on_chars_rev_from s cs (i+1) "") @ [m]
  else split_on_chars_rev_from s cs (i+1) (m ^ String.of_char s.[i])

let split_on_chars_rev s cs = split_on_chars_rev_from s cs 0 ""


(** Remove any (empty string; space string) of the given string list. *)
let sprune = List.filter (fun x -> not (Array.mem x [|""; " "|]))
