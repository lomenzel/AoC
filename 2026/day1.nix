(rec {
  plib = (import <nixpkgs> { }).lib;
  lib = import ../lib.nix plib;
  part1 =
    input:
    input
    |> plib.splitString "\n"
    |> builtins.filter (e: e != "")
    |> builtins.map (e: builtins.fromJSON e)
    |> (curr: builtins.sort (a: b: (lib.count a curr) > (lib.count b curr)) curr)
    |> plib.lists.unique
    |> plib.take 3
    |> lib.product;
  part2 =
    input:
    input
    |> plib.splitString "\n"
    |> builtins.filter (e: e != "")
    |> builtins.map (e: builtins.fromJSON e)
    |> (curr: builtins.sort (a: b: (lib.count a curr) < (lib.count b curr)) curr)
    |> plib.lists.unique
    |> plib.take 3
    |> lib.product;
  solutions = {
    part1 = builtins.readFile ./day1.input |> part1;
    part2 = builtins.readFile ./day1.input |> part2;
  };
  tests = {
    part1 = [
      {
        input = ''
          57
          57
          55
          57
          76
          78
          57
          45
          43
          78
          43
          76
          43
          78
          57
          45
          57
          76
          43
          43
          76
        '';
        expected = 186276;
      }
    ];
    part2 = [
      {
        input = (builtins.head tests.part1).input;
        expected = 193050;
      }
    ];
  };
}).solutions
