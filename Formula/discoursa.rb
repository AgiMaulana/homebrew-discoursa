# Rendered by .github/workflows/release.yml on every vX.Y.Z tag, then pushed to
# AgiMaulana/homebrew-discoursa as Formula/discoursa.rb. Edit this file, not the tap.
class Discoursa < Formula
  desc "Local-first social media intelligence & comments scraper CLI (Discoursa)"
  homepage "https://github.com/AgiMaulana/discoursa"
  version "1.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AgiMaulana/discoursa/releases/download/v#{version}/discoursa_#{version}_darwin_arm64.tar.gz"
      sha256 "03fd3e978b519e51e6ffcd2b4442db6232f53c217ee6b1c1ee955becff2ae4f3"
    else
      url "https://github.com/AgiMaulana/discoursa/releases/download/v#{version}/discoursa_#{version}_darwin_amd64.tar.gz"
      sha256 "4d56f4b97e62a5e3c47915be10821edf6549d5fd6e02cd910d0a853052645ed1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AgiMaulana/discoursa/releases/download/v#{version}/discoursa_#{version}_linux_arm64.tar.gz"
      sha256 "cf7591cc5624d53b98ec42c0db565bd7d86bd612e7085288629b4b9def498efe"
    else
      url "https://github.com/AgiMaulana/discoursa/releases/download/v#{version}/discoursa_#{version}_linux_amd64.tar.gz"
      sha256 "1c4476696c0ebc2dd830f1814d694338f2ab7445cb3a88f2fd1e45fa2b0ca7da"
    end
  end

  def install
    bin.install "discoursa"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/discoursa version")
  end
end
