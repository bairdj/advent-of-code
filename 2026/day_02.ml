type waypoint = Red | Orange | Yellow | Green | Blue | Violet

exception Invalid_waypoint of char

let parse_waypoint = function
  | 'r' -> Red
  | 'o' -> Orange
  | 'y' -> Yellow
  | 'g' -> Green
  | 'b' -> Blue
  | 'v' -> Violet
  | c -> raise (Invalid_waypoint c)

let index_of = function
  | Red -> 0
  | Orange -> 1
  | Yellow -> 2
  | Green -> 3
  | Blue -> 4
  | Violet -> 5

let delta x y =
  let idx_x = index_of x in
  let idx_y = index_of y in
  let diff = idx_y - idx_x in
  if diff > 0 then diff else 6 + diff

let parse_program program =
  program |> String.to_seq |> Seq.map parse_waypoint |> List.of_seq

let rec seek goal steps horizon =
  match Seq.uncons horizon with
  | Some (x, rest) when x = goal -> (steps, rest)
  | Some (_, rest) -> seek goal (steps + 1) rest
  | None -> raise (Invalid_argument "Bad")

let rec move acc program cur =
  match program with
  | [] -> acc
  | next :: rest ->
      let advanced = delta cur next in
      move (acc + advanced) rest next

(** Remove only one element matching x **)
let rec remove_one x = function
  | [] -> []
  | hd :: tl when hd = x -> tl
  | hd :: tl -> hd :: remove_one x tl

(** Get the maximal move from the current waypoint given the destinations
    remaining in program. Order by delta in descending order, then return the
    move and deduct that waypoint from the program **)
let max_move program cur =
  let max =
    program
    |> List.sort_uniq (fun a b -> Int.compare (delta cur b) (delta cur a))
    |> List.hd
  in
  (max, delta cur max, remove_one max program)

let rec solve_part_2 acc program cur =
  match program with
  | [] -> acc
  | p ->
      let new_pos, advance, remainder = max_move program cur in
      solve_part_2 (acc + advance) remainder new_pos

let main () =
  let program =
    In_channel.with_open_text "inputs/day_02.txt" In_channel.input_all
    |> String.trim |> parse_program
  in
  let part_1 = move 0 program Red in
  Printf.printf "Part 1: %d\n" part_1;
  let part_2 = solve_part_2 0 program Red in
  Printf.printf "Part 2: %d" part_2

let () = main ()
