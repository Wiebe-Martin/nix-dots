{ pkgs, config, ... }:

{
  home.sessionVariables.BROWSER = "firefox";

  xdg.mimeApps = {
    enable = true;

    defaultApplications = {
      "text/html" = [ "firefox.desktop" ];
      "application/xhtml+xml" = [ "firefox.desktop" ];
      "x-scheme-handler/http" = [ "firefox.desktop" ];
      "x-scheme-handler/https" = [ "firefox.desktop" ];
      "x-scheme-handler/about" = [ "firefox.desktop" ];
      "x-scheme-handler/unknown" = [ "firefox.desktop" ];
    };
  };

  programs.firefox = {
    enable = true;

    languagePacks = [ "en-US" ];

    # Keep the legacy profile path: Firefox actually uses ~/.mozilla/firefox
    # here, and HM switches its default to the XDG path at stateVersion 26.05,
    # which would silently untheme the browser again.
    configPath = ".mozilla/firefox";

    # Adopt the existing active profile in ~/.mozilla/firefox so stylix
    # themes the profile Firefox actually uses.
    profiles.default = {
      id = 0;
      isDefault = true;
      path = "pvwqj0j4.default";
      # stylix.targets.firefox.colorTheme writes extensions.settings
      extensions.force = true;

      settings = {
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        "widget.gtk.rounded-bottom-corners.enabled" = false;
        "sidebar.revamp.round-content-area" = false;
      };

      userChrome = ''
        * {
          border-radius: 0 !important;
        }
      '';
    };

    policies = {
      # Updates & Background Services
      AppAutoUpdate = false;
      BackgroundAppUpdate = false;

      # Feature Disabling
      DisableFirefoxStudies = true;
      DisableFirefoxAccounts = true;
      DisableFirefoxScreenshots = true;
      DisableProfileImport = true;
      DisableProfileRefresh = true;
      DisableSetDesktopBackground = true;
      DisablePocket = true;
      DisableTelemetry = true;
      DisableFormHistory = true;

      # Access Restrictions
      BlockAboutConfig = false;
      BlockAboutProfiles = false;
      BlockAboutSupport = false;

      # UI and Behavior
      DisplayMenuBar = "never";
      DontCheckDefaultBrowser = true;
      DefaultDownloadDirectory = "${config.home.homeDirectory}/Downloads";

      # Extensions
      ExtensionSettings =
        let
          moz = short: "https://addons.mozilla.org/firefox/downloads/latest/${short}/latest.xpi";
        in
        {
          "*".installation_mode = "blocked";

          "uBlock0@raymondhill.net" = {
            install_url = moz "ublock-origin";
            installation_mode = "force_installed";
          };

          # Installed by stylix (stylix.targets.firefox.colorTheme);
          # must be allowed explicitly because of the "*" = blocked rule above.
          "FirefoxColor@mozilla.com" = {
            install_url = moz "firefox-color";
            installation_mode = "force_installed";
          };
        };
    };
  };
}
