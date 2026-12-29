class Twilightmc < Formula
  desc "Clean-room Rust Minecraft launcher and server manager"
  homepage "https://github.com/BlackCatOfficialytb/TwilightMC-OSS"
  version "0.1.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.1.1/twilight-v0.1.1-macos-aarch64.zip"
      sha256 "aa3d46f4905f7a67a08639a6775ae3e93c7f3ee752a44ef6d22d72890c283073"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.1.1/twilight-v0.1.1-linux-gcc-x86_64.tar.zst"
      sha256 "1181f9af3f5c246c82ed9060e87119f66e3de10490a9f6fdc7842c850388aadc"
    end
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.1.1/twilight-v0.1.1-linux-aarch64.tar.zst"
      sha256 "8af8a07ee19817f4575f297097ed54a83773c3278f728a7ae8328fcab3e9a51a"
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
