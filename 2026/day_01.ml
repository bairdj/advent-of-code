module IntMap = Map.Make (Int)

let parse_input p =
  In_channel.with_open_text p In_channel.input_lines |> List.map int_of_string

let increment = function None -> Some 1 | Some n -> Some (n + 1)

let frequencies data =
  List.fold_left (fun acc v -> IntMap.update v increment acc) IntMap.empty data

let top_k freqs k =
  IntMap.to_list freqs
  |> List.sort (fun (_, a) (_, b) -> Int.compare b a)
  |> List.take k

let main () =
  let freqs = frequencies (parse_input "inputs/day_01.txt") in

  let part_1 = top_k freqs 3 |> List.fold_left (fun acc (k, _) -> acc * k) 1 in

  Printf.printf "Part 1: %d" part_1

let () = main ()
