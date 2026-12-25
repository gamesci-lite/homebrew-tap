# frozen_string_literal: true

class Audiogen < Formula
  desc "Procedural game SFX synthesizer and MP3/WAV/FLAC audio pipeline"
  homepage "https://rlit.gamesci-lite.com/tools/audiogen/"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/gamesci-lite/r-lit-releases/releases/download/audiogen-v0.1.0/audiogen-aarch64-apple-darwin.tar.gz"
      sha256 "69c9c681fe646b4cdbb158cee785599249f219c39bb2a51028409971ec6c7cd9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gamesci-lite/r-lit-releases/releases/download/audiogen-v0.1.0/audiogen-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9a15f3bd7443f0c617be1c4eef53e011346235cbcb89805e30a298d3b8624e00"
    end
  end

  def install
    bin.install "audiogen"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/audiogen --version")
  end
end
