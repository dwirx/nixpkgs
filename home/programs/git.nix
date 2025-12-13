{ ... }: {
  programs.git = {
    enable = true;
    aliases = {
      # Basic shortcuts
      a = "add";
      cm = "commit -m";
      st = "status";
      br = "branch";
      ch = "checkout";

      # Combined commands
      aa = "!git add -A && git status";
      cma = "!git add -A && git commit -m";
      ac = "!git add . && git commit -m \"$1\" && :";
      acp = "!git add . && git commit -m \"$1\" && git push";
      acnc = "git add . && git commit --allow-empty-message -m \"\"";

      # Push shortcuts
      shove = "!git add . && git commit -m \"$1\" && git push origin && :";
      shovenc = "!git add . && git commit --allow-empty-message -m \"\" && git push origin";

      # History viewing
      hist = "log --pretty=format:'%C(yellow)%h\\ %ad%Cred%d\\ %Creset%s%Cgreen\\ [%cn]' --decorate --date=short";
      histf = "log --pretty=format:'%C(yellow)%h%Cred%d\\ %Creset%s%Cgreen\\ [%cn]' --decorate --numstat";
      histg = "log --graph --pretty=format:'%C(yellow)%h\\ %ad%Cred%d\\ %Creset%s%Cgreen\\ [%cn]' --decorate --date=short";

      # Utilities
      whois = "!sh -c 'git log -i -1 --pretty=\"format:%an <%ae>\n\" --author=\"$1\"' -";
      al = "!git config -l | grep alias | cut -c 7-";
      browse = "!open `git remote -v | grep fetch | awk '{print $2}' | sed 's=git@=https://=' | sed 's=com:=com/='`";
    };
  };

  programs.gh.enable = true;
}
