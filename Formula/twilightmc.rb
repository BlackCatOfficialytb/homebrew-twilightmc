class Twilightmc < Formula
  desc "Clean-room Rust Minecraft launcher and server manager"
  homepage "https://github.com/BlackCatOfficialytb/TwilightMC-OSS"
  version "0.1.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.1.0/twilight-v0.1.0-macos-aarch64.zip"
      sha256 "5ff87af245bdac96929c0933a495d3c2433e1e32b3fa35723161d56e5bf5f59b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.1.0/twilight-v0.1.0-linux-gcc-x86_64.tar.zst"
      sha256 "54efac73c5c539c2585fd1784fb0ecee8ed89b87fe896f5b8e7165b8ee1bbbd4"
    end
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.1.0/twilight-v0.1.0-linux-aarch64.tar.zst"
      sha256 "da34d90270e2496deb4d31d3516f2726ea4aeb7c16e25346971c59b920e1a98f"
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
