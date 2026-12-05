{ moduleHelpers, ... }:
{
  myConfig.apps.utilities = moduleHelpers.mkDefaults {
    electronic = {
      design = true;
      diagnostics = true;
    };
    flashing.enable = true;
    tools.crackingPassword = true;
  };

  myConfig.apps.desktop = moduleHelpers.mkDefaults {
    printing3d.enable = true;
  };
}
