# frozen_string_literal: true

class Textexture < Formula
  desc "Stylized game art-text PNG and BMFont generator in pure Rust"
  homepage "https://rlit.gamesci-lite.com/tools/textexture/"
  version "0.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/gamesci-lite/r-lit-releases/releases/download/textexture-v0.2.0/textexture-aarch64-apple-darwin.tar.gz"
      sha256 "130c46c7acab254b42b864db72856cfe603cd4952774de1d7032b175335d70a4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gamesci-lite/r-lit-releases/releases/download/textexture-v0.2.0/textexture-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0fa81fa5fd4fa7878f6307ae72b1f23cbe9f330d7dd2b0d11e35de9ee78b43b1"
    end
  end

  def install
    bin.install "textexture"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/textexture --version")
  end
end
