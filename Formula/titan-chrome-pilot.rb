# frozen_string_literal: true

class TitanChromePilot < Formula
  desc "Lightweight pure-Rust MCP bridge & Native Messaging host for Titan Chrome Pilot"
  homepage "https://github.com/gamesci-lite/titan-chrome-pilot"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gamesci-lite/titan-chrome-pilot/releases/download/v0.1.0/titan-chrome-pilot-aarch64-apple-darwin.tar.gz"
      sha256 "fdfed9f5adf2f27a50b872ed5bf0d5e05e30b8b97d122a40c9459d62a1f84397"
    else
      url "https://github.com/gamesci-lite/titan-chrome-pilot/releases/download/v0.1.0/titan-chrome-pilot-x86_64-apple-darwin.tar.gz"
      sha256 "cdc3668537222dcaf1ef5922d4eb65e03b93fc62bc57658b19fbe2ce07c03b9b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gamesci-lite/titan-chrome-pilot/releases/download/v0.1.0/titan-chrome-pilot-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a03b0a12f5f0485fe50880994f4347e6905ab6e0a355522f471fb452bd1edd0a"
    else
      url "https://github.com/gamesci-lite/titan-chrome-pilot/releases/download/v0.1.0/titan-chrome-pilot-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "74244d27cae1582b31a7ea808e43daa50a9b8d78888d5d20e91e6371009dd0be"
    end
  end

  def install
    bin.install "titan-chrome-pilot"
  end

  def caveats
    <<~EOS
      Next steps to connect your Chrome browser:
        1. Load the Chrome extension from Releases (titan-chrome-pilot-extension-v#{version}.zip)
           at chrome://extensions (Developer Mode -> Load unpacked) or install from Chrome Web Store.
        2. Enable zero-paste Native Messaging auto-pairing:
             titan-chrome-pilot install-native-host
        3. Register in your MCP client:
             titan-chrome-pilot install-antigravity
             titan-chrome-pilot install-pi
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/titan-chrome-pilot --version")
  end
end
