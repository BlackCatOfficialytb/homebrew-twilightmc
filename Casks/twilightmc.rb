cask "twilightmc" do
  version "0.2.0"
  sha256 "ce7184cf5172ef16ca98f54f1e8251aa569c8f79a524f05d85d772855c1b31a8"

  url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.2.0/twilight-v0.2.0-macos-aarch64.dmg",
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
