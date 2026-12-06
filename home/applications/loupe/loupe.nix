{ pkgs, lib, ... }:

let
  imageMimeTypes = [
    "image/avif"
    "image/bmp"
    "image/gif"
    "image/heic"
    "image/heif"
    "image/jpeg"
    "image/jxl"
    "image/png"
    "image/qoi"
    "image/svg+xml"
    "image/tiff"
    "image/vnd.microsoft.icon"
    "image/webp"
    "image/x-bmp"
    "image/x-icon"
    "image/x-tga"
  ];
in
{
  home.packages = [ pkgs.loupe ];

  xdg.mimeApps = {
    enable = true;

    defaultApplications = lib.genAttrs imageMimeTypes (_: [ "org.gnome.Loupe.desktop" ]);
  };
}
