# Homebrew formula for tempextAI/homebrew-tap (Formula/ga-library.rb).
# Refresh SHA-256 values from the published SHA256SUMS.txt on every tagged release.
class GaLibrary < Formula
  desc "Offline-first library catalog, LC Card Catalog, hybrid RRF retrieval, and 40-tool MCP server"
  homepage "https://github.com/tempextAI/ga-library"
  license "Apache-2.0"
  version "0.8.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tempextAI/ga-library/releases/download/v0.8.0/ga-library-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "4967134ab7a5b8436a96a9ae8042b404e478f0f3376c1f9d833b46c73fee6034"
    end
  end

  def install
    bin.install "ga-library"
    bin.install "ga-library-server"
  end

  test do
    assert_match "ga-library 0.8.0", shell_output("#{bin}/ga-library --version")
    health = shell_output("#{bin}/ga-library --home #{testpath}/lib --json health")
    assert_match '"healthy": true', health
  end
end
