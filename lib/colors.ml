(** # Osh : CLI colors.
lib/cli/colors.ml
*)

(** Escape character or Control Sequence Introducer. *)
let _escape_sequence = "\027"

(** Formats easily a string with a prefix escape sequence. *)
let esc s = _escape_sequence ^ s 

(** Encloses the string `s` into the `<esc>\[<code>m` control sequence. *)
let cs s = esc ("[" ^ s ^ "m")


(** Global color types.
ANSI : 
30	40	Black
31	41	Red
32	42	Green
33	43	Yellow
34	44	Blue
35	45	Magenta
36	46	Cyan
37	47	White
90	100	Bright Black
91	101	Bright Red
92	102	Bright Green
93	103	Bright Yellow
94	104	Bright Blue
95	105	Bright Magenta
96	106	Bright Cyan
97	107	Bright White
*)
type color_type = 
  | Black | Red | Green | Yellow | Blue | Magenta | Cyan | White
  | BrightBlack | BrightRed | BrightGreen | BrightYellow | BrightBlue | BrightMagenta | BrightCyan | BrightWhite


(** Int ANSI color code for foreground. *)
let foreground = function
  | Black -> 30
  | Red -> 31
  | Green -> 32
  | Yellow -> 33
  | Blue -> 34
  | Magenta -> 35
  | Cyan -> 36
  | White -> 37
  | BrightBlack -> 90
  | BrightRed -> 91 
  | BrightGreen -> 92
  | BrightYellow -> 93 
  | BrightBlue -> 94 
  | BrightMagenta -> 95 
  | BrightCyan -> 96 
  | BrightWhite -> 97

(** Int ANSI color code for background. *)
let background c = foreground c + 10

type style_type = Normal | Bold | Dim | Italic | Underline | SlowBlink | FastBlink

let style = function
  | Normal -> 0
  | Bold -> 1
  | Dim -> 2
  | Italic -> 3
  | Underline -> 4
  | SlowBlink -> 5
  | FastBlink -> 6

type format_code_type = 
  | Style of style_type
  | Foreground of color_type
  | Background of color_type

let format_code = function
  | Style s -> style s 
  | Foreground c -> foreground c
  | Background c -> background c

(** Format a format sequence from a list of int. *)
let codei l = cs (String.concat ";" (List.map string_of_int l))

let code1 n = codei [n]

(** Formats style and foreground. *)
let col s f = codei [style s; foreground f]

(** Formats style, foreground and background. *)
let full s f b = codei [style s; foreground f; background b]

(** Reset all lasting stylings. *)
let fin = code1 0

module ControlSequenceRegister = struct
  let foregrounds = [
    Black; Red; Green; Yellow; Blue; Magenta ; Cyan ; White; 
    BrightBlack ; BrightRed ; BrightGreen ; BrightYellow ; BrightBlue ; BrightMagenta ; BrightCyan ; BrightWhite  
  ]
  let backgrounds = foregrounds
  let styles = [Normal; Bold; Dim; Italic; Underline]

  let rec combinations = function
    | [] -> []
    | [x] -> List.map (fun e -> [e]) x
    | x::xs -> let scs = combinations xs in 
      List.concat (List.map 
        (fun r -> List.map (fun sc -> r::sc) scs) 
        x)

  let print_all_combinations sep = 
    print_endline (String.concat sep (List.map 
      (fun l -> let cs = List.map format_code l in
        (String.concat "" [ 
          codei cs;
          String.concat ";" (List.map string_of_int cs);
          fin;
        ])
      ) 
      (combinations [
        List.map (fun x -> Style x) styles;
        List.map (fun x -> Foreground x) foregrounds; 
        List.map (fun x -> Background x) backgrounds;
      ])))
end
