{ pkgs, inputs, ... }:

{
  imports = [
    ./common.nix
    inputs.xremap-nix.homeManagerModules.default
  ];

  home.packages = with pkgs; [
    firefox
    mpv
  ];

  gtk.enable = true;
  gtk.gtk3.extraConfig = {
    gtk-application-prefer-dark-theme = true;
  };

  services.xremap = {
    enable = true;
    config = {
      modmap = [
        {
          name = "capslock to ctrl";
          remap = {
            "CapsLock" = "LeftCtrl";
          };
        }
      ];
      keymap = [
        {
          name = "emacs navigation";
          application.not = [ "com.mitchellh.ghostty" "URxvt" ];
          remap = {
            "C-p" = "up";
            "C-n" = "down";
            "C-f" = "right";
            "C-b" = "left";
            "C-h" = "backspace";
            # word motion is Ctrl+arrow on linux, not Alt+arrow as on darwin
            "M-f" = "C-right";
            "M-b" = "C-left";
          };
        }
        {
          name = "emacs editing";
          application.not = [ "com.mitchellh.ghostty" "URxvt" ];
          remap = {
            "C-a" = "home";
            "C-e" = "end";
            "C-d" = "delete";
            "C-k" = [ "S-end" "delete" ];
            "C-u" = [ "S-home" "delete" ];
            "C-w" = "C-backspace";
            "C-S-f" = "S-right";
            "C-S-b" = "S-left";
            "C-S-n" = "S-down";
            "C-S-p" = "S-up";
            "M-S-f" = "C-S-right";
            "M-S-b" = "C-S-left";
          };
        }
        {
          name = "darwin-style shortcuts";
          application.not = [ "com.mitchellh.ghostty" "URxvt" ];
          remap = {
            "Super-c" = "C-c";
            "Super-v" = "C-v";
            "Super-x" = "C-x";
            "Super-z" = "C-z";
            "Super-a" = "C-a";
          };
        }
        {
          name = "darwin-style shortcuts (terminal)";
          application.only = [ "com.mitchellh.ghostty" ];
          remap = {
            "Super-c" = "C-S-c";
            "Super-v" = "C-S-v";
          };
        }
        {
          name = "firefox shortcuts";
          application.only = [ "firefox" ];
          remap = {
            "Super-t" = "C-t";
            "Super-w" = "C-w";
            "Super-n" = "C-n";
            "Super-l" = "C-l";
            "Super-r" = "C-r";
            "Super-f" = "C-f";
            "Super-p" = "C-p";
            "Super-d" = "C-d";
            "Super-S-t" = "C-S-t";
          };
        }
      ];
    };
  };
}
