# Homebrew formula for tempextAI/homebrew-tap (Formula/genesis-wiretap.rb).
# Refresh SHA-256 values from the published SHA256SUMS.txt on every tagged release.
class GenesisWiretap < Formula
  desc "Local-first protocol analyzer for HTTP, HTTPS, WebSocket, and stdio"
  homepage "https://github.com/tempextAI/genesis-wiretap"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tempextAI/genesis-wiretap/releases/download/v1.1.0/genesis-wiretap-v1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "934525ab08195517715187074f1400c20ce687db8dbf52f5a3bf816a41f244ac"
    else
      url "https://github.com/tempextAI/genesis-wiretap/releases/download/v1.1.0/genesis-wiretap-v1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "50eea5933b4d0c1e31950eadb6b285226507132767171550a229cdfce1ef30b3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tempextAI/genesis-wiretap/releases/download/v1.1.0/genesis-wiretap-v1.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1688803bf6b6594e1a6f0e684ea1b3f090118c8ae1d12f32a4b99d3f7c6de783"
    else
      url "https://github.com/tempextAI/genesis-wiretap/releases/download/v1.1.0/genesis-wiretap-v1.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "93418e2d1e9a090e7b549f30cfce7cc8fb89e5f45f10c0362ce9b6c6476ce0d0"
    end
  end

  def install
    bin.install "genesis-wiretap"
  end

  test do
    assert_match "genesis-wiretap 1.1.0", shell_output("#{bin}/genesis-wiretap --version")
    info = shell_output("#{bin}/genesis-wiretap version --format json")
    assert_match '"version":"1.1.0"', info
    assert_match '"build":"release"', info
  end
end
