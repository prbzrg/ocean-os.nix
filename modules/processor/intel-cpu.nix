{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    hardware = {
      cpu = {
        intel = {
          updateMicrocode = true;
          sgx = {
            provision = {
              enable = true;
            };
          };
        };
      };
    };
  
    services = {
      irqbalance = {
        enable = true;
      };
    };
  };

  meta = {
  };
}
