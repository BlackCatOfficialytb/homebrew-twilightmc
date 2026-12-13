class TwilightmcStar < Formula
  desc "Clean-room Rust Minecraft launcher and server manager"
  homepage "https://github.com/BlackCatOfficialytb/TwilightMC-OSS"
  version "0.8.0b7.2"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b7.2/twilight-v0.8.0b7.2-macos-aarch64.zip"
      sha256 "448f344d8b4b4bbd1e3a14231fde56d5cba6e372bfa9b3bfde27a1dbc560b7bc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b7.2/twilight-v0.8.0b7.2-linux-gcc-x86_64.tar.zst"
      sha256 "0fa763806254a9ba840980232a4b54edfdf59760ad8bbba192edd445ace632d0"
    end
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b7.2/twilight-v0.8.0b7.2-linux-aarch64.tar.zst"
      sha256 "5f251cab186b11e33c1c5d5d98be0dd44d5edec54307d31e6770c1baa5d0b185"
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
