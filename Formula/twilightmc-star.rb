class TwilightmcStar < Formula
  desc "Clean-room Rust Minecraft launcher and server manager"
  homepage "https://github.com/BlackCatOfficialytb/TwilightMC-OSS"
  version "0.8.0pre1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0pre1/twilight-v0.8.0pre1-macos-aarch64.zip"
      sha256 "8774b8d54812fbc2794c405aecacf8c5fd551d1bcc2589f021059f9e3f04e87a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0pre1/twilight-v0.8.0pre1-linux-gcc-x86_64.tar.zst"
      sha256 "ab7e8f7c1da335014e6124ffda9acf9ebf2206dea5107e557b8a2da06c471539"
    end
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0pre1/twilight-v0.8.0pre1-linux-aarch64.tar.zst"
      sha256 "7dc40cc5123dc3550259f21bc51706cb064fe5b914187b7f59a409d1b0cea12c"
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
