{ ... }:

{
  programs.git = {
    enable = true;

    settings = {
      user.name = "Romain Vacheret";
      user.email = "romain.vacheret@gmail.com";
      init.defaultBranch = "main";
    };
  };
}
