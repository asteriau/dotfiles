{ config, ... }:
let
  toolbars = {
    placements = {
      nav-bar = [
        "back-button"
        "forward-button"
        "stop-reload-button"
        "urlbar-container"
        "downloads-button"
        "unified-extensions-button"
      ];
      TabsToolbar = [
        "tabbrowser-tabs"
        "new-tab-button"
      ];
      toolbar-menubar = [ "menubar-items" ];
      PersonalToolbar = [ "personal-bookmarks" ];
      vertical-tabs = [ ];
      unified-extensions-area = [ "ublock0_raymondhill_net-browser-action" ];
      widget-overflow-fixed-list = [ ];
    };
    seen = [
      "reset-pbm-toolbar-button"
      "smartwindow-group-tabs-button"
      "ai-window-toggle"
      "developer-button"
      "screenshot-button"
      "ublock0_raymondhill_net-browser-action"
    ];
    dirtyAreaCache = [
      "nav-bar"
      "TabsToolbar"
      "vertical-tabs"
      "PersonalToolbar"
      "toolbar-menubar"
      "unified-extensions-area"
    ];
    currentVersion = 28;
    newElementCount = 3;
  };
in
{
  programs.firefox = {
    enable = true;
    configPath = "${config.xdg.configHome}/mozilla/firefox";

    profiles.default = {
      id = 0;
      path = "m2pxsk29.default";
      isDefault = true;

      settings = {
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;

        # Dark everywhere, no title bar, toolbars as laid out above
        "browser.theme.toolbar-theme" = 0;
        "browser.theme.content-theme" = 0;
        "layout.css.prefers-color-scheme.content-override" = 0;
        "browser.tabs.inTitlebar" = 0;
        "browser.uiCustomization.state" = builtins.toJSON toolbars;
        "browser.toolbars.bookmarks.visibility" = "never";
        "browser.download.autohideButton" = true;
        "extensions.unifiedExtensions.button.always_visible" = false;
        "sidebar.revamp" = false;
        "browser.toolbarbuttons.introduced.sidebar-button" = true;

        # No AI features
        "browser.ai.control.default" = "blocked";
        "browser.ml.chat.enabled" = false;
        "browser.ml.chat.menu" = false;
        "browser.ml.chat.page" = false;
        "browser.ml.chat.shortcuts" = false;
        "browser.ml.chat.sidebar" = false;
        "browser.ml.linkPreview.enabled" = false;
        "browser.tabs.groups.smart.enabled" = false;
        "browser.tabs.groups.smart.userEnabled" = false;
        "browser.smartwindow.enabled" = false;

        # A quiet new tab page: search and top sites only
        "browser.newtabpage.activity-stream.showSponsored" = false;
        "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
        "browser.newtabpage.activity-stream.feeds.section.topstories" = false;
        "browser.newtabpage.activity-stream.feeds.section.highlights" = false;
        "browser.newtabpage.activity-stream.showWeather" = false;
        "browser.newtabpage.activity-stream.widgets.enabled" = false;

        # Address bar suggestions from your own history, bookmarks and search only
        "browser.urlbar.suggest.trending" = false;
        "browser.urlbar.suggest.quickactions" = false;
        "browser.urlbar.suggest.weather" = false;
        "browser.urlbar.suggest.yelp" = false;
        "browser.urlbar.suggest.mdn" = false;
        "browser.urlbar.suggest.addons" = false;
        "browser.urlbar.suggest.wikipedia" = false;
        "browser.urlbar.suggest.sports" = false;
        "browser.urlbar.suggest.importantDates" = false;
      };

      userChrome = builtins.readFile ./firefox/userChrome.css;
      userContent = builtins.readFile ./firefox/userContent.css;
    };
  };

  # flags live in chrome-flags.conf (misc.nix)
  programs.chromium = {
    enable = true;
    extensions = [
      { id = "cjpalhdlnbpafiamejdnhcphjbkeiagm"; } # uBlock Origin
    ];
  };
}
