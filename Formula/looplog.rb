# frozen_string_literal: true

class Looplog < Formula
  desc "Local SQLite 24h debug log ingest, query, and split-pane viewer for AI loops"
  homepage "https://rlit.gamesci-lite.com/tools/looplog/"
  version "0.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/gamesci-lite/r-lit-releases/releases/download/looplog-v0.2.0/looplog-aarch64-apple-darwin.tar.gz"
      sha256 "acf9565f49194eb6a91346ce84d2c1189f6b70ee2586209765e72bb0255898eb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gamesci-lite/r-lit-releases/releases/download/looplog-v0.2.0/looplog-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8616aa802b65e7d8f4f445b0d3b5f3b6c7c344b6c740bb26722da2fce73db0ed"
    end
  end

  def install
    bin.install "looplog"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/looplog --version")
  end
end
