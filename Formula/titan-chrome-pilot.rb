# frozen_string_literal: true

class TitanChromePilot < Formula
  desc "Lightweight pure-Rust MCP bridge & Native Messaging host for Titan Chrome Pilot"
  homepage "https://github.com/gamesci-lite/titan-chrome-pilot-releases"
  version "1.0.0-rc"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.0.0-rc/titan-chrome-pilot-aarch64-apple-darwin.tar.gz"
      sha256 "66fa59d7e09c20ac7882083b6a8103083e32712d35f2390849c4aeb30ce27ba8"
    else
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.0.0-rc/titan-chrome-pilot-x86_64-apple-darwin.tar.gz"
      sha256 "6c49f8ed6a60d087b12ac14e0aa773746ad0ad255a1cfca7209cf3ef7a12336d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.0.0-rc/titan-chrome-pilot-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aee3df344244b32d67bf907d498399322acfe76398591dcd9678b411e4c6775b"
    else
      url "https://github.com/gamesci-lite/titan-chrome-pilot-releases/releases/download/v1.0.0-rc/titan-chrome-pilot-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7e047b65416a424252d91b4efa41403759e0f3baa235a7e6e3fe74c339c76b82"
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
