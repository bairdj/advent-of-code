module IntMap = Map.Make (Int)

let parse_input p =
  In_channel.with_open_text p In_channel.input_lines |> List.map int_of_string

let increment = function None -> Some 1 | Some n -> Some (n + 1)

let frequencies data =
  List.fold_left (fun acc v -> IntMap.update v increment acc) IntMap.empty data

let ordered_freqs freqs =
  IntMap.to_list freqs |> List.sort (fun (_, a) (_, b) -> Int.compare b a)

let answer freqs =
  freqs |> List.take 3 |> List.map fst |> List.fold_left ( * ) 1

let main () =
  let ordered =
    frequencies (parse_input "inputs/day_01.txt") |> ordered_freqs
  in

  let part_1 = answer ordered in

  let part_2 = ordered |> List.rev |> answer in

  Printf.printf "Part 1: %d\n" part_1;
  Printf.printf "Part 2: %d\n" part_2

let () = main ()
