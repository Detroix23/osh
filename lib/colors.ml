(** # Osh : CLI colors.
lib/cli/colors.ml
*)

(** Escape character or Control Sequence Introducer. *)
let _escape_sequence = "\027"

(** Formats easily a string with a prefix escape sequence. *)
let esc s = _escape_sequence ^ s 

(** Running `cs (s: string)` encloses the string `s` into the `<esc>\[<code>m` control sequence. *)
let cs s = esc ("[" ^ s ^ "m")

(** Global color types.
ANSI :
| foreground | background | name |
| --- | --- | --- |
| 30 | 40 |	Black |
| 31 | 41 |	Red |
| 32 | 42 |	Green |
| 33 | 43 |	Yellow |
| 34 | 44 |	Blue |
| 35 | 45 |	Magenta |
| 36 | 46 |	Cyan |
| 37 | 47 |	White |
| 90 | 100 |	Bright Black |
| 91 | 101 |	Bright Red |
| 92 | 102 |	Bright Green |
| 93 | 103 |	Bright Yellow |
| 94 | 104 |	Bright Blue |
| 95 | 105 |	Bright Magenta |
| 96 | 106 |	Bright Cyan |
| 97 | 107 |	Bright White |
*)
type color_type = 
  | Black | Red | Green | Yellow | Blue | Magenta | Cyan | White
  | BrightBlack | BrightRed | BrightGreen | BrightYellow | BrightBlue | BrightMagenta | BrightCyan | BrightWhite


(** `int` ANSI color code for 4-bit foreground. *)
let foreground4 = function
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

(** `int` ANSI color code for 4-bit background. *)
let background4 c = foreground4 c + 10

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
  | Foreground c -> foreground4 c
  | Background c -> background4 c

(** Format a *control sequence* from a list of int. *)
let code l = cs (String.concat ";" (List.map string_of_int l))

(** Formats a *control sequence* for style and foreground. *)
let code_col s f = code [style s; foreground4 f]

(** Formats a *control sequence* for style, foreground and background. *)
let code_full s f b = code [style s; foreground4 f; background4 b]

type rgb256 = { red: int; green: int; blue: int }
type hsv1 = { hue: float; saturation: float; value: float }

let rgb r g b = if List.exists (fun x -> x < 0 || x > 255) [r; g; b]
  then failwith (Format.sprintf "(X) rgb(r=%d, g=%d, b=%d)" r g b)
  else { red=r; green=g; blue=b } 

(** Create a HSV color with `hsv h s v`. `h`, `s`, `v` must be in \[0; 1\]*)
let hsv h s v = if List.exists (fun x -> x < 0.0 || x > 1.0) [h; s; v]
  then failwith (Format.sprintf "(X) hsv(h=%f, s=%f, v=%f)" h s v)
else { hue=h; saturation=s; value=v }

let rgb_of_hsv hsv =
  let i8 v = int_of_float (v *. 256.0) in
  let clamp v = max 0 (min v 255) in 
  let { hue=h; saturation=s; value=v } = hsv in
  let v'= clamp (i8 v) in 
  if s = 0.0 then rgb v' v' v'
  else 
    let h' = if h = 1.0 then 0.0 else h in
    let i = int_of_float (h' *. 6.0) in
    let f = h *. 6.0 -. Float.floor (h *. 6.0) in
    let w = clamp (i8 (v *. (1.0 -. s))) in
    let q = clamp (i8 (v *. (1.0 -. s *. f))) in
    let t = clamp (i8 (v *. (1.0 -. s *. (1.0 -. f)))) in
    match i with
    | 0 -> rgb v' t w
    | 1 -> rgb q v' w
    | 2 -> rgb w v' t
    | 3 -> rgb w q v'
    | 4 -> rgb t w v'
    | _ -> rgb v' w q


(** 
Get a single `int` from a given `rgb` triplet 
According to 8-bit encoding ANSI specification :
```
16 + 36 × r + 6 × g + b
```
*)
let int8_of_rgb rgb = 
  let i6 v = v * 5 / 255 in
  let { red=r; green=g; blue=b } = rgb in
  16 + 36 * (i6 r) + 6 * (i6 g) + (i6 b)

(** Formats a *control sequence* for 8-bits foreground color. *) 
let code_fg8 rgb = code [38; 5; int8_of_rgb rgb]
let code_bg8 rgb = code [48; 5; int8_of_rgb rgb]

(** Formats a *control sequence* for 24-bits foreground color. *)
let code_fg24 rgb = let { red=r; green=g; blue=b } = rgb in 
  code [38; 2; r; g; b]

let code_bg24 rgb = let { red=r; green=g; blue=b } = rgb in 
  code [48; 2; r; g; b]

(** Reset all lasting stylings. *)
let fin = code [0]

module ControlSequenceRegister = struct
  let foregrounds = [
    Black; Red; Green; Yellow; Blue; Magenta; Cyan; White; 
    BrightBlack; BrightRed; BrightGreen; BrightYellow; BrightBlue; BrightMagenta; BrightCyan; BrightWhite;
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
          code cs;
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
