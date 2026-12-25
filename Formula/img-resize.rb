# frozen_string_literal: true

class ImgResize < Formula
  desc "Batch game texture resizer and channel optimizer with profile YAML"
  homepage "https://rlit.gamesci-lite.com/tools/img_resize/"
  version "0.4.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/gamesci-lite/r-lit-releases/releases/download/img_resize-v0.4.0/img_resize-aarch64-apple-darwin.tar.gz"
      sha256 "18b3f47d3846abbab8922505f713e46dea25378b946a7552b73806ace44185c7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gamesci-lite/r-lit-releases/releases/download/img_resize-v0.4.0/img_resize-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ab80e3df6605764c187f29644fdcbd628bb952423efaf27f7284dca37a4bea9b"
    end
  end

  def install
    bin.install "img_resize"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/img_resize --version")
  end
end
