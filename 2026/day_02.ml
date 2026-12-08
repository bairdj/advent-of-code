type waypoint = Red | Orange | Yellow | Green | Blue | Violet

exception Invalid_waypoint of char
exception Unreachable_waypoint of waypoint

let world =
  Seq.cycle (Array.to_seq [| Red; Orange; Yellow; Green; Blue; Violet |])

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


let main () =
  let program =
    In_channel.with_open_text "inputs/day_02.txt" In_channel.input_all
    |> String.trim |> parse_program
  in
  let part_1 = move 0 program Red in
  Printf.printf "Part 1: %d" part_1

let () = main ()
