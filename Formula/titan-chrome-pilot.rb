# frozen_string_literal: true

class TitanChromePilot < Formula
  desc "Lightweight pure-Rust MCP bridge & Native Messaging host for Titan Chrome Pilot"
  homepage "https://github.com/gamesci-lite/titan-chrome-pilot-releases"
  version "1.0.0-rc.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.0.0-rc.2/titan-chrome-pilot-aarch64-apple-darwin.tar.gz"
      sha256 "8852f037852999728eec75372f783a21f978dc678cad037f9c5ada637f1311d9"
    else
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.0.0-rc.2/titan-chrome-pilot-x86_64-apple-darwin.tar.gz"
      sha256 "850a196a22a56ff88520298067bc184532c46f343a8c49cb26a68bdcbfd01e07"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.0.0-rc.2/titan-chrome-pilot-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4a6f7d00a490b4d5cccbdbf08105a9ff9a2a015e10dd7ea974c350273c197d1b"
    else
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.0.0-rc.2/titan-chrome-pilot-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "74a98a7a71682df448838c838957435501007c3765eefe3abc1cc8fe75ac879c"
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
