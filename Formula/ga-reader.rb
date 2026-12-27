# Homebrew formula for tempextAI/homebrew-tap (Formula/ga-reader.rb).
# Refresh SHA-256 values from the published SHA256SUMS.txt on every tagged release.
class GaReader < Formula
  desc "Universal multi-surface document, e-book, and digital paper reader CLI"
  homepage "https://github.com/tempextAI/ga-reader"
  license :cannot_represent
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tempextAI/ga-reader/releases/download/v0.1.0/ga-reader-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "f385d0d885d2253f1958a292ebd3f2314f28298f351675e92bd455bf85a69511"
    end
  end

  def install
    bin.install "ga-reader"
  end

  test do
    assert_match "ga-reader 0.1.0", shell_output("#{bin}/ga-reader --version")
    health = shell_output("#{bin}/ga-reader --json health")
    assert_match '"healthy": true', health
  end
end
