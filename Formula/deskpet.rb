# frozen_string_literal: true

class Deskpet < Formula
  desc "Borderless transparent 3D/Spine desktop mascot powered by Bevy"
  homepage "https://rlit.gamesci-lite.com/tools/deskpet/"
  version "0.1.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/gamesci-lite/r-lit-releases/releases/download/deskpet-v0.1.1/deskpet-aarch64-apple-darwin.tar.gz"
      sha256 "8a9f1da2b4cb5e63f013b1c1825694d10c92a1e2fff2e4a2baba029e9b1d5a7a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gamesci-lite/r-lit-releases/releases/download/deskpet-v0.1.1/deskpet-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7dc477b6452d1dd9bd112006f6bcf5160ac47d195032abf30cc78974834fd899"
    end
  end

  def install
    bin.install "deskpet"
  end

  test do
    assert_match "deskpet", shell_output("#{bin}/deskpet --help")
  end
end
