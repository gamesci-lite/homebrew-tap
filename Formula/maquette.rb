# frozen_string_literal: true

class Maquette < Formula
  desc "Kit-style low-poly 3D modeling GUI & headless CLI for game assets"
  homepage "https://rlit.gamesci-lite.com/tools/maquette/"
  version "0.9.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/gamesci-lite/r-lit-releases/releases/download/maquette-v0.9.0/maquette-aarch64-apple-darwin.tar.gz"
      sha256 "f7ac0275b83a1e43c0af3ae74000f1f122746417f1d88b6f74878552d7a1e1e0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gamesci-lite/r-lit-releases/releases/download/maquette-v0.9.0/maquette-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "69ef669c1998c1218bef71430c0bbebb02060cc9bc768069b0810f12af122674"
    end
  end

  def install
    bin.install "maquette"
  end

  test do
    assert_path_exists bin/"maquette"
  end
end
