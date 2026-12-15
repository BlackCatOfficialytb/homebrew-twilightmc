class TwilightmcStar < Formula
  desc "Clean-room Rust Minecraft launcher and server manager"
  homepage "https://github.com/BlackCatOfficialytb/TwilightMC-OSS"
  version "0.8.0b8"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b8/twilight-v0.8.0b8-macos-aarch64.zip"
      sha256 "db14b6eb88a1d8c0836d3aa6cb36fac10d15dfe9eb4a4794f8379deeaf29b96c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b8/twilight-v0.8.0b8-linux-gcc-x86_64.tar.zst"
      sha256 "3fb803a61fb3a59b628adfea003ee76f9cebfeb06dbd7a13cb1ba51e3a338322"
    end
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b8/twilight-v0.8.0b8-linux-aarch64.tar.zst"
      sha256 "3d17596f2f721df5b1e64d64016d83cc03829b953254f4d23d659db5ff76d763"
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
