# frozen_string_literal: true

class TitanChromePilot < Formula
  desc "Lightweight pure-Rust MCP bridge & Native Messaging host for Titan Chrome Pilot"
  homepage "https://github.com/gamesci-lite/titan-chrome-pilot-releases"
  version "1.0.0-rc.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.0.0-rc.4/titan-chrome-pilot-aarch64-apple-darwin.tar.gz"
      sha256 "9fdb994b84e6fcf9102d3db2b25f0c4c84f192d18fc6b8b62777dca3496e25a8"
    else
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.0.0-rc.4/titan-chrome-pilot-x86_64-apple-darwin.tar.gz"
      sha256 "cab21416a0403f3ec77015a9a4e9d0c2d2558772000f40289a907849af9d3437"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.0.0-rc.4/titan-chrome-pilot-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f00de9af1a74ff98acd0ff0792a18d9ad6b5f8402bd6acbda689dbbb38c73c0"
    else
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.0.0-rc.4/titan-chrome-pilot-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06cefa3315df518c7a538ce638bb806d3e5b61c1bcc702d542226dfaa692da23"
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
