class TwilightmcStar < Formula
  desc "Ultra-fast, zero-bloat Rust + Tauri v2 Minecraft launcher & client (Star Beta)"
  homepage "https://github.com/BlackCatOfficialytb/TwilightMC-OSS"
  version "0.8.0b4"
  license "AGPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v#{version}/twilight-v#{version}-macos-aarch64.zip"
      sha256 "0359b3bb1fa1e79df3f972bca530d9370cb9cb030a10aaeb27ad9a419266f8be"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v#{version}/twilight-v#{version}-linux-gcc-x86_64.tar.zst"
      sha256 "08092ec06f69ffc81a2f9168923a1a9e557262c8a14c62bf6a529a671391eef5"
    end
    if Hardware::CPU.arm?
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v#{version}/twilight-v#{version}-linux-aarch64.tar.zst"
      sha256 "3b9a76bc06a4b1bbdcdafe6983935623089ce2152bf33d65057bfeff5ba3243f"
    end
  end

  def install
    if OS.mac?
      bin.install "TwilightMC.app/Contents/MacOS/twilight"
      bin.install "TwilightMC.app/Contents/MacOS/twilight-ui"
    else
      bin.install "twilight"
      bin.install "twilight-ui"
    end
  end

  test do
    system "#{bin}/twilight", "--help"
  end
end
