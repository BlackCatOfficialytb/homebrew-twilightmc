cask "twilightmc" do
  version "0.1.1"
  sha256 "16f027ff8d3392299895f406493b6726a35831ecc31ac448b74361b4f50fc4b5"

  url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.1.1/twilight-v0.1.1-macos-aarch64.dmg",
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
