{ lib, moduleHelpers, ... }:
{
  myConfig.gui = {
    desktop = lib.mkDefault "plasma";
    plasma = moduleHelpers.mkDefaults {
      integration = true;
      utilities = true;
      multimedia = true;
      education = true;
    };
  };
}
