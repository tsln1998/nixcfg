{ tools, ... }:
{
  imports =
    map tools.relative [
      "profiles/home/common"
    ]
    ++ tools.files ./.;
}
