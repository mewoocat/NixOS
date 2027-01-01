{
  pkgs,
  inputs,
  ...
}: {
  # Config using options from nixpkgs (doesn't appear to support mods)
  /*
  nixpkgs.config.allowUnfree = true;
  # Runs on port 25565 by default
  services.minecraft-server.enable = true;
  services.minecraft-server.eula = true;
  services.minecraft-server.openFirewall = true;
  services.minecraft-server.dataDir = "/var/lib/minecraft";
  */
  networking.firewall.allowedTCPPorts = [
    25575 # rcon connections for ServerC
  ];

  # Config using nix-minecraft flake
  # https://github.com/Infinidoge/nix-minecraft
  imports = [
    inputs.nix-minecraft.nixosModules.minecraft-servers
  ];
  nixpkgs.overlays = [
    inputs.nix-minecraft.overlay # Adds minecraft related packages from nix-minecraft repo
  ];
  services.minecraft-servers = let
    # Naming convention: name - MC Version - Mod Version
    # this requires a .mrpack file
    modpack = pkgs.fetchModrinthModpack {
      #url = "https://cdn.modrinth.com/data/PROJECT_ID/versions/VERSION_ID/modpack.mrpack";
      packHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
      side = "server";
    };

    modpackLarionWorldGeneration = pkgs.fetchurl {
      url = "https://cdn.modrinth.com/data/rctNbbuL/versions/ojlLh0uS/larion-fabric-1.21.1-4.3.0.jar";
      sha256 = "sha256-L3mIjV8sTjEqdGitACgtPAFVM2QWyfJSTkHTMrb3dwM=";
    };

    fabricApi = pkgs.fetchurl {
      url = "https://cdn.modrinth.com/data/P7dR8mSH/versions/p96k10UR/fabric-api-0.119.4%2B1.21.4.jar";
      sha256 = "sha256-0YO6y4RRZ/CSZML5AyK37P/ogm3r2m9g5ZeIkmS+9K8=";
    };

    modListCommand = pkgs.fetchurl {
      url = "https://cdn.modrinth.com/data/Bx6i1J4x/versions/r9trhpT3/modscmd-fabric-1.0.2.jar";
      sha256 = "sha256-Rwpsy1/HSmCN+MkBttS1DIjkdZgt1YOOyKzOndmfDHw=";
    };
    # dependency of modListCommand
    mcPitanLib = pkgs.fetchurl {
      url = "https://cdn.modrinth.com/data/uNRoUnGT/versions/1AfjWvTE/mcpitanlib-4.0.7-1.21.4-fabric.jar";
      sha256 = "sha256-vZiEass98s3zMr+uwcdNB+26Wni5+W5pPHcLLpMoKt4=";
    };

    terralith = pkgs.fetchurl {
      url = "https://cdn.modrinth.com/data/8oi3bsk5/versions/MuJMtPGQ/Terralith_1.21.x_v2.5.8.jar";
      sha256 = "sha256-ADM6EwrDi3ucqTcACY1eAuBhK9wtNSKq2i825WAGIb8=";
    };

    # 26.2

    terralith-26_2-2_6_4 = pkgs.fetchurl {
      url = "https://cdn.modrinth.com/data/8oi3bsk5/versions/OxfI2n80/Terralith_26.2_v2.6.4.jar";
      sha256 = "sha256-2GfG80joacGeill56d0sRu0FjB7bRwkPaGPDLM5ISRc=";
    };
    lithostitched-26_2-1_8_0 = pkgs.fetchurl {
      url = "https://cdn.modrinth.com/data/XaDC71GB/versions/sGGUpIGT/lithostitched-1.8.0-fabric-26.2.jar";
      sha256 = "sha256-TXSo7CAjZXNSrgUfGmJwv/R0vzzEYBMQDv9fndu90CQ=";
    };

    better-nether-26_201_2 = pkgs.fetchurl {
      url = "https://cdn.modrinth.com/data/MpzVLzy5/versions/iBR9QMPF/better-nether-26.201.2.jar";
      sha256 = "sha256-q4tx8/9J3VZ2NR0zbcdr2xDqOcohAfyWP2dr8ZiPGjo=";
    };
    # deps
    fabricApi-26_2 = pkgs.fetchurl {
      url = "https://cdn.modrinth.com/data/P7dR8mSH/versions/ewUK83HI/fabric-api-0.161.0%2B26.2.jar";
      sha256 = "sha256-5bhYzrEykMJ04xy4iP9aGkDLkQZ+f/qwtbd1rsUeIWo=";
    };
    worldweaver-26_201_2 = pkgs.fetchurl {
      url = "https://cdn.modrinth.com/data/RiN8rDVs/versions/GHdiOIsp/worldweaver-26.201.2.jar";
      sha256 = "sha256-4ELsIBHRYT6vnn/D4nF58xsaG+cEtCcdA1WJppkUuKE=";
    };
    bclib-26_201_2 = pkgs.fetchurl {
      url = "https://cdn.modrinth.com/data/BgNRHReB/versions/7BfGRji6/bclib-26.201.2.jar";
      sha256 = "sha256-eXu4294MKCZdCMwxWBWH4sbrLzRKIM3hZU+4Gc2hGT0=";
    };

    famersDelight-26_1-3_6_26 = pkgs.fetchurl {
      url = "https://cdn.modrinth.com/data/7vxePowz/versions/RvMf1qzl/FarmersDelight-26.2-3.6.26%2Brefabricated.jar";
      sha256 = "sha256-FCoBZkl9gRyx/VUopi46C9HniFBq0nadMD0VnJvpHsI=";
    };

    friendsAndFoes-26_2-4_0_27 = pkgs.fetchurl {
      url = "https://cdn.modrinth.com/data/POQ2i9zu/versions/rJBCX3gG/friendsandfoes-fabric-4.0.27%2Bmc26.2.jar";
      sha256 = "sha256-lnkkoPmbAZ6l5P9JjbyYP+4Oym7gT7dagvpBJAsnuVw=";
    };

    resourcefulLib-5_0_4 = pkgs.fetchurl {
      url = "https://cdn.modrinth.com/data/G1hIVOrD/versions/4BbCbnE6/ResourcefulLib-5.0.4.jar";
      sha256 = "sha256-RmAoExYit/w9wcWuAxXYU2WqMSrpC7g2tI8YOOhYBWY=";
    };

    xareos-minimap-26_2-26_5_1 = pkgs.fetchurl {
      url = "https://cdn.modrinth.com/data/1bokaNcj/versions/VlMbRW2O/xaerominimap-fabric-26.2-26.5.1.jar";
      sha256 = "sha256-B18mKUfl5cAZLJw2Y5+mZyAMB40lfLZW3gtKPOLWUkA=";
    };

    # Spark - Performance Profiler
    spark-26_2 = pkgs.fetchurl {
      url = "https://cdn.modrinth.com/data/l6YH9Als/versions/e3hsPc1o/spark-1.10.187-fabric.jar";
      sha256 = "";
    };

    # Lithium - Server efficieny optimization
    lithium-26_2 = pkgs.fetchurl {
      url = "https://cdn.modrinth.com/data/gvQqBUqZ/versions/f7vZ0VWU/lithium-fabric-0.25.3%2Bmc26.2.jar";
      sha256 = "";
    };
  in {
    enable = true;
    eula = true;
    openFirewall = true;
    dataDir = "/srv/minecraft"; # Each server will be under a sub dir here
    servers = {
      ServerA = {
        enable = false;
        autoStart = true;
        # See https://minecraft.wiki/w/Server.properties for list of available properties
        serverProperties = {
          server-port = 25565; # default
          difficulty = 3;
          gamemode = 0; # survival
          cheats = true;
          max-players = 10;
          motd = "NixOS Minecraft server!";
          white-list = false;
          enable-rcon = false;
        };
        operators = {
          eXia_beep_boop = {
            uuid = "0b444121-e744-4c6b-a994-43d3b764e0ad";
            level = 4;
            bypassesPlayerLimit = true;
          };
        };
        #package = pkgs.fabricServers.fabric-1_21_4; # somethings wrong with the fabric version
        #package = pkgs.vanillaServers.vanilla; # works
        #package = pkgs.fabricServers.fabric.override { jre_headless = pkgs.openjdk25_headless; }; # works
        # works
        # If getting weird runtime errors, try deleting the minecraft server folder
        package = pkgs.fabricServers.fabric-1_21_4.override {
          loaderVersion = "0.19.3"; # Specific fabric loader version ... need to test if override is needed
        };
        symlinks = {
          mods = pkgs.linkFarmFromDrvs "mods" [
            modpackLarionWorldGeneration
            fabricApi
            modListCommand
            mcPitanLib
            terralith
          ];
        };
      };

      ServerB = {
        enable = true;
        autoStart = true;
        # See https://minecraft.wiki/w/Server.properties for list of available properties
        serverProperties = {
          server-port = 25566; # default
          difficulty = 3;
          gamemode = 0; # survival
          cheats = true;
          max-players = 10;
          motd = "Shelby's desires";
          white-list = false;
          enable-rcon = false;
        };
        operators = {
          eXia_beep_boop = {
            uuid = "0b444121-e744-4c6b-a994-43d3b764e0ad";
            level = 4;
            bypassesPlayerLimit = true;
          };
        };
        package = pkgs.fabricServers.fabric-26_2.override {
          loaderVersion = "0.19.3";
          jre_headless = pkgs.openjdk25_headless; # fabric 26.2 needs jdk 25
        };
        symlinks = {
          mods = pkgs.linkFarmFromDrvs "mods" [
            terralith-26_2-2_6_4
            lithostitched-26_2-1_8_0
            better-nether-26_201_2
            fabricApi-26_2
            worldweaver-26_201_2
            bclib-26_201_2
            famersDelight-26_1-3_6_26
            friendsAndFoes-26_2-4_0_27
            resourcefulLib-5_0_4
            xareos-minimap-26_2-26_5_1
          ];
        };
      };

      # 1.21.1
      ServerC = let
        fabricApi = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/P7dR8mSH/versions/Mys3P7lK/fabric-api-0.116.17%2B1.21.1.jar";
          sha256 = "sha256-eaxEtAeArL2ISzTFC+HjmvaChH5fXLOx/d7qp2jc6AA=";
        };
        cobblemon = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/MdwFAVRL/versions/PdOzYHKU/Cobblemon-fabric-1.8.4%2B1.21.1.jar";
          sha256 = "sha256-d8SGay5MOK+0iO0Jti/9JynOKR3Hk/ypwFXAh/CwOXg=";
        };
        terralith = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/8oi3bsk5/versions/eWDLFabb/Terralith_1.21.x_v2.6.2.jar";
          sha256 = "sha256-nNTUAv3g9SPltDCsj9R5zgWup6UP4MjCaQH192knIhQ=";
        };
        lithostitched = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/XaDC71GB/versions/GZFp8lnS/lithostitched-1.8.1-fabric-21.1.jar";
          sha256 = "sha256-BJgPfmZwMvyJxhxMJkVlwVZLKAjFfaUtz+Qn/qH+4dE=";
        };
        teletransportationAcceptTPA = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/6h6n9XJ9/versions/Si2A8zdz/tpa-1.3.1.jar";
          sha256 = "sha256-QDwF/l/Xba61rdWNdqn8+d6+yAlbTquw5cf/8q8iQ40=";
        };
        cobblemonAdditions = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/W2pr9jyL/versions/NVitD9gY/cobblemon-additions-4.3.0.jar";
          sha256 = "sha256-MzkWwtKmRpN5QuG0+p5+rw9/VG3D3A3vkMkLL/82MrM=";
        };
        cobbleDollars = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/s7N7AsqL/versions/NQdxKsW7/CobbleDollars-fabric-2.0.0%2BBeta-6.1%2B1.21.1.jar";
          sha256 = "sha256-oAdSPi3YxvR+3JFNM9Jq0KhgoBJAOOHsYwOlk6kZwbQ=";
        };
        radicalCobblemonTrainers = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/lRwTUnD7/versions/rgfBfnW9/rctmod-fabric-1.21.1-0.19.2-beta.jar";
          sha256 = "sha256-Lj0sYQEpAPz1qVfilnYmmVj6zKWT3rx6nglROFRqywo=";
        };
        forgeConfigAPIPort = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/ohNO6lps/versions/N5qzq0XV/ForgeConfigAPIPort-v21.1.6-1.21.1-Fabric.jar";
          sha256 = "sha256-LjqPDjvahafXInIOfOh5y9nQKNk5XG/CJNMps8mC2bE=";
        };
        radicalCobblemonTrainersAPI = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/CBfM2yw7/versions/DoQNDXAU/rctapi-fabric-1.21.1-0.16.2-beta.jar";
          sha256 = "sha256-AlNBE3ANHd/N0cGwD99CY3QTgEdz+OZ0N6gjFQgJvRU=";
        };
        architecturyAPI = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/lhGA9TYQ/versions/Pzc2FP5K/architectury-13.0.11-fabric.jar";
          sha256 = "sha256-qxfVx9jYyTzHE0N+1Cbw/w1vgCpI//DFeam9OqqDPv0=";
        };
        radGyms = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/eF8kqlHd/versions/phkPsqy1/rad-gyms-fabric-0.5.2.jar";
          sha256 = "sha256-/ni8QYxXt5MvKUOoJK2U8tPnZ8eIC9z7XMX+9feWrfI=";
        };
        cobblemonPokeNav = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/bI8Nt3uA/versions/wq3mHFqw/cobblenav-fabric-2.4.2.jar";
          sha256 = "sha256-7YvWblkORxa4/zJ4NaZGIUEp70d8nFJsV988BOCyZvk=";
        };
        cobblemonBattleMusic = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/n3D4BPgL/versions/ia9JTCJa/blackwhite-battle-music-1.2.jar";
          sha256 = "sha256-RmX+rXWr/XwfZvzRSKK5eo96GplOqDMpJavM0tmXev8=";
        };
        cobblemonIntros = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/gG3mz6AL/versions/FQY0xvNo/CobblemonIntros-1.0.0.jar";
          sha256 = "sha256-9DHUS8BM39WmG0NDrsk12tBzY4vfouMpGsEBg8Drz+I=";
        };
        # WARNING: Has some sort of bug that causes crash related to Zekrom
        cobblemonLegendaryMonuments-8_1 = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/m6RyHSbV/versions/F6Ub0Gga/legendarymonuments-fabric-1.21.1-8.1-Love_for_All.jar";
          sha256 = "sha256-ZMBNsdl1fFLSzIBc3CQmiNuMPYN6F1AFk8UJW2Zng7M=";
        };
        # WARNING: Bug with trainer battles https://github.com/gitoido-mc/rad-gyms/issues/150
        # Fix: Add this zip to world/datapacks/ directory on server https://cdn.discordapp.com/attachments/1562643238786043974/1562645019137937408/dojo_loot_fix_v2.zip?ex=6b390155&is=6b37afd5&hm=2394a3665f58b955dec6b6f65376839e320936ac319721e15a2a45c91e70a528&
        cobblemonLegendaryMonuments-8_2 = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/m6RyHSbV/versions/dcZ53MPy/legendarymonuments-fabric-1.21.1-8.2-Keep-Fighting.jar";
          sha256 = "sha256-agrwkyGWTbaiQGYxhR8ybZnAPcQZd55w7z972DTsYpY=";
        };
        accessories = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/jtmvUHXj/versions/YZ9RWTNl/accessories-fabric-1.1.0-beta.54%2B1.21.1.jar";
          sha256 = "sha256-XtqyEKKDrGauESat+PQ9fzCovc9U7l+vzxJ61d27Cio=";
        };
        chipped = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/BAscRYKm/versions/6h2mVZcb/chipped-fabric-1.21.1-4.0.2.jar";
          sha256 = "sha256-FyHJQ2X9jS08P9ysfvv9fmBdqn37itxMEmxbveKCDHk=";
        };
        resourcefulLib = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/G1hIVOrD/versions/Hf91FuVF/resourcefullib-fabric-1.21-3.0.12.jar";
          sha256 = "sha256-kwZMWv+Fv15jhUcPMR/Rx94XL1iwL++x0pINt2+M2LU=";
        };
        athena = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/b1ZV3DIJ/versions/JfyYsWKP/athena-fabric-1.21.1-4.0.6.jar";
          sha256 = "sha256-4XqthMaQrE5GMApBgLOuQHf/pPUm28gtEXr7v/Tug+Q=";
        };
        cobblemonMegaShowdown = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/SszvX85I/versions/pToIDLtC/mega_showdown-fabric-1.3.3%2B1.8.4%2B1.21.1-release.jar";
          sha256 = "sha256-sQYu/i5bwCYdq/mjnR8Pm4gFgEISDqzJ+RzOpsvp1No=";
        };
        owo-lib = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/ccKDOlHs/versions/m3XmDd8j/owo-lib-0.13.0-alpha.15%2B1.21.jar";
          sha256 = "sha256-vxT9hdPTYOXB+OTiKUqLLuXAuvfzeIFgRzttIX7zgW8=";
        };
        inmis = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/I0UYcPa0/versions/iE11BIfP/inmis-2.8.2-1.21.1.jar";
          sha256 = "sha256-/A/sKYFkmU7V9/VKh6raPS8fIbE1wu2zDpS6PQle8Dw=";
        };
        clothConfigAPI = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/9s6osm5g/versions/HpMb5wGb/cloth-config-15.0.140-fabric.jar";
          sha256 = "sha256-M4lOldo69ZAUs50SZYbVJB4H6jn4YYdj4w2rY3QF+V8=";
        };
        cobblemonCaptureXP = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/LBl4Qguc/versions/Sc6S9mBv/capturexp-fabric-1.8.4-1.3.0.jar";
          sha256 = "sha256-JO4TRxmuveue7S/ssUKjI+KLJhx6g3t6kn2Q1eDsgN4=";
        };
        cobbleTimCore = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/lVP9aUaY/versions/spCxxTX2/timcore-fabric-1.8.4-1.36.1.jar";
          sha256 = "sha256-BgAGjxKZRurmM/dcspuId0sMIOSvqY4OO9B00mq8CcE=";
        };
        fabricTPA = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/TAdyhqFf/versions/9kIZqPlu/FabricTPA-1.3.1.jar";
          sha256 = "sha256-ppfIZ+cg1yunE6AYw9sfhvht51PXmk5zvjvpDe9pmIw=";
        };
        # Usage: https://luckperms.net/wiki/Usage
        luckyPerms = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/Vebnzrzj/versions/l47d4ZWk/LuckPerms-Fabric-5.4.140.jar";
          sha256 = "sha256-PhfUkPh3YcF0R49ohgNnYQpHP/XCqanarWCHc78Ogbw=";
        };
        vanillaPermissions = pkgs.fetchurl {
          url = "https://cdn.modrinth.com/data/fdZkP5Bb/versions/kxyMZijw/vanilla-permissions-0.4.0%2B1.21.1.jar";
          sha256 = "sha256-jc068m3gCfp46mN6fun+zWQ5fA1dh2OFzCxM5ons5gY=";
        };
      in {
        enable = true;
        autoStart = true;
        jvmOpts = "-Xms6144M"; # Set java heap to 6144M
        # See https://minecraft.wiki/w/Server.properties for list of available properties
        serverProperties = {
          server-port = 25567; # default
          difficulty = 2; # normal
          gamemode = 0; # survival
          cheats = true; # for keep inventory, etc.
          max-players = 10;
          motd = "cobble cobble";
          white-list = true;

          # Remote Console (RCON) Allows for access to server console
          # Use `mcrcon` or other RCON client ... `rcon -P 25575 -p 1234 -H 192.168.0.105` to access a live console
          # WARNING!! Certain commands appear to not return output over RCON (i.e. `lp` primarily)
          enable-rcon = true;
          "rcon.password" = "1234";
          "rcon.port" = 25575;
        };
        whitelist = {
          jadeybear07 = "4819b83c-7389-47d9-b42d-8de15c9b29cf";
          Luyti = "01bde76c-8953-4b29-ade3-e7e6eb390b1c";
          Pan1c1 = "ecd54daf-d735-422f-bad0-394d0293a0b5";
          sabrippp = "231c244b-25dc-4224-b708-80423af4a064";
          Sharkj001 = "2b29f392-6301-4cb7-8e06-ad6f1a5f5480";
          morgan_a882 = "e759b8d3-382a-4e0e-b814-9f773f5b6249";
        };
        operators = {
          eXia_beep_boop = {
            uuid = "0b444121-e744-4c6b-a994-43d3b764e0ad";
            level = 4;
            bypassesPlayerLimit = true;
          };
        };
        package = pkgs.fabricServers.fabric-1_21_1.override {
          #loaderVersion = "";
          #jre_headless = pkgs.openjdk...;
        };

        # TODO: Maybe look into `collectFilesAt` lib function provided by nix-minecraft to generate the attr set of all the nested files in
        #       the format that these `files` / `sysmlinks` options expect

        files = let
          mods = [
            fabricApi
            fabricTPA # Adds tpa, ... commands
            terralith
            lithostitched
            #teletransportationAcceptTPA # unused?

            # Permission setup
            #
            # LuckPerms Allows for permission tuning, useful for giving tp command to non op users.  Use the `lp` command (see https://luckperms.net/wiki/Usage)
            # For giving tp access to non operators, the following permissions set to true for the user: `minecraft.command.teleport`, `minecraft.command.tp` (for the alias), and `minecraft.selector`
            # if using Xaero's Map Mod to teleport.  Xaero's Map Mod uses the `@s` selector in the vanilla teleport command by default, so this permission is needed for non operators.
            luckyPerms
            vanillaPermissions # Allows for a permission mod (like LuckPerms) to permit access to vanilla server operator command to regular players (useful for giving tp command)

            # Cobblemon
            cobblemon
            cobblemonAdditions
            cobbleDollars
            radicalCobblemonTrainers
            forgeConfigAPIPort
            radicalCobblemonTrainersAPI
            architecturyAPI
            radGyms

            cobblemonPokeNav
            cobblemonBattleMusic
            cobblemonIntros
            #cobblemonLegendaryMonuments-8_1
            cobblemonLegendaryMonuments-8_2
            accessories
            chipped
            resourcefulLib
            athena
            cobblemonMegaShowdown
            owo-lib
            inmis
            clothConfigAPI
            cobblemonCaptureXP
            cobbleTimCore
          ];

          modfiles = builtins.listToAttrs (builtins.map (mod: {
              name = "mods/" + mod.name; # behaves as a path too (:
              value = mod;
            })
            mods);
        in
          # copies each derivation's output to `dataDir`
          {
            # ...
          }
          // modfiles;

        # each attr produces a folder of the same name in `dataDir`
        # WARNING!! Be careful not to create conflicting symlinks/files or else read-only file system errors will occur
        symlinks = {
          # The `linkFarmFromDrvs` function combines the list of derivations into a folder of all the realized derivation output contents
          # NOTE: Not using anymore due to some mods (i.e. lucky perms) want to write in the mods/ dir smh...
          #mods = pkgs.linkFarmFromDrvs "mods" [
          #  # ...
          #];
        };
      };
    };

    # Shows better service logs
    managementSystem.systemd-socket.enable = true;
  };

  # Extra hardening for server c which is defined using the nix-minecraft module here:
  # - https://github.com/Infinidoge/nix-minecraft/blob/master/modules/minecraft-servers.nix
  # See also:
  # - https://wiki.nixos.org/wiki/Systemd/Hardening
  # - https://notashelf.dev/posts/insecurities-remedies-i
  #
  # WARNING: If experiences strange errors with the server, try checking if hardening broke something.
  systemd.services.minecraft-server-ServerC = {
    serviceConfig = {
      ProtectSystem = "strict";
      RuntimeDirectory = "minecraft"; # Created under /run directory
      RootDirectory = "/run/minecraft";
      #StateDirectory = "minecraft";
      ReadWritePaths = "";
      BindReadOnlyPaths = [
        builtins.storeDir # Nix store
        "/etc/resolv.conf" # For DNS
      ];
      BindPaths = [
        "/srv/minecraft/"
        "/run/minecraft/"
      ];
      NoNewPrivileges = true;
      RemoveIPC = true;
    };
  };
}
