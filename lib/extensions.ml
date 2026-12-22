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
let inexistent = make_extension "Inexistent" [] "∅"

let extensions = List.map (
  fun p3 -> let n, ts, i = p3 
  in make_extension n ts i
)[
  (* Code. *)
  "JavaScript", ["js"], "󰌞";
  "TypeScript", ["ts"], "󰛦";
  "Rust", ["rs"],       "󱘗";
  "TOML", ["toml"],     "";
  "XML", ["xml"],       "󰗀";
  "Java", ["jar"],      "󰬷";
  "C", ["c"],           "";
  "C++", ["cpp"],       "󰙲";
  "H", ["h"],           "";
  "Go", ["go"],         "󰟓";
  "PHP", ["php"],       "󰌟";
  "HTML", ["html"],     "";
  "CSS", ["css"],       "";
  "Shell", ["sh"],      "";
  "Powershell", ["ps1"], "󰨊";
  "YAML", ["yaml"; "yml"], "";
  "Python", ["py"; "pyc"], "󰌠";
  "Git", ["git"; "gitignore"], "󰊢";
  "OCaml", ["ml"; "mli"; "opam"], "";
  "JSON", ["json"; "jsonc"; "jsonl"], "";
  "Bash", [".bashrc"; ".bash_profile"], "󱆃";
  (* Medias. *)
  "PDF", ["pdf"],       "";
  "Text", ["txt"],      "";
  "Markdown", ["md"],   "󰍔";
  "SVG", ["svg"],       "";
  "Music", ["mp3"; "flac"; "m4a"],              "󰝚";
  "Picture", ["jpeg"; "jpg"; "png"; "webm"],    "";
  "Video", ["mp4"; "mov"; "avi"; "mkv"; "gif"], "";
  (* Data. *)
  "Out", ["out"],   "󰒓";
  "Old", ["old"],   "";
  "Pub", ["pub"],   "";
  "Logs", ["log"],  "";
  "Info", ["info"], "";
  "Lock", ["lock"], "󰌾";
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
  
