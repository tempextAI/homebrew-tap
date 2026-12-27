# Homebrew formula for tempextAI/homebrew-tap (Formula/ga-reader.rb).
# Refresh SHA-256 values from the published SHA256SUMS.txt on every tagged release.
class GaReader < Formula
  desc "Universal multi-surface document, e-book, and digital paper reader CLI"
  homepage "https://github.com/tempextAI/ga-reader"
  license :cannot_represent
  version "0.1.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tempextAI/ga-reader/releases/download/v0.1.1/ga-reader-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "5af3579fec8a03b6bc13877f280d2460d955ec7a03ff2606e7f333ab3ab6f5b6"
    else
      url "https://github.com/tempextAI/ga-reader/releases/download/v0.1.1/ga-reader-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "dc4ba3e3db25e05f13caf31faac84e6590eff5d4e1f8ee3744b51aa33dc2b59a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tempextAI/ga-reader/releases/download/v0.1.1/ga-reader-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d584949fee8d10153e7cd7f7e990e57e0ceca18a4ac3bcfcb5b6d61adf3148b3"
    else
      url "https://github.com/tempextAI/ga-reader/releases/download/v0.1.1/ga-reader-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8b01870c117823d4b2fce13c2508f3ac8f513dc8a76f76e175e30c1c6609c448"
    end
  end

  def install
    bin.install "ga-reader"
  end

  test do
    assert_match "ga-reader 0.1.1", shell_output("#{bin}/ga-reader --version")
    health = shell_output("#{bin}/ga-reader --json health")
    assert_match '"healthy": true', health
  end
end
