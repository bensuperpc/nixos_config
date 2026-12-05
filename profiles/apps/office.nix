{ moduleHelpers, ... }:
{
  myConfig.apps.desktop = moduleHelpers.mkDefaults {
    office = {
      suite = true;
      writing = true;
      notes = true;
    };

    printing.enable = true;

    fonts.nerdFonts = true;
  };
}
