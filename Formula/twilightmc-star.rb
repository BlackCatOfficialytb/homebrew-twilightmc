class TwilightmcStar < Formula
  desc "Clean-room Rust Minecraft launcher and server manager"
  homepage "https://github.com/BlackCatOfficialytb/TwilightMC-OSS"
  version "0.1.0rc1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.1.0rc1/twilight-v0.1.0rc1-macos-aarch64.zip"
      sha256 "731e82664aef445a8dad791efc05ba35a5b3d09d7ea47d87479b04a43743e21c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.1.0rc1/twilight-v0.1.0rc1-linux-gcc-x86_64.tar.zst"
      sha256 "3cb44608b92a56421dda986a30e74fb5d303853a263185fd38feabc12e783736"
    end
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.1.0rc1/twilight-v0.1.0rc1-linux-aarch64.tar.zst"
      sha256 "ed61b60e7d922be0abb6bc8f48be998f1b81028ec0f00b7d06758b86bb82257e"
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
