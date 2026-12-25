{ tools, ... }:
{
  imports =
    map tools.relative [
      "modules/common"
    ]
    ++ tools.scan ./.;
}
