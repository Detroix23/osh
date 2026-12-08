(**
# Osh : paths.
lib/paths.ml
*)

type path = string list

type file_object = { 
  path: path;
  extension: string;
  name: string
}

type directory_object = {
  path: path;
  name: string;
}

type file =
  | EmptyPath
  | File of file_object
  | Directory of directory_object

let parse_file path name tail = match (String.split_last ~sep:"." name) with
  | None -> File { 
    path = tail; 
    name = name; 
    extension = ""; 
  } 
  | Some (body, extension) -> File { 
    path = tail; 
    name = name; 
    extension = extension;
  }

let create_file path =
  match Sequences.split_on_chars_rev path ['/'; '\\'] with 
    | [] -> Ok EmptyPath
    | name::tail -> if Sys.is_directory path 
      then Ok (Directory{ path = tail; name = name })
      else Ok (parse_file path name tail)


let format_path path = Sequences.join_list path "/"

let format_file file = match file with
  | EmptyPath -> ""
  | File { path; name; extension } -> Format.sprintf 
    "%s/%s%s"
    (format_path path)
    name
    (if extension = "" then "" else ("." ^ extension))
  | Directory { path; name } -> Format.sprintf
      "%s/%s"
      (format_path path)
      name
