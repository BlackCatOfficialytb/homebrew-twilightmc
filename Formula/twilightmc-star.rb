class TwilightmcStar < Formula
  desc "Clean-room Rust Minecraft launcher and server manager"
  homepage "https://github.com/BlackCatOfficialytb/TwilightMC-OSS"
  version "0.8.0b6"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b6/twilight-v0.8.0b6-macos-aarch64.zip"
      sha256 "6eb06e6f914eb507f50dbeb32b9d7db6d23d1135a984bdd66c01ce587c1d6625"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b6/twilight-v0.8.0b6-linux-gcc-x86_64.tar.zst"
      sha256 "b8e45f8f06b6fd3b8eb7439659aaf166c02ac0c51620a05212b7eb7c8327e4b4"
    end
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b6/twilight-v0.8.0b6-linux-aarch64.tar.zst"
      sha256 "a63c950f0ea2371a5e712a549cde21e7f96529371db316375891e63f8841ec87"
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
