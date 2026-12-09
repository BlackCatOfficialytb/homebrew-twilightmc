class TwilightmcStar < Formula
  desc "Clean-room Rust Minecraft launcher and server manager"
  homepage "https://github.com/BlackCatOfficialytb/TwilightMC-OSS"
  version "0.8.0b5"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b5/twilight-v0.8.0b5-macos-aarch64.zip"
      sha256 "8761968ad6da97e5db1503fd10b7789d417a1390b0fa6ac9b83d5ecd0f665b38"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b5/twilight-v0.8.0b5-linux-gcc-x86_64.tar.zst"
      sha256 "44bee8b035d40568868d5d8420bc09cd1f27538c54f34c5db63a8bc84166cd8e"
    end
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b5/twilight-v0.8.0b5-linux-aarch64.tar.zst"
      sha256 "ea27015393f364c62ce10db5041de2337b21f0b5e35fe5e2323cede7ac14104c"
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
