# A pin for each output of each attribute in dir. Pin names are attribute
# names, plus the output name for outputs other than "out".
dir:
let
  set = import dir;
  pinsOf =
    attr:
    map (output: {
      name = if output == "out" then attr else "${attr}-${output}";
      path = set.${attr}.${output}.outPath;
    }) set.${attr}.outputs;
in
builtins.concatMap pinsOf (builtins.attrNames set)
