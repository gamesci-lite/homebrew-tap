# frozen_string_literal: true

class UiTrim < Formula
  desc "Strip AI checkerboards and crop lines from game UI PNG sprites"
  homepage "https://rlit.gamesci-lite.com/tools/ui-trim/"
  version "0.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/gamesci-lite/r-lit-releases/releases/download/ui-trim-v0.2.0/ui-trim-aarch64-apple-darwin.tar.gz"
      sha256 "7ccc13a8242bc8960e7d66e00e3071722c39af026dc8d56f7d8a0ef176b9b1c2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gamesci-lite/r-lit-releases/releases/download/ui-trim-v0.2.0/ui-trim-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2fec5e4c52f2cee87e2dad79abcd5436b656b8a164f2fe75a7d4cc815afc029c"
    end
  end

  def install
    bin.install "ui-trim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ui-trim --version")
  end
end
