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
          type = "cpu";
          key = " ";
          showPeCoreCount = true;
          keyColor = "green";
        }
        {
          type = "gpu";
          key = " ";
          keyColor = "green";
        }
        {
          type = "memory";
          key = " ";
          keyColor = "green";
        }
        {
          type = "display";
          key = "󰍹 ";
          keyColor = "green";
        }
        {
          type = "disk";
          key = " ";
          keyColor = "green";
        }
        {
          type = "separator";
          string = "-";
        }
        {
          type = "os";
          key = " ";
          keyColor = "yellow";
        }
        {
          type = "packages";
          key = " ";
          keyColor = "yellow";
        }
        {
          type = "shell";
          key = " ";
          keyColor = "yellow";
        }
        {
          type = "terminal";
          key = " ";
          keyColor = "yellow";
        }
        {
          type = "wm";
          key = "wm";
          keyColor = "yellow";
        }
        {
          type = "uptime";
          key = " ";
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
              15
            ];
          };
          brightness = "default";
        }
      ];
    };
  };
}
