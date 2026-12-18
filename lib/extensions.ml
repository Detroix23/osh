(** # Osh : file extensions.
lib/extensions.ml
*)

type extension_unit = {
  name: string;
  tokens: string list;
  icon: string;
}
let make_extension n ts i = {name=n; tokens=ts; icon=i}

let directory = make_extension "Directory" [] ""
let generic = make_extension "Generic" [] ""
let inexistent = make_extension "Inexistent" [] ""

let extensions = List.map (
  fun p3 -> let n, ts, i = p3 
  in make_extension n ts i
)[
  "Text", ["txt"], "";
  "Python", ["py"], "(py)";
  "OCaml", ["ml"], "(ml)";
]

let get_extension ext = 
  let rec extract e l = match l with
    | [] -> None
    | x::xs -> if List.mem e x.tokens 
      then Some x 
      else extract e xs 
  in match extract ext extensions with
    | None -> generic
    | Some e -> e
  