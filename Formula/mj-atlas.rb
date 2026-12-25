# frozen_string_literal: true

class MjAtlas < Formula
  desc "Game sprite & texture atlas packer with polygon meshes and Godot SDK"
  homepage "https://rlit.gamesci-lite.com/tools/mj_atlas/"
  version "0.6.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/gamesci-lite/r-lit-releases/releases/download/mj_atlas-v0.6.1/mj_atlas-aarch64-apple-darwin.tar.gz"
      sha256 "51bb97502edde2da1fa16a31750167a83a193c1b5323ee419078496344a58f32"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gamesci-lite/r-lit-releases/releases/download/mj_atlas-v0.6.1/mj_atlas-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c9a55a45839345978a84cbadd1ea45b2d7d448458e45905b1583a377e8b1b8b"
    end
  end

  def install
    bin.install "mj_atlas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mj_atlas --version")
  end
end
