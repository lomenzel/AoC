(rec {
  plib = (import <nixpkgs> { }).lib;
  lib = import ../lib.nix plib;
  part1 =
    input:
    input
    |> plib.splitString ""
    |> builtins.filter (e: e != "" && e != "\n")
    #|> plib.tail
    |>
      builtins.foldl'
        (
          acc: curr:
          let
            pattern = "roygbv" |> plib.splitString "" |> builtins.filter (e: e != "");
            from = plib.lists.findFirstIndex (e: e == acc.pos) null pattern;
            to = plib.lists.findFirstIndex (e: e == curr) null pattern;
            stepSize = (if from < to then to - from else 6 - (from - to));

          in
          {
            pos = curr;
            distance = acc.distance + stepSize;
            # steps = acc.steps ++ [ stepSize ];
          }

        )
        {
          pos = "r";
          distance = 0;
          steps = [ ];
        };
  part2 =
    input:
    input
    |> plib.splitString ""
    |> builtins.filter (e: e != "" && e != "\n")
    |> builtins.sort (
      a: b:
      let
        pattern = "oygbvr" |> plib.splitString "" |> builtins.filter (e: e != "");
        ia = plib.lists.findFirstIndex (e: e == a) null pattern;
        ib = plib.lists.findFirstIndex (e: e == b) null pattern;
      in
      ia > ib
    )
    |>
      builtins.foldl'
        (
          acc: curr:
          let
            pattern = "roygbv" |> plib.splitString "" |> builtins.filter (e: e != "");
            from = plib.lists.findFirstIndex (e: e == acc.pos) null pattern;
            to = plib.lists.findFirstIndex (e: e == curr) null pattern;
            stepSize = (if from < to then to - from else 6 - (from - to));

          in
          {
            pos = curr;
            distance = acc.distance + stepSize;
            #steps = acc.steps ++ [ stepSize ];
          }

        )
        {
          pos = "r";
          distance = 0;
          steps = [ ];
        };
  solutions = {
    part1 =
      builtins.readFile ./day2.input
      #"roygbv"
      |> part1;
    part2 = builtins.readFile ./day2.input |> part2;
  };
}).solutions
