# Homebrew formula for tempextAI/homebrew-tap (Formula/genesis-wiretap.rb).
# Refresh SHA-256 values from the published SHA256SUMS.txt on every tagged release.
class GenesisWiretap < Formula
  desc "Local-first protocol analyzer for HTTP, HTTPS, WebSocket, and stdio"
  homepage "https://github.com/tempextAI/genesis-wiretap"
  license "Apache-2.0"
  version "1.0.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tempextAI/genesis-wiretap/releases/download/v1.0.0/genesis-wiretap-v1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "422078fcea44a6bcee77a3298f1e99883eecd60b8af312997ea5c3e9b6a92a7a"
    else
      url "https://github.com/tempextAI/genesis-wiretap/releases/download/v1.0.0/genesis-wiretap-v1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "fc900c779221a7afa84dcdd27e17321155a0943ab50b37777a6ec6a5c4cd13fb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tempextAI/genesis-wiretap/releases/download/v1.0.0/genesis-wiretap-v1.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7bf5595af7e30748df50bfae20f161d5bec208b34669077a605601abf3d2d713"
    else
      url "https://github.com/tempextAI/genesis-wiretap/releases/download/v1.0.0/genesis-wiretap-v1.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "626e160db64a8b2f26e186f326492b641e8774e49efd974eafb5564dc8bfaa72"
    end
  end

  def install
    bin.install "genesis-wiretap"
  end

  test do
    assert_match "genesis-wiretap 1.0.0", shell_output("#{bin}/genesis-wiretap --version")
    info = shell_output("#{bin}/genesis-wiretap version --format json")
    assert_match '"version":"1.0.0"', info
    assert_match '"build":"release"', info
  end
end
