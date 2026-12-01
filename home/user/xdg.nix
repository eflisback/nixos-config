{ config, ... }:

let
  home = config.home.homeDirectory;
in
{
  xdg.userDirs = {
    enable = true;
    createDirectories = true;

    documents = "${home}/documents";
    download = "${home}/downloads";
    pictures = "${home}/pictures";
    videos = "${home}/videos";

    music = null;
    desktop = null;
    publicShare = null;
    templates = null;

    setSessionVariables = true;
  };

  gtk.gtk3.bookmarks = map (dir: "file://${dir}") (
    with config.xdg.userDirs;
    [
      documents
      download
      pictures
      videos
    ]
  );
}
