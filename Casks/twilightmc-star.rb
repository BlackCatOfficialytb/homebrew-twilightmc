cask "twilightmc-star" do
  version "0.8.0b4"
  sha256 "0359b3bb1fa1e79df3f972bca530d9370cb9cb030a10aaeb27ad9a419266f8be"

  url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v#{version}/twilight-v#{version}-macos-aarch64.zip",
      verified: "github.com/BlackCatOfficialytb/TwilightMC-OSS/"
  name "TwilightMC Star"
  desc "Ultra-fast, zero-bloat Rust + Tauri v2 Minecraft launcher & client"
  homepage "https://github.com/BlackCatOfficialytb/TwilightMC-OSS"

  app "TwilightMC.app"
  binary "#{appdir}/TwilightMC.app/Contents/MacOS/twilight", target: "twilight"

  zap trash: [
    "~/Library/Application Support/io.github.blackcatofficialytb.twilightmc",
    "~/Library/Saved Application State/io.github.blackcatofficialytb.twilightmc.savedState",
    "~/Library/Preferences/io.github.blackcatofficialytb.twilightmc.plist",
  ]
end
