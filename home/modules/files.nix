{
  pkgs,
  ...
}:

let
  zshCompletions = pkgs.fetchFromGitHub {
    owner = "zsh-users";
    repo = "zsh-completions";
    rev = "master";
    sha256 = "sha256-BcCUgFiMPLYIlr57FbLIIaSgE5y0z3s3v2piUx0taXo=";
  };

in
{
  home.file.".config/hypr".source = ../../config/hypr;
  home.file.".config/tofi".source = ../../config/tofi;
  # home.file.".config/nvim".source = ../../config/nvchad;
  home.file.".zsh/plugins/zsh-completions".source = zshCompletions;
}
