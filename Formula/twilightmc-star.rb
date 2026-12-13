class TwilightmcStar < Formula
  desc "Clean-room Rust Minecraft launcher and server manager"
  homepage "https://github.com/BlackCatOfficialytb/TwilightMC-OSS"
  version "0.8.0b7"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b7/twilight-v0.8.0b7-macos-aarch64.zip"
      sha256 "e28b81425f704c342343d2510b021428c73df22e587159a407cbffd3e88873c0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b7/twilight-v0.8.0b7-linux-gcc-x86_64.tar.zst"
      sha256 "27dc2db64e855437c164b66b2d915adc7c6c4c44439cb51e741c86668320c6b2"
    end
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b7/twilight-v0.8.0b7-linux-aarch64.tar.zst"
      sha256 "639e59f324e7f0a090024071b30bff5591d69d4de40630ddb899a85e923a6312"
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
