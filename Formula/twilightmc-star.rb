class TwilightmcStar < Formula
  desc "Clean-room Rust Minecraft launcher and server manager"
  homepage "https://github.com/BlackCatOfficialytb/TwilightMC-OSS"
  version "0.8.0b7.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b7.1/twilight-v0.8.0b7.1-macos-aarch64.zip"
      sha256 "4e7bfe4551d0c3433968fc5962a8821e03378b1fea5b379291377409066e7792"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b7.1/twilight-v0.8.0b7.1-linux-gcc-x86_64.tar.zst"
      sha256 "68467f1a1ca77290f0807e4e3c612854bcb749dee115f9b17532bb4faf60a8ea"
    end
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b7.1/twilight-v0.8.0b7.1-linux-aarch64.tar.zst"
      sha256 "1099fac317ffba42b8a479abd56b49eb75d9512b4c86a06a5f2a44d226b56f0d"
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
