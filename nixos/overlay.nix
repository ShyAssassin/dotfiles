{inputs, ...}: {
  additions = (final: prev:
    import ./packages {
      pkgs = prev;
      inherit inputs;
    }
  );

  unstable-packages = final: _prev: {
    unstable = import inputs.nixpkgs-unstable {
      system = final.system;
      # this is kind of cursed
      inherit (final) overlays;
      config.allowUnfree = true;
    };
  };

  input-packages = final: _prev: {
    inputs = final.lib.mergeAttrsList (map
      (input: input.packages.${final.stdenv.hostPlatform.system})
      (with inputs; [ hyprland devnotify sable ])
    );
  };

  # https://nixos.wiki/wiki/Overlays
  modifications = final: prev: {
    vesktop = (prev.vesktop.override {
      withTTS = false;
      withMiddleClickScroll = true;
    });

    bottles = (prev.bottles.override {
      removeWarningPopup = true;
    });

    # Dont recompile just for AI bulshit
    firefox-unwrapped = (import inputs.nixpkgs {
      system = final.stdenv.hostPlatform.system;
      config = final.config // { cudaSupport = false; };
    }).firefox-unwrapped;

    # Make WayVR work with SteamVR (—ᴗ—)
    wayvr = prev.wayvr.overrideAttrs (old: {
      nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
        final.makeWrapper
      ];

      postInstall = (old.postInstall or "") + ''
        wrapProgram $out/bin/wayvr \
          --prefix LD_LIBRARY_PATH : ${final.lib.makeLibraryPath (
            (old.buildInputs or []) ++ [
              final.libGL
              final.libuuid
            ]
          )}
      '';
    });

    discord = (prev.discord.override {
      withVencord = true;
      withOpenASAR = true;
    });
  };
}
