# frozen_string_literal: true

class TitanChromePilot < Formula
  desc "Lightweight pure-Rust MCP bridge & Native Messaging host for Titan Chrome Pilot"
  homepage "https://github.com/gamesci-lite/titan-chrome-pilot-releases"
  version "1.0.0-rc.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.0.0-rc.3/titan-chrome-pilot-aarch64-apple-darwin.tar.gz"
      sha256 "0a8ed86d8bf9901f08f2b8bf7d89d1a1679e78a2f64c145b261aed9ca5be726a"
    else
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.0.0-rc.3/titan-chrome-pilot-x86_64-apple-darwin.tar.gz"
      sha256 "3306c43a3bc041a3659c7b2f40f7c93dad17228d225444c63ca171e827907744"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.0.0-rc.3/titan-chrome-pilot-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06a5f928ffd230c979c1563d9feee82b201da8e464ef9cddb92f4ff3b8967e57"
    else
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.0.0-rc.3/titan-chrome-pilot-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0e8325947c3ecc3822ae0365642367cd8eee82d896ba4592258c5486fd3bf6c"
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
