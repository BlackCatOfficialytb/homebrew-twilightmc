class Twilightmc < Formula
  desc "Clean-room Rust Minecraft launcher and server manager"
  homepage "https://github.com/BlackCatOfficialytb/TwilightMC-OSS"
  version "0.2.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.2.0/twilight-v0.2.0-macos-aarch64.zip"
      sha256 "e4729410be03e1f8e40f11c7978eb5dc33be526727f5b435ad4d24c1b8255ec3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.2.0/twilight-v0.2.0-linux-gcc-x86_64.tar.zst"
      sha256 "da7e4b33fecdb38d078e3a2b15e2afcc3de5e92f61792c2005b0dc3adc8fbcc4"
    end
    on_arm do
      url "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.2.0/twilight-v0.2.0-linux-aarch64.tar.zst"
      sha256 "30ecd1ab654a41d7599ecb68a6d2b4be54b48cba3908333028fd445a6f7267ac"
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
