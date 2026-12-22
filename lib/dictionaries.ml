(**
# Osh : dictionary.
lib/dictionaries.ml
*)

type ('a, 'b) dict = ('a * 'b) list

let empty: ('a, 'b) dict = []

(** [add v d] adds [v] to dictionary [d] without checking if already a member. *)
let append v d = v::d

let rec find v d = match d with 
  | [] -> None
  | (k, v)::xs -> if v = k 
    then Some v
    else find v xs

let iter f (d: ('a, 'b) dict) = List.iter f d

type 'a histogram = ('a, int) dict

let rec add (a: 'a) (h: 'a histogram) = match h with
  | [] -> [(a, 1)]
  | (k, v)::xs -> if k = a 
    then (k, v + 1)::xs
    else (k, v)::(add a xs) 

(** Count elements of a given list into a histogram. *)
let rec histogram_of_list l = 
  let rec body l h = match l with 
    | [] -> h
    | x::xs -> body xs (add x h) in
  body l []
