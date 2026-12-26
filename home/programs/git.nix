{
  programs.git = {
    enable = true;

    ignores = [
      ".DS_Store"
    ];

    settings = {
      user = {
        name = "westie";
        email = "298401656+westie-btw@users.noreply.github.com";
      };

      github.user = "westie-btw";

      init.defaultBranch = "main";

      core.editor = "nvim";

      pull.rebase = true;

      push.autoSetupRemote = true;
    };
  };
}
