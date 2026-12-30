class Twilightmc < Formula
  desc "Clean-room Rust Minecraft launcher and server manager"
  homepage "https://github.com/BlackCatOfficialytb/TwilightMC-OSS"
  version "0.1.2"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.1.2/twilight-v0.1.2-macos-aarch64.zip"
      sha256 "5752cc9720923ada9483873474b1fa753420a139ecd2a777624c4a24ddf4909d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.1.2/twilight-v0.1.2-linux-gcc-x86_64.tar.zst"
      sha256 "a97b7c5271403bb3883dee69cde52bb702aacede8dda9e3fd79bead2648e7ff0"
    end
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.1.2/twilight-v0.1.2-linux-aarch64.tar.zst"
      sha256 "ba05e2a87bfdbd04a97bfad9961a30910b3da1751e9c3e552466f463241edd13"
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
