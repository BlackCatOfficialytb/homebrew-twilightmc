cask "twilightmc" do
  version "0.1.0"
  sha256 "25b59831d3e67710cfaa0d7e1dd7f6cd37231c479a8917d77d4be88290a3d015"

  url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.1.0/twilight-v0.1.0-macos-aarch64.dmg",
      verified: "github.com/BlackCatOfficialytb/TwilightMC-OSS/"
  name "TwilightMC"
  desc "Clean-room Rust Minecraft launcher and server manager"
  homepage "https://github.com/BlackCatOfficialytb/TwilightMC-OSS"
  license "AGPL-3.0-or-later"

  app "TwilightMC.app"
  binary "#{appdir}/TwilightMC.app/Contents/MacOS/twilight-ui", target: "twilightmc"

  caveats <<~EOS
    TwilightMC is unsigned and not notarized. If macOS refuses to open it,
    clear the quarantine flag once:
      xattr -cr /Applications/TwilightMC.app
    This build targets Apple Silicon (arm64) only.
  EOS

  zap trash: [
    "~/Library/Application Support/io.github.blackcatofficialytb.twilightmc",
    "~/Library/Caches/io.github.blackcatofficialytb.twilightmc",
    "~/Library/Preferences/io.github.blackcatofficialytb.twilightmc.plist",
    "~/Library/Saved Application State/io.github.blackcatofficialytb.twilightmc.savedState",
    "~/Library/WebKit/io.github.blackcatofficialytb.twilightmc",
  ]
end
