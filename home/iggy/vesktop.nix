{pkgs, ...}: let
  # remove once nixpkgs vencord >= 1.15.15
  vencord = pkgs.vencord.overrideAttrs (
    old: let
      version = "1.15.16";
      src = pkgs.fetchFromGitHub {
        owner = "Vendicated";
        repo = "Vencord";
        tag = "v${version}";
        hash = "sha256-aUJubLJpyLAZWiOezqFxPY6oVPgWVPQpajFqrJvrO9U=";
      };
    in {
      inherit version src;
      # 1.15.13's dependency fixups don't apply to this tree
      patches = [];
      postPatch = "";
      pnpmDeps = pkgs.fetchPnpmDeps {
        inherit (old) pname;
        inherit src;
        pnpm = pkgs.pnpm_12;
        fetcherVersion = 5;
        hash = "sha256-A+Lzd7LSCkC7Ia7uvxcXG1NsfjlXWIi8FqQ+DeCZafU=";
      };
      nativeBuildInputs = [
        pkgs.git
        pkgs.nodejs
        pkgs.pnpmConfigHook
        pkgs.pnpm_12
      ];
      env =
        old.env
        // {
          VENCORD_HASH = version;
        };
    }
  );
in {
  programs.vesktop = {
    enable = true;
    package = pkgs.vesktop.override {inherit vencord;};
    settings = {
      arRPC = true;
      checkUpdates = false;
      disableMinSize = true;
      discordBranch = "stable";
      minimizeToTray = false;
      enableSplashScreen = false;
    };
    # without this vesktop downloads its own vencord and ignores the override
    vencord.useSystem = true;
    vencord.settings = {
      autoUpdate = true;
      autoUpdateNotification = true;
      notifyAboutUpdates = false;
      useQuickCss = true;
      themeLinks = [
        "https://raw.codeberg.page/AllPurposeMat/Disblock-Origin/DisblockOrigin.theme.css"
      ];
      winNativeTitleBar = false;
      disableMinSize = true;
      plugins = {
        AlwaysAnimate.enabled = true;
        AlwaysExpandRoles.enabled = true;
        AppleMusicRichPresence.enabled = true;
        BetterGifPicker.enabled = true;
        BiggerStreamPreview.enabled = true;
        BlurNSFW.enabled = true;
        CallTimer.enabled = true;
        ClearURLs.enabled = true;
        CopyFileContents.enabled = true;
        CrashHandler.enabled = true;
        CustomRPC.enabled = true;
        DisableCallIdle.enabled = true;
        DontRoundMyTimestamps.enabled = true;
        ExpressionCloner.enabled = true;
        FakeNitro.enabled = true;
        FavoriteEmojiFirst.enabled = true;
        FixCodeblockGap.enabled = true;
        FixSpotifyEmbeds.enabled = true;
        GameActivityToggle.enabled = true;
        MessageLogger = {
          enabled = true;
          ignoreSelf = true;
          ignoreBots = true;
          InlineEdits = true;
        };
        NoF1.enabled = true;
        NSFWGateBypass.enabled = true;
        PermissionsViewer.enabled = true;
        petpet.enabled = true;
        PictureInPicture.enabled = true;
        PlatformIndicators.enabled = true;
        ShowHiddenChannels.enabled = true;
        ShowHiddenThings.enabled = true;
        SpotifyCrack.enabled = true;
        TypingIndicator.enabled = true;
        UserMessagesPronouns.enabled = true;
        UserVoiceShow.enabled = true;
        USRBG.enabled = true;
        VoiceChatDoubleClick.enabled = true;
        VoiceDownload.enabled = true;
        VolumeBooster.enabled = true;
        WebScreenShareFixes.enabled = true;
        WhoReacted.enabled = true;
      };
    };
  };
}
