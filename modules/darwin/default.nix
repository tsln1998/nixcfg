{ tools, ... }:
{
  imports =
    map tools.relative [
      "modules/shared"
    ]
    ++ tools.scan ./.;
}
