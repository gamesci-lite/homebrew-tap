# frozen_string_literal: true

class TitanChromePilot < Formula
  desc "Lightweight pure-Rust MCP bridge & Native Messaging host for Titan Chrome Pilot"
  homepage "https://github.com/gamesci-lite/titan-chrome-pilot-releases"
  version "1.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.1.1/titan-chrome-pilot-aarch64-apple-darwin.tar.gz"
      sha256 "9c4fe261f829b3125c6e8e8e90db197f8a454d76abbdbc9ed6722652db02545e"
    else
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.1.1/titan-chrome-pilot-x86_64-apple-darwin.tar.gz"
      sha256 "10f964ef81823efd4496b072b11835513b71d73e440c676247bacaf9f84672ee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.1.1/titan-chrome-pilot-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8c0e3c865b71f61eb900c1ef80c40e716f6530de4b88e5a253656054496d2d1e"
    else
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.1.1/titan-chrome-pilot-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c73bcdd6d60ccd0a7beba02b80e1531fd6f1bdec4df4618dd655a072a7aa810c"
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
        3. Register as a standard Stdio MCP server in any MCP client:
             command: "titan-chrome-pilot", args: ["mcp"]
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/titan-chrome-pilot --version")
  end
end
