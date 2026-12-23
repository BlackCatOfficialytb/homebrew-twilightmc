class TwilightmcStar < Formula
  desc "Clean-room Rust Minecraft launcher and server manager"
  homepage "https://github.com/BlackCatOfficialytb/TwilightMC-OSS"
  version "0.8.0pre2"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0pre2/twilight-v0.8.0pre2-macos-aarch64.zip"
      sha256 "0453c5df29363ccbcacaceb4b2afe112e3144bbe1fa2134038c66f4c451aa221"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0pre2/twilight-v0.8.0pre2-linux-gcc-x86_64.tar.zst"
      sha256 "6f4406820d3e58845c22a81a3ad33e99ec43cfb0772c414389d61981bd51b937"
    end
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0pre2/twilight-v0.8.0pre2-linux-aarch64.tar.zst"
      sha256 "e2a02d0409a7d8e39ad3a5f36a9d1fc36797fa03825f6c6e34484f61bb15729f"
    end
  end

  def install
    bin.install Dir["*/twilight"].first
    bin.install Dir["*/twilight-ui"].first
  end

  test do
    system "#{bin}/twilight", "--help"
  end
end
