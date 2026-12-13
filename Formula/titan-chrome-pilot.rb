# frozen_string_literal: true

class TitanChromePilot < Formula
  desc "Lightweight pure-Rust MCP bridge & Native Messaging host for Titan Chrome Pilot"
  homepage "https://github.com/gamesci-lite/titan-chrome-pilot-releases"
  version "1.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.1.0/titan-chrome-pilot-aarch64-apple-darwin.tar.gz"
      sha256 "4772990771d6c2a99e392d62c85ff93465daeebe6c92e3d412377b0cb6171abb"
    else
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.1.0/titan-chrome-pilot-x86_64-apple-darwin.tar.gz"
      sha256 "061e6afdabe9d9827b55e6f4be8913c66fac17e6204b32ab2f02597de91418ac"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.1.0/titan-chrome-pilot-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fffa5ac0a13be1df14c315b5ae996b3195aac458870b4649cb25a9a68db6fcb5"
    else
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.1.0/titan-chrome-pilot-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fa2ba1b45d0a107fc6fe0d0378f5626bc320c6e2eab0a57cedbed350bd2970f2"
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
