cask "twilightmc-star" do
  version "0.8.0b6"
  sha256 "eb6e796d7208bd4498d5e435dd531873d1dde8e5ad11b5879b76f79a7f60b5b5"

  url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b6/twilight-v0.8.0b6-macos-aarch64.dmg",
      verified: "github.com/BlackCatOfficialytb/TwilightMC-OSS/"
  name "TwilightMC Star"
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
