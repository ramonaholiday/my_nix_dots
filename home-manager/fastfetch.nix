{
  pkgs,
  lib,
  ...
}: {
  programs.fastfetch = {
    enable = true;
    settings = {
      modules = [
      	{
      	  type = "title";
      	  color = {
      	  	"user" = "";
      	  	"at" = "";
      	  	"host" = "";
      	  };
      	}
      	{
      	  type = "separator";
      	  string = "-";
      	}
        {
          type = "memory";
          key = "Memory";
          keyIcon = "";
          keyColor = "green";
        }
        {
          type = "disk";
          key = "Disk";
          keyIcon = " ";
          keyColor = "green";
        }
        {
          type = "battery";
          key = "Battery";
          keyColor = "green";
        }
        {
          type = "separator";
          string = "-";
        }
        {
          type = "os";
          key = "OS";
          keyColor = "yellow";
        }
        {
          type = "packages";
          key = "Pkgs";
          keyColor = "yellow";
        }
        {
          type = "shell";
          key = "SH";
          keyColor = "yellow";
        }
        {
          type = "wm";
          key = "WM";
          keyColor = "yellow";
        }
        {
          type = "uptime";
          key = "Uptime";
          keyIcon = "";
          keyColor = "blue";
        }
        {
          type = "separator";
          string = "-";
        }
        {
          type = "colors";
          keyIcon = "󰘍";
          symbol = "block";
          paddingLeft = 0;
          block = {
            width = 3;
            range = [
              0
              7
            ];
          };
          brightness = "default";
        }
      ];
    };
  };
}
