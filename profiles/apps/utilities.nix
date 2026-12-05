{ moduleHelpers, ... }:
{
  myConfig.apps.utilities = moduleHelpers.mkDefaults {
    math = {
      geometry = true;
      plotting = true;
    };
    geography.enable = true;

    tools = {
      system = true;
      network = true;
      cli = true;
      security = true;
      archive = true;
    };

    compress.enable = true;

    antivirus.enable = true;
  };
}
