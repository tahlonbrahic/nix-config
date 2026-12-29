{ pkgs, ... }:

{
  console.keyMap = "us";

  i18n = {
    defaultLocale = "en_US.UTF-8";

    inputMethod = {
      ibus.engines = with pkgs.ibus-engines; [ mozc pinyin uniemoji ];
      type = "ibus";
    };

    supportedLocales = [ "all" "ja_JP.UTF-8" "zh_CN.UTF-8" "zh_TW.UTF-8" ];
  };

  time.timeZone = "America/New_York";

  environment.variables = {
    LANG = "en_US.UTF-8";
    LC_ALL = "en_US.UTF-8";
  };

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };
}

