{pkgs, ...}: {
  programs.git = {
    enable = true;
    lfs.enable = true;
    settings = {
      diff.tool = "nvimdiff";
      difftool.prompt = false;
      fetch.recurseSubmodules = true;
      init.defaultBranch = "main";
    };
  };
}
