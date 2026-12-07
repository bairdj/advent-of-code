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

let parse_program program =
  program |> String.to_seq |> Seq.map parse_waypoint |> List.of_seq

let rec seek goal steps horizon =
  match Seq.uncons horizon with
  | Some (x, rest) when x = goal -> (steps, rest)
  | Some (_, rest) -> seek goal (steps + 1) rest
  | None -> raise (Invalid_argument "Bad")

let rec move (acc : int) (program : waypoint list) horizon =
  match program with
  | [] -> acc
  | next :: rest ->
      let advanced, h = seek next 1 horizon in
      move (acc + advanced) rest h

let main () =
  let program =
    In_channel.with_open_text "inputs/day_02.txt" In_channel.input_all
    |> String.trim |> parse_program
  in
  let part_1 = move 0 program (Seq.drop 1 world) in
  Printf.printf "Part 1: %d" part_1


let () = main ()
