{
  programs.zathura = {
    enable = true;

    options = {
      selection-clipboard = "clipboard";

      recolor = "true";
      recolor-keephue = "true";
    };
  };

  xdg.mimeApps = {
    enable = true;

    defaultApplications = {
      "application/pdf" = [ "org.pwmt.zathura.desktop" ];
    };
  };
}
